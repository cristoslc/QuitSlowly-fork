@import Foundation;

@protocol SQAOverlayViewInterface <NSObject>

// duration is a value in seconds, controlling the amount of time
// the overlay is visible and animated.
// icon is the image of the app being quit; pass nil when no icon
// is available, and the overlay shows the title only.
- (void)showOverlay:(CGFloat)duration withTitle:(NSString * _Nonnull)title withIcon:(NSImage * _Nullable)icon;
- (void)hideOverlay;
- (void)resetOverlay;

@end