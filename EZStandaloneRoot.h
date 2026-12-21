// EZStandaloneRoot.h — per-app entry point for the shared EZCompleteAI shell.
#import <UIKit/UIKit.h>
@interface EZStandaloneRoot : NSObject
+ (UIViewController *)rootViewController;
@end
/// Purchase-gate card shown where EZCompleteAI would present its coin store.
@interface EZStandaloneStoreViewController : UIViewController
- (instancetype)initWithFeatureName:(NSString *)featureName;
@end
