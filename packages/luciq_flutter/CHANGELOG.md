# Changelog

## [19.16.0](https://github.com/luciqai/luciq-flutter-sdk/compare/v19.16.0...v19.15.0)

### Added

- Add `Luciq.setReproStepsMode` to set one repro steps mode for bug reports, crash reports and
  Session Replay.

- `BugReporting.show` can now be called without arguments to open the bug reporting prompt.

- Add `BugReporting.setReportCategoriesScope` to limit the report categories users see by their
  dashboard identifiers.

- Add `Luciq.setLuciqLogsEnabled` to control capturing Luciq logs across all reports. iOS only.

- Add `CustomTextPlaceHolderKey` values to customize the confirmation message per report type:
  `bugReportSuccessfullySent`, `feedbackReportSuccessfullySent`, `questionReportSuccessfullySent`
  and `frustratingExperienceReportSuccessfullySent`.

### Changed

- Bump Luciq iOS SDK to
  v19.16.0. [See release notes](https://github.com/luciqai/luciq-ios-sdk/releases/tag/19.16.0).

  > **Warning:** Luciq iOS SDK v19.16.0 is not available on CocoaPods trunk. If your app integrates Flutter plugins through CocoaPods, add the line below to the app target in your `ios/Podfile`, or switch to Swift Package Manager. Do not add it when Swift Package Manager is enabled.

  ```ruby
  pod 'Luciq', :podspec => 'https://raw.githubusercontent.com/luciqai/luciq-ios-sdk/19.16.0/Luciq.podspec'
  ```

- Bump Luciq Android SDK to
  v19.18.1. [See release notes](https://github.com/luciqai/luciq-android-sdk/releases/tag/v19.18.1).

- The welcome message is now disabled by default. Apps that already set a welcome message mode are
  not affected.

### Fixed

- Report route changes while an animation is running, such as a loading spinner. Session Replay
  sessions on those screens had no Flutter frames and their user steps showed "N/A".
  ([#98](https://github.com/luciqai/luciq-flutter-sdk/pull/98))

- Support the iOS UIScene life cycle when capturing screenshots, replacing the deprecated
  `UIApplication.windows`.

- Fix the `RenderBox was not laid out` error thrown when a screenshot is taken before Flutter has
  laid out its first frame or a newly added private view.

### Deprecated

- Deprecate `Luciq.show`. Use `BugReporting.show` instead.

- Deprecate `Luciq.setReproStepsConfig`, `Luciq.enableUserSteps` and
  `SessionReplay.setUserStepsEnabled`. Use `Luciq.setReproStepsMode` instead.

- Deprecate `SessionReplay.setLuciqLogsEnabled`. On iOS, use `Luciq.setLuciqLogsEnabled` instead.

- Deprecate `SessionReplay.setNetworkLogsEnabled`, `Luciq.setWelcomeMessageMode`,
  `Luciq.showWelcomeMessageWithMode`, `Luciq.getUserAttributeForKey`, `Luciq.getUserAttributes` and
  `BugReporting.addUserConsents` with no replacement.

- Deprecate the Feature Requests APIs: `FeatureRequests`, `FeatureRequests.show`,
  `FeatureRequests.setEmailFieldRequired`, `ActionType` and
  `CustomTextPlaceHolderKey.requestFeatureDescription`. Feature Requests is deprecated and will
  be removed in the next major release.

## [19.15.0](https://github.com/luciqai/luciq-flutter-sdk/compare/v19.15.0...v19.13.0)

### Changed

- Bump Luciq iOS SDK to
  v19.15.0. [See release notes](https://github.com/luciqai/luciq-ios-sdk/releases/tag/19.15.0).

  > **Warning:** Luciq iOS SDK v19.15.0 is not available on CocoaPods trunk. If your app integrates Flutter plugins through CocoaPods, add the line below to the app target in your `ios/Podfile`, or switch to Swift Package Manager. Do not add it when Swift Package Manager is enabled.

  ```ruby
  pod 'Luciq', :podspec => 'https://raw.githubusercontent.com/luciqai/luciq-ios-sdk/19.15.0/Luciq.podspec'
  ```

- Bump Luciq Android SDK to
  v19.17.0. [See release notes](https://github.com/luciqai/luciq-android-sdk/releases/tag/v19.17.0).

  > **Warning:** The Luciq Android Gradle plugin v19.17.0 fails `assembleDebug` on Flutter 3.24. If your app applies the plugin, stay on `ai.luciq.library:luciq-plugin:19.16.0` for now.

## [19.13.0](https://github.com/luciqai/luciq-flutter-sdk/compare/v19.13.0...v19.9.4)

### Added

- Each MCQ response in the `Surveys.setOnFinishCallback` payload now carries `response_index`,
  the selected option's 0-based index, or `-1` for other question types. Lets apps branch on
  the answer without mapping localized option text.

### Changed

- Bump Luciq iOS SDK to
  v19.13.0. [See release notes](https://github.com/luciqai/luciq-ios-sdk/releases/tag/19.13.0).

- Bump Luciq Android SDK to
  v19.15.0. [See release notes](https://github.com/luciqai/luciq-android-sdk/releases/tag/v19.15.0).

### Deprecated

- Deprecate `Luciq.getTags`. Use `Luciq.appendTags` to add tags.

- Deprecate `LuciqLog.clearAllLogs` with no replacement.

## [19.9.4](https://github.com/luciqai/luciq-flutter-sdk/compare/v19.9.4...v19.9.3)

### Fixed

- Remove the internal Sonatype snapshot and Luciq Nexus Maven repositories from the Android build
  configuration, which broke Android builds for apps that don't have internal repository
  credentials. ([#82](https://github.com/luciqai/luciq-flutter-sdk/pull/82))

## [19.9.3](https://github.com/luciqai/luciq-flutter-sdk/compare/v19.9.3...v19.8.0)

### Added

- Add support for logging user events with key-value parameters using `UserEventParam`. ([#70](https://github.com/luciqai/luciq-flutter-sdk/pull/70))

- Adds a new `Surveys.setOnFinishCallbac`k API that notifies the host app when a survey finishes,
  whether it was submitted, ended midway, or dismissed at the
  start. ([#74](https://github.com/luciqai/luciq-flutter-sdk/pull/74))

- Add support for Swift-Package-Manager (
  SPM) ([#76](https://github.com/luciqai/luciq-flutter-sdk/pull/76))

### Changed

- Bump Luciq iOS SDK to
  v19.9.3 ([#77](https://github.com/luciqai/luciq-flutter-sdk/pull/77)). [See release notes](https://github.com/luciqai/luciq-ios-sdk/releases/tag/19.9.3).

- Bump Luciq Android SDK to
  v19.10.0 ([#77](https://github.com/luciqai/luciq-flutter-sdk/pull/77)). [See release notes](https://github.com/luciqai/luciq-android-sdk/releases/tag/v19.10.0).

## [19.8.0](https://github.com/luciqai/luciq-flutter-sdk/compare/v19.8.0...19.7.0)

### Add
- comprehensive debug logging across all modules and performance-critical hot paths, ensuring the strict protection and redaction of SDK consumer PII.

### Fixed
- Prevent PixelCopy crash on invalid surface during capture ([#67](https://github.com/luciqai/luciq-flutter-sdk/pull/67)).

### Changed

- Bump Luciq iOS SDK to v19.8.1 ([#62](https://github.com/luciqai/luciq-flutter-sdk/pull/62)). [See release notes](https://github.com/luciqai/luciq-ios-sdk/releases/tag/19.8.1).

- Bump Luciq Android SDK to v19.8.0 ([#62](https://github.com/luciqai/luciq-flutter-sdk/pull/62)). [See release notes](https://github.com/luciqai/luciq-android-sdk/releases/tag/v19.8.0).

### BREAKING CHANGES

Errors thrown by native (Pigeon) host calls are now logged and swallowed by the SDK instead of being re-thrown into your app. This honors the SDK rule that no exception may escape into the embedding application. As a consequence, every public API that previously returned a value now returns its nullable equivalent — `null` signals that the underlying host call failed.

Affected public APIs:

| API | Before | After |
| --- | --- | --- |
| `Luciq.getUserAttributes()` | `Future<Map<String, String>>` | `Future<Map<String, String>?>` |
| `Replies.hasChats()` | `Future<bool>` | `Future<bool?>` |
| `Replies.getUnreadRepliesCount()` | `Future<int>` | `Future<int?>` |
| `SessionReplay.getSessionReplayLink()` | `Future<String>` | `Future<String?>` |
| `Surveys.getAvailableSurveys()` | `Future<List<String>>` | `Future<List<String>?>` |
| `Surveys.hasRespondedToSurvey()` | `Future<bool>` | `Future<bool?>` |

Migration: coalesce with a sensible default or null-check before use, e.g.

```dart
final hasChats = (await Replies.hasChats()) ?? false;
final unread = (await Replies.getUnreadRepliesCount()) ?? 0;
final link = await SessionReplay.getSessionReplayLink();
if (link != null) { ... }
```


## [19.7.0](https://github.com/luciqai/luciq-flutter-sdk/compare/v19.7.0...19.6.0)

### Added

- **WebView Support:** New APIs to monitor WebViews in your app, including page navigations, user interactions, and network requests issued from inside the WebView. Screenshots and session replays now capture WebView content alongside the rest of the UI.

  Enable WebView monitoring after `Luciq.init`:

  ```dart
  // Enable WebView monitoring (required for the APIs below).
  Luciq.setWebViewMonitoringEnabled(true);

  // Track taps and other user interactions inside WebViews.
  Luciq.setWebViewUserInteractionsTrackingEnabled(true);

  // Log network requests issued from WebViews.
  Luciq.setWebViewNetworkTrackingEnabled(true);
  ```

  All three APIs default to disabled. `setWebViewMonitoringEnabled` must be on for the user-interactions and network-tracking APIs to take effect.

### Changed

- Bump Luciq iOS SDK to v19.7.0 ([#57](https://github.com/luciqai/luciq-flutter-sdk/pull/60)). [See release notes](https://github.com/luciqai/luciq-ios-sdk/releases/tag/19.7.0).

- Bump Luciq Android SDK to v19.7.0 ([#57](https://github.com/luciqai/luciq-flutter-sdk/pull/60)). [See release notes](https://github.com/luciqai/luciq-android-sdk/releases/tag/v19.7.0).


## [19.6.0](https://github.com/luciqai/luciq-flutter-sdk/compare/v19.6.0...19.4.0)

### Added

- Add support for Screen Loading with react-navigation integration and manual reporting API.

### Changed

- Bump Luciq iOS SDK to v19.6.1 ([#60](https://github.com/luciqai/luciq-flutter-sdk/pull/60)). [See release notes](https://github.com/luciqai/luciq-ios-sdk/releases/tag/19.6.1).

- Bump Luciq Android SDK to v19.6.0 ([#60](https://github.com/luciqai/luciq-flutter-sdk/pull/60)). [See release notes](https://github.com/luciqai/luciq-android-sdk/releases/tag/v19.6.0).


## [19.4.0](https://github.com/luciqai/luciq-flutter-sdk/compare/v19.4.0...19.3.0) (April 8, 2026)

### Added

- **Session Replay Screenshot Quality Control:** New API to adjust the visual quality of captured screenshots.

  ```dart
  // Available quality options:
  // - ScreenshotQualityMode.normal (default) - 25% WebP compression, balanced size/quality
  // - ScreenshotQualityMode.high - 50% WebP compression, better clarity
  // - ScreenshotQualityMode.greyScale - 25% WebP compression, reduced color data
  SessionReplay.setScreenshotQualityMode(ScreenshotQualityMode.normal);
  ```

- **Video-like Session Replay (Experimental):** Capture screenshots based on user interactions or at fixed intervals for a video-like playback experience.

  > **Warning:** Video-like Session Replay may capture sensitive UI unmasked in some cases. USE AT YOUR OWN DISCRETION TO PREVENT PII LEAKAGE. Opt in ONLY after validating masking/privacy in your app.

  ```dart
  // Set capturing mode
  // - ScreenshotCapturingMode.navigation (default) - Captures on screen changes
  // - ScreenshotCapturingMode.interaction - Captures on user interactions
  // - ScreenshotCapturingMode.frequency - Captures at fixed intervals
  SessionReplay.setScreenshotCapturingMode(ScreenshotCapturingMode.frequency);

  // Set screenshot capture interval (only applies to ScreenshotCapturingMode.frequency)
  // Value in milliseconds. Minimum: 500ms, Default: 1000ms
  SessionReplay.setScreenshotCaptureInterval(500);
  ```

  > **Note:** On Android low-performance devices, only `ScreenshotCapturingMode.navigation` mode is available.
  
- **Custom Spans**: New feature to manually instrument code paths for performance tracking
    - `APM.startCustomSpan(name)` - Start a custom span and return a span object
    - `CustomSpan.end()` - End the span and report to SDK
    - `APM.addCompletedCustomSpan(name, startDate, endDate)` - Record a pre-completed span
    - Support for up to 100 concurrent spans
    - Comprehensive validation (name length, empty checks, timestamp validation)
    - Feature flag support to enable/disable custom spans

### Changed

- Bump Luciq iOS SDK to v19.5.1 ([#48](https://github.com/luciqai/luciq-flutter-sdk/pull/48)). [See release notes](https://github.com/luciqai/Luciq-iOS-sdk/releases/tag/19.5.1).

- Bump Luciq Android SDK to v19.4.0 ([#48](https://github.com/luciqai/luciq-flutter-sdk/pull/48)). [See release notes](https://github.com/luciqai/Luciq-Android-sdk/releases/tag/v19.4.0).

## [19.3.0](https://github.com/luciqai/luciq-flutter-sdk/compare/v19.3.0...19.2.2) (March 9, 2026)

### Changed

- Bump Luciq iOS SDK to v19.5.0 ([#42](https://github.com/luciqai/luciq-flutter-sdk/pull/42)). [See release notes](https://github.com/luciqai/Luciq-iOS-sdk/releases/tag/19.5.0).

- Bump Luciq Android SDK to v19.3.0 ([#42](https://github.com/luciqai/luciq-flutter-sdk/pull/42)). [See release notes](https://github.com/luciqai/Luciq-Android-sdk/releases/tag/v19.3.0).

## [19.2.2](https://github.com/luciqai/luciq-flutter-sdk/compare/v19.2.2...19.2.1) (February 24, 2026)

### Added

- Allow identification with nullable email. ([#40](https://github.com/luciqai/luciq-flutter-sdk/pull/40)).

### Changed

- Bump Luciq iOS SDK to v19.4.1 ([#41](https://github.com/luciqai/luciq-flutter-sdk/pull/41)). [See release notes](https://github.com/luciqai/Luciq-iOS-sdk/releases/tag/19.4.1).

- Bump Luciq Android SDK to v19.2.2 ([#41](https://github.com/luciqai/luciq-flutter-sdk/pull/41)). [See release notes](https://github.com/luciqai/Luciq-Android-sdk/releases/tag/v19.4.1).


## [19.2.1](https://github.com/luciqai/luciq-flutter-sdk/compare/v19.2.1...19.1.0) (January 28, 2026)

### Added

- Add new UserConsentActionType - noAutomaticBugGrouping.

### Changed

- Bump Luciq iOS SDK to v19.4.0 ([#36](https://github.com/luciqai/luciq-flutter-sdk/pull/36)). [See release notes](https://github.com/luciqai/Luciq-iOS-sdk/releases/tag/19.4.0).

- Bump Luciq Android SDK to v19.2.1 ([#36](https://github.com/luciqai/luciq-flutter-sdk/pull/36)). [See release notes](https://github.com/luciqai/Luciq-Android-sdk/releases/tag/v19.2.1).


## [19.1.0](https://github.com/luciqai/luciq-flutter-sdk/compare/v19.1.0...19.0.0) (January 5, 2026)

### Changed

- Bump Luciq iOS SDK to v19.3.0 ([#33](https://github.com/luciqai/luciq-flutter-sdk/pull/33)). [See release notes](https://github.com/luciqai/Luciq-iOS-sdk/releases/tag/19.3.0).

- Bump Luciq Android SDK to v19.1.0 ([#33](https://github.com/luciqai/luciq-flutter-sdk/pull/33)). [See release notes](https://github.com/luciqai/Luciq-Android-sdk/releases/tag/v19.1.0).

## [19.0.0](https://github.com/luciqai/luciq-flutter-sdk/compare/v19.0.0...18.2.1) (December 16, 2025)

### Added

- Add support for Screen Rendering ([#22](https://github.com/luciqai/luciq-flutter-sdk/pull/22))

### Changed

- Bump Luciq iOS SDK to v19.2.0 ([#22](https://github.com/luciqai/luciq-flutter-sdk/pull/10)). [See release notes](https://github.com/luciqai/Luciq-iOS-sdk/releases/tag/19.2.0).

- Bump Luciq Android SDK to v19.0.0 ([#22](https://github.com/luciqai/luciq-flutter-sdk/pull/10)). [See release notes](https://github.com/luciqai/Luciq-Android-sdk/releases/tag/v19.0.0).


## [18.2.1](https://github.com/luciqai/luciq-flutter-sdk/compare/v18.2.1...18.2.0) (November 26, 2025)

### Fixed

- Guard LuciqNavigatorObserver pending-step removal to eliminate the race that could crash apps or produce incorrect screenshots during rapid route transitions. ([#23](https://github.com/luciqai/luciq-flutter-sdk/pull/23))

## [18.2.0](https://github.com/luciqai/luciq-flutter-sdk/compare/v18.2.0...18.0.1) (November 12, 2025)

### Added

- Make `LuciqNavigatorObserver` screen report delay configurable. ([#17](https://github.com/luciqai/luciq-flutter-sdk/pull/17))

### Changed

- Bump Luciq iOS SDK to v19.1.0 ([#10](https://github.com/luciqai/luciq-flutter-sdk/pull/10)). [See release notes](https://github.com/luciqai/Luciq-iOS-sdk/releases/tag/19.1.0).

- Bump Luciq Android SDK to v18.2.0 ([#10](https://github.com/luciqai/luciq-flutter-sdk/pull/10)). [See release notes](https://github.com/luciqai/Luciq-Android-sdk/releases/tag/v18.2.0).


## [18.0.1](https://github.com/luciqai/luciq-flutter-sdk/compare/v18.0.1...18.0.0) (October 27, 2025)

### Added

- Add support for proactive bug-reporting ([#4](https://github.com/luciqai/luciq-flutter-sdk/pull/4)).

- Add support enable/disable the automatic masking of sensitive information in network logs. ([#6](https://github.com/luciqai/luciq-flutter-sdk/pull/6)).

- Add support NDK Crash. ([#2](https://github.com/luciqai/luciq-flutter-sdk/pull/2)).

### Changed

- Bump Luciq iOS SDK to v18.0.1 ([#10](https://github.com/luciqai/luciq-flutter-sdk/pull/10)). [See release notes](https://github.com/luciqai/Luciq-iOS-sdk/releases/tag/18.0.1).

- Bump Luciq Android SDK to v18.0.1 ([#10](https://github.com/luciqai/luciq-flutter-sdk/pull/10)). [See release notes](https://github.com/luciqai/Luciq-Android-sdk/releases/tag/v18.0.1).


## [18.0.0](https://github.com/luciqai/luciq-flutter-sdk/compare/v18.0.0...dev) (September 24, 2025)

- SDK rebranded from Luciq to Luciq.
