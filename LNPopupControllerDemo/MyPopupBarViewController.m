//
//  MyPopupBarViewController.m
//  LNPopupControllerDemo
//
//  Created by 陈振辉 on 2025/10/22.
//

#import "MyPopupBarViewController.h"

@implementation MyPopupBarViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.view.backgroundColor = [UIColor systemCyanColor];
}

- (CGSize)preferredContentSize {
    return CGSizeMake(-1, 60);
}


- (void)popupItemDidUpdate {
    self.preferredContentSize = CGSizeMake(-1, 60);
}

@end
