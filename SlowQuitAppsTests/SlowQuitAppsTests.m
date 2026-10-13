//
//  SlowQuitAppsTests.m
//  SlowQuitAppsTests
//
//  Created by Douglas Teoh on 13/06/14.
//  Copyright (c) 2014 Douglas Teoh. All rights reserved.
//

#import <XCTest/XCTest.h>
#import "SQAOverlayView.h"
#import "SQAOverlayWindowController.h"

@interface SlowQuitAppsTests : XCTestCase

@end

@implementation SlowQuitAppsTests

#pragma mark - Helpers

- (NSImage *)makeTestImageWithSize:(NSSize)size {
    NSImage *icon = [[NSImage alloc] initWithSize:size];
    [icon lockFocus];
    [NSColor.redColor setFill];
    NSBezierPath *path = [NSBezierPath bezierPathWithRoundedRect:NSMakeRect(0, 0, size.width, size.height)
                                                          xRadius:16.0
                                                          yRadius:16.0];
    [path fill];
    [icon unlockFocus];
    return icon;
}

#pragma mark - SQAOverlayView icon display

- (void)testSetAppIconStoresImage {
    SQAOverlayView *view = [[SQAOverlayView alloc] initWithFrame:NSMakeRect(0, 0, 240, 240)];
    NSImage *icon = [self makeTestImageWithSize:NSMakeSize(128, 128)];

    [view setAppIcon:icon];

    XCTAssertEqualObjects(view.appIcon, icon);
}

- (void)testSetAppIconShowsDisplayView {
    SQAOverlayView *view = [[SQAOverlayView alloc] initWithFrame:NSMakeRect(0, 0, 240, 240)];
    NSImage *icon = [self makeTestImageWithSize:NSMakeSize(128, 128)];

    [view setAppIcon:icon];

    BOOL foundVisibleImageView = NO;
    for (NSView *subview in view.subviews) {
        if ([subview isKindOfClass:[NSImageView class]] && !subview.isHidden) {
            NSImageView *imageView = (NSImageView *)subview;
            if (imageView.image == icon) {
                foundVisibleImageView = YES;
            }
        }
    }
    XCTAssertTrue(foundVisibleImageView);
}

- (void)testSetAppIconNilClearsImage {
    SQAOverlayView *view = [[SQAOverlayView alloc] initWithFrame:NSMakeRect(0, 0, 240, 240)];

    [view setAppIcon:nil];

    XCTAssertNil(view.appIcon);
    for (NSView *subview in view.subviews) {
        if ([subview isKindOfClass:[NSImageView class]]) {
            XCTAssertTrue(subview.isHidden);
        }
    }
}

- (void)testSetAppIconReplacementUpdatesDisplayedImage {
    SQAOverlayView *view = [[SQAOverlayView alloc] initWithFrame:NSMakeRect(0, 0, 240, 240)];
    NSImage *first = [self makeTestImageWithSize:NSMakeSize(128, 128)];
    NSImage *second = [self makeTestImageWithSize:NSMakeSize(64, 64)];

    [view setAppIcon:first];
    [view setAppIcon:second];

    XCTAssertEqualObjects(view.appIcon, second);
    NSUInteger visibleImageViews = 0;
    for (NSView *subview in view.subviews) {
        if ([subview isKindOfClass:[NSImageView class]] && !subview.isHidden) {
            visibleImageViews++;
        }
    }
    XCTAssertEqual(visibleImageViews, (NSUInteger)1);
    NSImageView *iconView = nil;
    for (NSView *subview in view.subviews) {
        if ([subview isKindOfClass:[NSImageView class]]) {
            iconView = (NSImageView *)subview;
        }
    }
    XCTAssertEqualObjects(iconView.image, second);
}

#pragma mark - SQAOverlayWindowController plumbing

- (void)testShowOverlayForwardsIconToOverlayView {
    SQAOverlayWindowController *controller = [[SQAOverlayWindowController alloc] init];
    NSImage *icon = [self makeTestImageWithSize:NSMakeSize(128, 128)];

    [controller showOverlay:1.0 withTitle:@"Text Editor" withIcon:icon];

    XCTAssertEqualObjects(controller.overlayView.appIcon, icon);
    [controller.window close];
}

- (void)testShowOverlayWithNilIconClearsPreviousIcon {
    SQAOverlayWindowController *controller = [[SQAOverlayWindowController alloc] init];
    NSImage *icon = [self makeTestImageWithSize:NSMakeSize(128, 128)];

    [controller showOverlay:1.0 withTitle:@"Text Editor" withIcon:icon];
    [controller showOverlay:1.0 withTitle:@"Untitleable" withIcon:nil];

    XCTAssertNil(controller.overlayView.appIcon);
    [controller.window close];
}

#pragma mark - Overlay protocol

- (void)testOverlayInterfaceDeclaresIconParameter {
    // Guards the protocol contract: showOverlay must accept an icon.
    SEL selector = @selector(showOverlay:withTitle:withIcon:);
    XCTAssertTrue([SQAOverlayWindowController instancesRespondToSelector:selector]);
}

@end