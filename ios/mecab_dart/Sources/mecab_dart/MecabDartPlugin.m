#import "MecabDartPlugin.h"

@implementation MecabDartPlugin
+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
  FlutterMethodChannel* channel =
      [FlutterMethodChannel methodChannelWithName:@"mecab_dart"
                                  binaryMessenger:[registrar messenger]];
  MecabDartPlugin* instance = [[MecabDartPlugin alloc] init];
  [registrar addMethodCallDelegate:instance channel:channel];
}

- (void)handleMethodCall:(FlutterMethodCall*)call result:(FlutterResult)result {
  result([@"iOS " stringByAppendingString:[[UIDevice currentDevice] systemVersion]]);
}
@end
