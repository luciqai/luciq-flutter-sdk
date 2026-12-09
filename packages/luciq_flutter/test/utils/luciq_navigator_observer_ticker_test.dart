import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luciq_flutter/luciq_flutter.dart';
import 'package:luciq_flutter/src/utils/screen_rendering/luciq_screen_render_manager.dart';
import 'package:mockito/mockito.dart';

import 'luciq_navigator_observer_test.mocks.dart';

void main() {
  final mHost = MockLuciqHostApi();
  final mApmHost = MockApmHostApi();
  final mScreenLoadingManager = MockScreenLoadingManager();
  final mScreenRenderManager = MockLuciqScreenRenderManager();
  final navigatorKey = GlobalKey<NavigatorState>();

  setUpAll(() {
    Luciq.$setHostApi(mHost);
    APM.$setHostApi(mApmHost);
    ScreenLoadingManager.setInstance(mScreenLoadingManager);
    LuciqScreenRenderManager.setInstance(mScreenRenderManager);
    when(mScreenLoadingManager.currentUiTrace).thenReturn(null);
  });

  testWidgets(
      'should report a pushed route while an animation ticker keeps running',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: navigatorKey,
        navigatorObservers: [LuciqNavigatorObserver()],
        // A spinner the host app never removes keeps a ticker running for
        // the whole test, as a loading indicator or shimmer would.
        builder: (_, child) => Stack(
          children: [child!, const CircularProgressIndicator()],
        ),
        routes: {
          '/': (_) => const SizedBox(),
          '/trips': (_) => const SizedBox(),
        },
      ),
    );
    clearInteractions(mHost);

    navigatorKey.currentState!.pushNamed('/trips');
    // Enough frames for the page transition and the report delay.
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }

    verify(mHost.reportScreenChange('/trips')).called(1);
  });
}
