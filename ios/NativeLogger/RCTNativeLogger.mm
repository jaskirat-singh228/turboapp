#import "RCTNativeLogger.h"
#import <React/RCTLog.h>
 
// Interface declaration for RCTNativeLogger
@interface RCTNativeLogger()
@end
 
// Implementation of RCTNativeLogger
@implementation RCTNativeLogger
 
// Macro to export the module to React Native
RCT_EXPORT_MODULE(NativeLogger)
 
// Initializer method
- (instancetype)init {
  self = [super init];
  if (self) {
    // Any initialization or setup tasks
  }
  return self;
}
 
// Method to log a simple message
- (void)log:(NSString *)message {
  RCTLogInfo(@"[NativeLogger] %@", message);
}
 
// Method to log with a level
- (void)logWithLevel:(NSString *)message level:(NSString *)level {
  NSString *lvl = [level lowercaseString];
  if ([lvl isEqualToString:@"error"]) {
    RCTLogError(@"%@", message);
  } else if ([lvl isEqualToString:@"warn"]) {
    RCTLogWarn(@"%@", message);
  } else {
    RCTLogInfo(@"%@", message);
  }
}
 
// Method to get a TurboModule instance
- (std::shared_ptr<facebook::react::TurboModule>)getTurboModule:(const facebook::react::ObjCTurboModule::InitParams &)params {
  return std::make_shared<facebook::react::NativeLoggerSpecJSI>(params);
}
 
@end
