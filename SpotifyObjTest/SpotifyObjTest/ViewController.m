//
//  ViewController.m
//  SpotifyObjTest
//
//  Created by Raquel Souza on 15/05/26.
//

#import "ViewController.h"

@interface ViewController ()

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.view.backgroundColor = UIColor.blackColor;
    
    [self setupLabel];
    [self setupButton];
    [self setupConstraints];
}


//MARK: - Setups Views

- (void)setupButton {
    self.button = [UIButton buttonWithType:UIButtonTypeSystem];
    self.button.translatesAutoresizingMaskIntoConstraints = NO;
    [self.button setTitle:@"Sign up for free" forState:UIControlStateNormal];
    self.button.titleLabel.font =  [UIFont preferredFontForTextStyle:UIFontTextStyleHeadline];
    self.button.backgroundColor = [UIColor systemGreenColor];
    [self.button setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    self.button.layer.cornerRadius = 24;
    [self.button addTarget:self action:@selector(buttonTapped) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.button];
}

- (void)setupLabel {
    self.label = [[UILabel alloc] init];
    self.label.translatesAutoresizingMaskIntoConstraints = NO;
    self.label.text = @"Millions of songs.\nFree on Spotify.";
    self.label.numberOfLines = 0;
    self.label.font = [UIFont preferredFontForTextStyle:UIFontTextStyleTitle1];
    self.label.textAlignment = NSTextAlignmentCenter;
    self.label.textColor = [UIColor whiteColor];
    [self.view addSubview:self.label];
}

//MARK: - Constraints
- (void)setupConstraints {
    [NSLayoutConstraint activateConstraints:@[
        
        //UIImage
        
        
        //UILabel
        [self.label.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.label.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
        [self.label.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:16],
        [self.label.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-16],
        
        // UIButton
        [self.button.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.button.topAnchor constraintEqualToAnchor:self.label.bottomAnchor constant:32],
        [self.button.widthAnchor constraintEqualToConstant:200],
        [self.button.heightAnchor constraintEqualToConstant:50],
    ]];
}


//MARK: - Actions
- (void)buttonTapped {
    NSLog(@"Botão pressionado!");
}

@end
