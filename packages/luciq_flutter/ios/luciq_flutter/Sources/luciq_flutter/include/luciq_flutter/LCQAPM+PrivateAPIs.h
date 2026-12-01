//
//  LCQAPM+PrivateAPIs.h
//  Luciq
//
//  Created by Yousef Hamza on 9/7/20.
//  Copyright © 2020 Moataz. All rights reserved.
//

#import <LuciqSDK/LCQAPM.h>
#import "LCQTimeIntervalUnits.h"
#import "LCQFrameInfo+CP.h"

@interface LCQAPM (PrivateAPIs)


/// `endScreenLoadingEnabled` will be only true if  APM, screenLoadingFeature.enabled and autoUITracesUserPreference are true
@property (class, atomic, assign) BOOL endScreenLoadingEnabled;

+ (void)setScreenRenderingEnabled:(BOOL)enabled;

+ (void)startUITraceCPWithName:(NSString *)name startTimestampMUS:(LCQMicroSecondsTimeInterval)startTimestampMUS;

+ (void)reportScreenLoadingCPWithStartTimestampMUS:(LCQMicroSecondsTimeInterval)startTimestampMUS
                                       durationMUS:(LCQMicroSecondsTimeInterval)durationMUS;

+ (void)reportManualScreenLoadingCPWithScreenName:(NSString *)screenName
                                 startTimestampMUS:(LCQMicroSecondsTimeInterval)startTimestampMUS
                                       durationMUS:(LCQMicroSecondsTimeInterval)durationMUS;

+ (void)reportScreenLoadingCPUITraceWithName:(NSString *)name
                       screenLoadingStartMUS:(LCQMicroSecondsTimeInterval)screenLoadingStartMUS
                    screenLoadingDurationMUS:(LCQMicroSecondsTimeInterval)screenLoadingDurationMUS
                                      stages:(nullable NSDictionary<NSString *, NSNumber *> *)stages;

+ (void)endScreenLoadingCPWithEndTimestampMUS:(LCQMicroSecondsTimeInterval)endTimestampMUS;

+ (BOOL)isScreenRenderingOperational;

+ (void)endAutoUITraceCPWithFrames:(nullable NSArray<LCQFrameInfo *> *)frames;

+ (void)endCustomUITraceCPWithFrames:(nullable NSArray<LCQFrameInfo *> *)frames;

// Trace-ID variants: frames and screen loading reach only the route trace the engine started, and a
// route of an engine whose host is not on top touches no trace. Luciq SDK versions before them lack
// them, so callers check respondsToSelector: first.
+ (void)startUITraceCPWithName:(NSString *)name
             startTimestampMUS:(NSTimeInterval)startTimestampMUS
                       traceId:(NSInteger)traceId
                        source:(nullable id)source;

+ (void)endAutoUITraceCPWithFrames:(nullable NSArray<LCQFrameInfo *> *)frames traceId:(NSInteger)traceId;

+ (void)reportScreenLoadingCPWithStartTimestampMUS:(NSTimeInterval)startTimestampMUS
                                       durationMUS:(NSTimeInterval)durationMUS
                                            stages:(nullable NSDictionary<NSString *, NSNumber *> *)stages
                                           traceId:(NSInteger)traceId;

+ (void)endScreenLoadingCPWithEndTimestampMUS:(NSTimeInterval)endTimestampMUS
                                       stages:(nullable NSDictionary<NSString *, NSNumber *> *)stages
                                      traceId:(NSInteger)traceId;

+ (double)screenRenderingThreshold;

+ (BOOL)customSpansEnabled;

@end
