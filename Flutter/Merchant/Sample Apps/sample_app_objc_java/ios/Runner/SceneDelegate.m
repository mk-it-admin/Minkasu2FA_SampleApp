//
//  SceneDelegate.m
//  Runner
//
//  Created by Vishnu on 28/12/26.
//

#import "SceneDelegate.h"
#import "Minkasu2FAUtils.h"
#import <Flutter/Flutter.h>

@implementation SceneDelegate

- (void)scene:(UIScene *)scene
willConnectToSession:(UISceneSession *)session
      options:(UISceneConnectionOptions *)connectionOptions {
    [super scene:scene willConnectToSession:session options:connectionOptions];

    UIViewController *root = self.window.rootViewController;
    if ([root isKindOfClass:[FlutterViewController class]]) {
        FlutterViewController *controller = (FlutterViewController *)root;
        [[Minkasu2FAUtils sharedInstance] setUpMinkasu2FAWithEngine:controller.engine];
    }
}

@end
