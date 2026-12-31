// The iPad's Settings > Accessibility > Motion > "Reduce Motion", for ui/Motion.h's "Reduce motion: Follow system"
// (skin::osReducedMotion). The function has the name of platform/ReduceMotionMac.mm's, which it stands in for.
#import <UIKit/UIKit.h>

extern "C" bool lynxMacReduceMotion()
{
    return UIAccessibilityIsReduceMotionEnabled() ? true : false;
}
