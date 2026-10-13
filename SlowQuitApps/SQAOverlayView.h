@import Cocoa;

@interface SQAOverlayView : NSView

@property (assign) CGFloat progressDuration;

// The icon of the app being quit, shown inside the progress ring.
@property (nullable, readonly, strong) NSImage *appIcon;

- (void)setAppIcon:(nullable NSImage *)appIcon;
- (void)reset;

@end