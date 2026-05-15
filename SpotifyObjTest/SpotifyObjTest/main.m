//
//  main.m
//  SpotifyObjTest
//
//  Created by Raquel Souza on 15/05/26.
//

#import <UIKit/UIKit.h>
#import "AppDelegate.h"
#import "SceneDelegate.h"

int main(int argc, char * argv[]) {
    NSString * appDelegateClassName;
    @autoreleasepool {
        // Setup code that might create autoreleased objects goes here.
        appDelegateClassName = NSStringFromClass([SceneDelegate class]);
    }
    return UIApplicationMain(argc, argv, nil, appDelegateClassName);
}
