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
    
    [self setupButton];
    [self setupConstraints];
}


//MARK: - Setups Views

- (void)setupButton {
    self.button = [UIButton buttonWithType:UIButtonTypeSystem];
    self.button.translatesAutoresizingMaskIntoConstraints = false;
    [self.button setTitle:@"Sign up for free" forState:UIControlStateNormal];
    self.button.titleLabel.font = [UIFont systemFontOfSize:18 weight:UIFontWeightSemibold];
    self.button.backgroundColor = [UIColor systemGreenColor];
    [self.button setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    self.button.layer.cornerRadius = 44;
    [self.button addTarget:self action:@selector(buttonTapped) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.button];
}


//MARK: - Constraints
- (void)setupConstraints {
    [NSLayoutConstraint activateConstraints:@[
        // UIButton
        [self.button.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.button.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
        [self.button.widthAnchor constraintEqualToConstant:200],
        [self.button.heightAnchor constraintEqualToConstant:50],
    ]];
}


//MARK: - Actions
- (void)buttonTapped {
    NSLog(@"Botão pressionado!");
    // Adicione sua lógica aqui
}

@end
