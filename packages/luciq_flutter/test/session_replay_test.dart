import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luciq_flutter/luciq_flutter.dart';
import 'package:luciq_flutter/src/generated/session_replay.api.g.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'session_replay_test.mocks.dart';

@GenerateMocks([
  SessionReplayHostApi,
])
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  WidgetsFlutterBinding.ensureInitialized();

  final mHost = MockSessionReplayHostApi();

  setUpAll(() {
    SessionReplay.$setHostApi(mHost);
  });

  test('[setEnabled] should call host method', () async {
    const isEnabled = true;
    await SessionReplay.setEnabled(isEnabled);

    verify(
      mHost.setEnabled(isEnabled),
    ).called(1);
  });

  test('[setNetworkLogsEnabled] should call host method', () async {
    const isEnabled = true;
    // ignore: deprecated_member_use_from_same_package
    await SessionReplay.setNetworkLogsEnabled(isEnabled);

    verify(
      mHost.setNetworkLogsEnabled(isEnabled),
    ).called(1);
  });

  test('[setLuciqLogsEnabled] should call host method', () async {
    const isEnabled = true;
    // ignore: deprecated_member_use_from_same_package
    await SessionReplay.setLuciqLogsEnabled(isEnabled);

    verify(
      mHost.setLuciqLogsEnabled(isEnabled),
    ).called(1);
  });

  test('[setUserStepsEnabled] should call host method', () async {
    const isEnabled = true;
    // ignore: deprecated_member_use_from_same_package
    await SessionReplay.setUserStepsEnabled(isEnabled);

    verify(
      mHost.setUserStepsEnabled(isEnabled),
    ).called(1);
  });

  test('[getSessionReplayLink] should call host method', () async {
    const link = 'link';
    when(mHost.getSessionReplayLink(any)).thenAnswer((_) async => link);

    final result = await SessionReplay.getSessionReplayLink();
    expect(result, link);
    verify(
      mHost.getSessionReplayLink(any),
    ).called(1);
  });

  test('[getSessionReplayLink] should return null when there is no link',
      () async {
    when(mHost.getSessionReplayLink(any)).thenAnswer((_) async => null);

    expect(await SessionReplay.getSessionReplayLink(), isNull);
  });

  test('[setScreenshotCapturingMode] should call host method', () async {
    await SessionReplay.setScreenshotCapturingMode(
      ScreenshotCapturingMode.frequency,
    );

    verify(
      mHost.setScreenshotCapturingMode(
        ScreenshotCapturingMode.frequency.toString(),
      ),
    ).called(1);
  });

  test('[setScreenshotCaptureInterval] should call host method', () async {
    const intervalMs = 1000;

    await SessionReplay.setScreenshotCaptureInterval(intervalMs);

    verify(
      mHost.setScreenshotCaptureInterval(intervalMs),
    ).called(1);
  });

  test(
    '[setScreenshotCaptureInterval] should reject values below minimum',
    () async {
      await expectLater(
        () => SessionReplay.setScreenshotCaptureInterval(499),
        throwsA(isA<ArgumentError>()),
      );

      verifyNever(
        mHost.setScreenshotCaptureInterval(any),
      );
    },
  );

  test(
    '[setScreenshotCaptureInterval] should accept exact minimum value',
    () async {
      const intervalMs = 500;

      await SessionReplay.setScreenshotCaptureInterval(intervalMs);

      verify(
        mHost.setScreenshotCaptureInterval(intervalMs),
      ).called(1);
    },
  );

  test('[setScreenshotQualityMode] should call host method', () async {
    await SessionReplay.setScreenshotQualityMode(
      ScreenshotQualityMode.greyScale,
    );

    verify(
      mHost.setScreenshotQualityMode(
        ScreenshotQualityMode.greyScale.toString(),
      ),
    ).called(1);
  });
}
