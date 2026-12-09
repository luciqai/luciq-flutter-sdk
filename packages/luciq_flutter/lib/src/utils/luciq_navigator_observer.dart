import 'dart:async';

import 'package:flutter/material.dart';
import 'package:luciq_flutter/luciq_flutter.dart';
import 'package:luciq_flutter/src/constants/debug_tags.dart';
import 'package:luciq_flutter/src/models/luciq_route.dart';
import 'package:luciq_flutter/src/utils/repro_steps_constants.dart';
import 'package:luciq_flutter/src/utils/screen_name_masker.dart';
import 'package:luciq_flutter/src/utils/screen_rendering/luciq_screen_render_manager.dart';
import 'package:luciq_flutter/src/utils/ui_trace/flags_config.dart';

class LuciqNavigatorObserver extends NavigatorObserver {
  LuciqNavigatorObserver({Duration? screenReportDelay})
      : _screenReportDelay =
            screenReportDelay ?? const Duration(milliseconds: 100);

  final Duration _screenReportDelay;
  final List<LuciqRoute> _steps = [];

  /// Reports [newRoute] as the screen on display once [transition] has
  /// finished animating (the pushed route on push, the popped one on pop).
  void screenChanged(Route newRoute, {Route? transition}) {
    LuciqLogger.I.d(
      '[SCREEN.screenChanged] phase=enter screenNameLength=${newRoute.settings.name?.length ?? 0}',
      tag: DebugTags.screenTracking,
    );
    try {
      final rawScreenName = newRoute.settings.name.toString().trim();
      final screenName = rawScreenName.isEmpty
          ? ReproStepsConstants.emptyScreenFallback
          : rawScreenName;
      final maskedScreenName = ScreenNameMasker.I.mask(screenName);

      final route = LuciqRoute(
        route: newRoute,
        name: maskedScreenName,
      );

      // Must run synchronously — the new route's widget tree mounts on the
      // very next frame and its initState calls startScreenLoadingTrace,
      // which needs currentUiTrace to already reflect the new screen.
      LuciqScreenRenderManager.I.endScreenRenderCollector();
      ScreenLoadingManager.I.prepareUiTrace(maskedScreenName, screenName);

      final uiTrace = ScreenLoadingManager.I.currentUiTrace;
      uiTrace?.whenValidated.then((isValid) {
        if (isValid) {
          _startScreenRenderCollector(uiTrace.traceId);
        }
      });

      // Repro-steps reporting waits for the route transition so the frame
      // shows the settled screen. It must not be an idle-priority scheduler
      // task: Flutter withholds those while any animation ticker is running,
      // so a screen that keeps animating (a spinner, a shimmer) would never
      // report its route, leaving Session Replay without frames and user
      // steps on "N/A".
      _afterTransition(transition ?? newRoute).then(
        (_) async {
          try {
            final pendingStep = _steps.isNotEmpty ? _steps.last : null;
            if (pendingStep != null) {
              await reportScreenChange(pendingStep.name);
              _steps.remove(pendingStep);
            }

            _steps.add(route);

            if (_steps.contains(route)) {
              await reportScreenChange(route.name);
              _steps.remove(route);
            }
          } catch (e) {
            // Sub-labelled to keep it from looking like a terminal failure on
            // the outer [SCREEN.screenChanged] call, which already logged
            // phase=exit by the time this deferred task runs.
            LuciqLogger.I.e(
              '[SCREEN.screenChanged.deferred] phase=error errorType=${e.runtimeType}',
              tag: DebugTags.screenTracking,
            );
          }
        },
      );
      LuciqLogger.I.d(
        '[SCREEN.screenChanged] phase=exit',
        tag: DebugTags.screenTracking,
      );
    } catch (e) {
      LuciqLogger.I.e(
        '[SCREEN.screenChanged] phase=error errorType=${e.runtimeType}',
        tag: DebugTags.screenTracking,
      );
    }
  }

  /// Completes once [route]'s own transition has had time to finish: its
  /// nominal duration, which on iOS the route's animation status does not
  /// track (the controller reports completed while the page is still
  /// sliding in). Unlike an idle-priority scheduler task, this does not wait
  /// for every other animation on screen.
  Future<void> _afterTransition(Route route) {
    // A route that is not in a navigator (as in unit tests) has no
    // transition, and MaterialPageRoute needs its navigator to answer.
    if (route is! TransitionRoute || route.navigator == null) {
      return Future.value();
    }
    final duration = route.animation?.status == AnimationStatus.reverse
        ? route.reverseTransitionDuration
        : route.transitionDuration;
    return Future.delayed(duration);
  }

  Future<void> reportScreenChange(String name) async {
    // Wait for the animation to complete
    await Future.delayed(_screenReportDelay);

    Luciq.reportScreenChange(name);
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    if (previousRoute != null) {
      screenChanged(previousRoute, transition: route);
    }
  }

  @override
  void didPush(Route route, Route? previousRoute) {
    screenChanged(route);
  }

  FutureOr<void> _startScreenRenderCollector(int? uiTraceId) async {
    if (uiTraceId == null) return;
    final isScreenRenderEnabled = await FlagsConfig.screenRendering.isEnabled();
    await LuciqScreenRenderManager.I
        .checkForScreenRenderInitialization(isScreenRenderEnabled);
    if (isScreenRenderEnabled) {
      LuciqScreenRenderManager.I
          .startScreenRenderCollectorForTraceId(uiTraceId);
    }
  }
}
