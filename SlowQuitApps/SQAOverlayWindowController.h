@import Cocoa;

#import "SQAOverlayView.h"
#import "SQAOverlayViewInterface.h"

@interface SQAOverlayWindowController : NSWindowController <SQAOverlayViewInterface>

// Exposed for tests only.
@property (nullable, readonly, strong) SQAOverlayView *overlayView;

@end