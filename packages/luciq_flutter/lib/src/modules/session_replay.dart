// ignore_for_file: avoid_classes_with_only_static_members

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:luciq_flutter/src/constants/debug_tags.dart';
import 'package:luciq_flutter/src/generated/session_replay.api.g.dart';
import 'package:luciq_flutter/src/utils/call_id.dart';
import 'package:luciq_flutter/src/utils/host_call.dart';

enum ScreenshotCapturingMode {
  navigation,
  interaction,
  frequency,
}

enum ScreenshotQualityMode {
  normal,
  high,
  greyScale,
}

class SessionReplay {
  static var _host = SessionReplayHostApi();

  /// @nodoc
  @visibleForTesting
  // ignore: use_setters_to_change_properties
  static void $setHostApi(SessionReplayHostApi host) {
    _host = host;
  }

  /// Enables or disables Session Replay for your Luciq integration.
  ///
  /// By default, Session Replay is enabled if it is available in your current plan.
  ///
  /// Example:
  ///
  /// ```dart
  /// await SessionReplay.setEnabled(true);
  /// ```
  static Future<void> setEnabled(bool isEnabled) => hostCall(
        'SR.setEnabled',
        () => _host.setEnabled(isEnabled),
        tag: DebugTags.sessionReplay,
        args: {'isEnabled': isEnabled},
      );

  /// Enables or disables network logs for Session Replay.
  /// By default, network logs are enabled.
  ///
  /// Example:
  ///
  /// ```dart
  /// await SessionReplay.setNetworkLogsEnabled(true);
  /// ```
  @Deprecated(
    'Scheduled for removal with no replacement.',
  )
  static Future<void> setNetworkLogsEnabled(bool isEnabled) => hostCall(
        'SR.setNetworkLogsEnabled',
        () => _host.setNetworkLogsEnabled(isEnabled),
        tag: DebugTags.sessionReplay,
        args: {'isEnabled': isEnabled},
      );

  /// Enables or disables Luciq logs for Session Replay.
  /// By default, Luciq logs are enabled.
  ///
  /// Example:
  ///
  /// ```dart
  /// await SessionReplay.setLuciqLogsEnabled(true);
  /// ```
  @Deprecated(
    'Scheduled for removal. On iOS, use Luciq.setLuciqLogsEnabled instead.',
  )
  static Future<void> setLuciqLogsEnabled(bool isEnabled) => hostCall(
        'SR.setLuciqLogsEnabled',
        () => _host.setLuciqLogsEnabled(isEnabled),
        tag: DebugTags.sessionReplay,
        args: {'isEnabled': isEnabled},
      );

  /// Enables or disables capturing of user steps  for Session Replay.
  /// By default, user steps are enabled.
  ///
  /// Example:
  ///
  /// ```dart
  /// await SessionReplay.setUserStepsEnabled(true);
  /// ```
  @Deprecated(
    'Scheduled for removal. Use Luciq.setReproStepsMode instead.',
  )
  static Future<void> setUserStepsEnabled(bool isEnabled) => hostCall(
        'SR.setUserStepsEnabled',
        () => _host.setUserStepsEnabled(isEnabled),
        tag: DebugTags.sessionReplay,
        args: {'isEnabled': isEnabled},
      );

  /// Retrieves current session's replay link.
  ///
  /// Example:
  ///
  /// ```dart
  /// await SessionReplay.getSessionReplayLink();
  /// ```
  static Future<String?> getSessionReplayLink() {
    final callId = CallId.next();
    return hostCall<String?>(
      'SR.getSessionReplayLink',
      () => _host.getSessionReplayLink(callId),
      tag: DebugTags.sessionReplay,
      callId: callId,
    );
  }

  /// Sets when screenshots are captured for Video-like Session Replay.
  ///
  /// Available modes:
  /// - [ScreenshotCapturingMode.navigation]: Capture on screen changes only (default)
  /// - [ScreenshotCapturingMode.interaction]: Capture on navigation and user interactions
  /// - [ScreenshotCapturingMode.frequency]: Capture at fixed time intervals (video-like)
  ///
  /// Example:
  ///
  /// ```dart
  /// // Enable video-like replay
  /// await SessionReplay.setScreenshotCapturingMode(ScreenshotCapturingMode.frequency);
  /// await SessionReplay.setScreenshotCaptureInterval(1000); // 1 FPS
  /// ```
  static Future<void> setScreenshotCapturingMode(
    ScreenshotCapturingMode mode,
  ) =>
      hostCall(
        'SR.setScreenshotCapturingMode',
        () => _host.setScreenshotCapturingMode(mode.toString()),
        tag: DebugTags.sessionReplay,
        args: {'mode': mode},
      );

  /// Sets the capture interval for Frequency mode.
  ///
  /// Only takes effect when [screenshotCapturingMode] is set to
  /// [ScreenshotCapturingMode.frequency].
  ///
  /// - [intervalMs]: Time between captures in milliseconds
  /// - Default: 1000ms (1 screenshot per second)
  /// - Minimum supported value: 500ms
  ///
  /// **Timer Reset Behavior:**
  /// The capture timer resets when:
  /// - A manual screenshot is captured via the SDK API
  /// - Screen navigation occurs
  ///
  /// Example:
  ///
  /// ```dart
  /// // Capture every 500ms (2 FPS) - maximum frequency
  /// await SessionReplay.setScreenshotCaptureInterval(500);
  ///
  /// // Capture every 2 seconds
  /// await SessionReplay.setScreenshotCaptureInterval(2000);
  /// ```
  static Future<void> setScreenshotCaptureInterval(int intervalMs) {
    if (intervalMs < 500) {
      throw ArgumentError.value(
        intervalMs,
        'intervalMs',
        'must be greater than or equal to 500',
      );
    }
    return hostCall(
      'SR.setScreenshotCaptureInterval',
      () => _host.setScreenshotCaptureInterval(intervalMs),
      tag: DebugTags.sessionReplay,
      args: {'intervalMs': intervalMs},
    );
  }

  /// Sets the visual quality of captured screenshots.
  ///
  /// Available quality profiles:
  /// - [ScreenshotQualityMode.normal]: 25% WebP compression (default) - balanced
  /// - [ScreenshotQualityMode.high]: 50% WebP compression - best visual quality
  /// - [ScreenshotQualityMode.greyScale]: Grayscale + 25% WebP - smallest file size
  ///
  /// **Estimated Screenshots per Session** (based on 1MB limit):
  /// - High: ~62 screenshots
  /// - Normal: ~104 screenshots
  /// - GreyScale: ~130 screenshots
  ///
  /// Changes take effect on the next screenshot capture.
  ///
  /// Example:
  ///
  /// ```dart
  /// // Best visual quality
  /// await SessionReplay.setScreenshotQualityMode(ScreenshotQualityMode.high);
  ///
  /// // Storage-optimized
  /// await SessionReplay.setScreenshotQualityMode(ScreenshotQualityMode.greyScale);
  /// ```
  static Future<void> setScreenshotQualityMode(
    ScreenshotQualityMode mode,
  ) =>
      hostCall(
        'SR.setScreenshotQualityMode',
        () => _host.setScreenshotQualityMode(mode.toString()),
        tag: DebugTags.sessionReplay,
        args: {'mode': mode},
      );
}
