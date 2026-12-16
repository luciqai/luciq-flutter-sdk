#import <XCTest/XCTest.h>
#import <luciq_flutter/LuciqFlutterPlugin.h>
#import <luciq_flutter/SessionReplayApi.h>
#import "OCMock/OCMock.h"
#import "SessionReplayApi.h"
#import "LuciqSDK/LCQSessionReplay.h"

@interface SessionReplayApiTests : XCTestCase

@property (nonatomic, strong) id mSessionReplay;
@property (nonatomic, strong) SessionReplayApi *api;

@end

@implementation SessionReplayApiTests

- (void)setUp {
    self.mSessionReplay = OCMClassMock([LCQSessionReplay class]);
    self.api = [[SessionReplayApi alloc] init];
}


- (void)testSetEnabled {
    NSNumber *isEnabled = @1;
    FlutterError *error;

    [self.api setEnabledIsEnabled:isEnabled error:&error];

    OCMVerify([self.mSessionReplay setEnabled:YES]);
}

- (void)testSetLuciqLogsEnabled {
    NSNumber *isEnabled = @1;
    FlutterError *error;

    [self.api setLuciqLogsEnabledIsEnabled:isEnabled error:&error];

    OCMVerify([self.mSessionReplay setLCQLogsEnabled:YES]);
}

- (void)testSetNetworkLogsEnabled {
    NSNumber *isEnabled = @1;
    FlutterError *error;

    [self.api setNetworkLogsEnabledIsEnabled:isEnabled error:&error];

    OCMVerify([self.mSessionReplay setNetworkLogsEnabled:YES]);
}

- (void)testSetUserStepsEnabled {
    NSNumber *isEnabled = @1;
    FlutterError *error;

    [self.api setUserStepsEnabledIsEnabled:isEnabled error:&error];

    OCMVerify([self.mSessionReplay setUserStepsEnabled:YES]);
}

- (void)testGetSessionReplayLink {
    NSString *link = @"link";
    XCTestExpectation *expectation = [self expectationWithDescription:@"Call completion handler"];

    OCMStub([self.mSessionReplay getSessionReplayLinkWithCompletionHandler:([OCMArg invokeBlockWithArgs:link, nil])]);
    [self.api getSessionReplayLinkCallId:@"callId" completion:^(NSString *actual, FlutterError *error) {
        XCTAssertEqualObjects(actual, link);
        [expectation fulfill];
    }];

    [self waitForExpectations:@[expectation] timeout:5.0];
}

- (void)testSetScreenshotCapturingModeNavigation {
    FlutterError *error;

    [self.api setScreenshotCapturingModeMode:@"ScreenshotCapturingMode.navigation" error:&error];

    OCMVerify([self.mSessionReplay setScreenshotCapturingMode:LCQScreenshotCapturingModeNavigation]);
}

- (void)testSetScreenshotCapturingModeInteraction {
    FlutterError *error;

    [self.api setScreenshotCapturingModeMode:@"ScreenshotCapturingMode.interaction" error:&error];

    OCMVerify([self.mSessionReplay setScreenshotCapturingMode:LCQScreenshotCapturingModeInteraction]);
}

- (void)testSetScreenshotCapturingModeFrequency {
    FlutterError *error;

    [self.api setScreenshotCapturingModeMode:@"ScreenshotCapturingMode.frequency" error:&error];

    OCMVerify([self.mSessionReplay setScreenshotCapturingMode:LCQScreenshotCapturingModeFrequency]);
}

- (void)testSetScreenshotCaptureInterval {
    NSNumber *intervalMs = @1000;
    FlutterError *error;

    [self.api setScreenshotCaptureIntervalIntervalMs:intervalMs error:&error];

    OCMVerify([self.mSessionReplay setScreenshotCaptureInterval:intervalMs.integerValue]);
}

- (void)testSetScreenshotQualityModeNormal {
    FlutterError *error;

    [self.api setScreenshotQualityModeMode:@"ScreenshotQualityMode.normal" error:&error];

    OCMVerify([self.mSessionReplay setScreenshotQualityMode:LCQScreenshotQualityModeNormal]);
}

- (void)testSetScreenshotQualityModeHigh {
    FlutterError *error;

    [self.api setScreenshotQualityModeMode:@"ScreenshotQualityMode.high" error:&error];

    OCMVerify([self.mSessionReplay setScreenshotQualityMode:LCQScreenshotQualityModeHigh]);
}

- (void)testSetScreenshotQualityModeGreyScale {
    FlutterError *error;

    [self.api setScreenshotQualityModeMode:@"ScreenshotQualityMode.greyScale" error:&error];

    OCMVerify([self.mSessionReplay setScreenshotQualityMode:LCQScreenshotQualityModeGreyScale]);
}


@end
