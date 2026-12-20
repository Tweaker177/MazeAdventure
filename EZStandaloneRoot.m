#import "EZStandaloneRoot.h"
#import "EZTheme.h"
#import "BrainRotViewController.h"

@implementation EZStandaloneRoot
+ (UIViewController *)rootViewController {
    return [[BrainRotViewController alloc] init];
}
@end

@interface EZStandaloneStoreViewController ()
@property (nonatomic, copy) NSString *featureName;
@end

@implementation EZStandaloneStoreViewController
- (instancetype)initWithFeatureName:(NSString *)featureName {
    self = [super init];
    if (self) _featureName = [featureName copy];
    return self;
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [EZTheme backgroundColor];
    UILabel *title = [[UILabel alloc] init];
    title.text = @"EZCompleteAI";
    title.font = [UIFont boldSystemFontOfSize:24];
    title.textColor = [EZTheme goldColor];
    title.textAlignment = NSTextAlignmentCenter;
    UILabel *body = [[UILabel alloc] init];
    body.numberOfLines = 0;
    body.textAlignment = NSTextAlignmentCenter;
    body.textColor = [EZTheme primaryTextColor];
    body.font = [UIFont systemFontOfSize:16];
    body.text = self.featureName.length
        ? [NSString stringWithFormat:@"%@ is part of EZCompleteAI. Coins and subscriptions are managed there — your account is the same one you signed in with here.", self.featureName]
        : @"Coins and subscriptions are managed in EZCompleteAI — your account is the same one you signed in with here.";
    UIButton *close = [UIButton buttonWithType:UIButtonTypeSystem];
    [close setTitle:@"Close" forState:UIControlStateNormal];
    [close setTitleColor:[EZTheme goldColor] forState:UIControlStateNormal];
    close.titleLabel.font = [UIFont boldSystemFontOfSize:17];
    [close addTarget:self action:@selector(closeTapped) forControlEvents:UIControlEventTouchUpInside];
    UIStackView *stack = [[UIStackView alloc] initWithArrangedSubviews:@[title, body, close]];
    stack.axis = UILayoutConstraintAxisVertical;
    stack.spacing = 18;
    stack.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:stack];
    [NSLayoutConstraint activateConstraints:@[
        [stack.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
        [stack.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:32],
        [stack.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-32],
    ]];
}
- (void)closeTapped { [self dismissViewControllerAnimated:YES completion:nil]; }
@end
