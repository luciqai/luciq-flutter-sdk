#import <Flutter/Flutter.h>
#import "ApmPigeon.h"

extern void InitApmApi(id<FlutterBinaryMessenger> messenger, NSObject<FlutterPluginRegistrar> *registrar);

@interface ApmApi : NSObject <ApmHostApi>

// The registrar of the engine this plugin instance belongs to. Its engine is sent as the source of
// each route, so in a hybrid app running several engines an engine's routes, frames and screen
// loading reach only the UI traces of its own hosts.
@property (nonatomic, strong, nullable) NSObject<FlutterPluginRegistrar> *flutterEngineRegistrar;

@end
