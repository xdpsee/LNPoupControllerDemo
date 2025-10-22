//
//  ViewController.m
//  LNPopupControllerDemo
//
//  Created by 陈振辉 on 2025/10/22.
//

#import "ViewController.h"
#import "MyPopupBarViewController.h"
#import "MyPopupContentViewController.h"

@interface ViewController ()
@property(nonatomic) MyPopupBarViewController *myPopupBarVC;
@property(nonatomic) MyPopupContentViewController *myPopupContentVC;
@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    [self buildViewControllers];
    
    self.myPopupBarVC = [MyPopupBarViewController new];
    self.myPopupContentVC = [MyPopupContentViewController new];
    
    self.popupBar.inheritsAppearanceFromDockingView = NO;
    self.popupBar.customBarViewController = self.myPopupBarVC;
    
    self.popupInteractionStyle = LNPopupInteractionStyleDrag;
    self.popupContentView.popupCloseButtonStyle = LNPopupCloseButtonStyleNone;
    
    [self presentPopupBarWithContentViewController:_myPopupContentVC animated:NO completion:nil];
}

- (void)buildViewControllers {
    UIViewController* vc1 = [UIViewController new];
    vc1.title = @"One";
    vc1.tabBarItem.image = [UIImage systemImageNamed:@"command"];
    
    UIViewController* vc2 = [UIViewController new];
    vc2.title = @"Two";
    vc2.tabBarItem.image = [UIImage systemImageNamed:@"escape"];
    
    UIViewController* vc3 = [UIViewController new];
    vc3.title = @"Three";
    vc3.tabBarItem.image = [UIImage systemImageNamed:@"shift"];
    
    UIViewController* vc4 = [UIViewController new];
    vc4.title = @"Four";
    vc4.tabBarItem.image = [UIImage systemImageNamed:@"power"];
    
    self.viewControllers = @[vc1, vc2, vc3, vc4];
}

@end
