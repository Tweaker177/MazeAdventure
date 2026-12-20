// AppDelegate.m — standalone Maze Adventure shell.
// Same EZCompleteAI account/Supabase backend for now; separation comes later.
#import "AppDelegate.h"
#import "EZAuthManager.h"
#import "EZStandaloneRoot.h"
#import "LoginViewController.h"

@implementation AppDelegate
- (BOOL)application:(UIApplication *)application
    didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    self.window = [[UIWindow alloc] initWithFrame:UIScreen.mainScreen.bounds];
    self.window.rootViewController = [[UIViewController alloc] init];
    [self.window makeKeyAndVisible];
    EZAuthManager *auth = [EZAuthManager shared];
    if ([auth requiresReAuthentication]) {
        self.window.rootViewController = [[LoginViewController alloc] init];
        return YES;
    }
    __weak typeof(self) weakSelf = self;
    [auth restoreSessionWithCompletion:^(BOOL loggedIn) {
        dispatch_async(dispatch_get_main_queue(), ^{
            weakSelf.window.rootViewController = loggedIn
                ? [EZStandaloneRoot rootViewController]
                : [[LoginViewController alloc] init];
        });
    }];
    return YES;
}
// ezcomplete:// password-reset deep links land here, same as EZCompleteAI.
- (BOOL)application:(UIApplication *)app openURL:(NSURL *)url
            options:(NSDictionary<UIApplicationOpenURLOptionsKey, id> *)options {
    NSURLComponents *components = [NSURLComponents componentsWithURL:url resolvingAgainstBaseURL:NO];
    NSString *accessToken = nil, *refreshToken = nil;
    for (NSURLQueryItem *item in components.queryItems) {
        if ([item.name isEqualToString:@"access_token"]) accessToken = item.value;
        if ([item.name isEqualToString:@"refresh_token"]) refreshToken = item.value;
    }
    if (accessToken.length && refreshToken.length) {
        [[EZAuthManager shared] applyPasswordResetTokens:accessToken refreshToken:refreshToken];
        self.window.rootViewController = [[LoginViewController alloc] init];
        return YES;
    }
    return NO;
}
@end
