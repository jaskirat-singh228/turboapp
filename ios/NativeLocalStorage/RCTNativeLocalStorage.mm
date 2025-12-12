//
//  RCTNativeLocalStorage.m
//  turboApp
//
//  Created by jaskirat on 29/09/25.
//

#import "RCTNativeLocalStorage.h"
 
static NSString *const RCTNativeLocalStorageKey = @"local-storage";
 
@interface RCTNativeLocalStorage ()
@property (nonatomic, strong) NSUserDefaults *localStorage;
@end
 
@implementation RCTNativeLocalStorage
 
// Export for classic bridge compatibility
RCT_EXPORT_MODULE(NativeLocalStorage);
 
- (instancetype)init {
  if (self = [super init]) {
    _localStorage = [[NSUserDefaults alloc] initWithSuiteName:RCTNativeLocalStorageKey];
  }
  return self;
}
 
#pragma mark - Spec methods
 
- (nullable NSString *)getItem:(NSString *)key {
  return key ? [self.localStorage stringForKey:key] : nil;
}
 
- (void)setItem:(NSString *)value key:(NSString *)key {
  if (key) {
    [self.localStorage setObject:value forKey:key];
    [self.localStorage synchronize];
  }
}
 
- (void)removeItem:(NSString *)key {
  if (key) {
    [self.localStorage removeObjectForKey:key];
    [self.localStorage synchronize];
  }
}
 
- (void)clear {
  NSDictionary *dict = [self.localStorage dictionaryRepresentation];
  for (NSString *k in dict) {
    [self.localStorage removeObjectForKey:k];
  }
  [self.localStorage synchronize];
}
 
#pragma mark - TurboModule binding
 
- (std::shared_ptr<facebook::react::TurboModule>)getTurboModule:(const facebook::react::ObjCTurboModule::InitParams &)params {
  return std::make_shared<facebook::react::NativeLocalStorageSpecJSI>(params);
}
 
// Optional: the +moduleName method is OK to keep; the macro above already registers the bridge name.
// + (NSString *)moduleName { return @"NativeLocalStorage"; }
 
@end
