#import <UIKit/UIKit.h>

// Deklaruojame privačias klases, kad kompiliatorius nemestų klaidų
@interface MTLumaDodgePillView : UIView
@end

@interface MTStaticColorPillView : UIView
@end

@interface CCUIHeaderPocketView : UIView
@end

// --- 1. KLAVIATŪROS APATINĖS JUOSTOS ŠALINIMAS ---
%hook UIKeyboardImpl

+ (BOOL)showsGlobeAndDictationKeysExternally {
    return NO;
}

+ (UIEdgeInsets)deviceSpecificPaddingForInterfaceOrientation:(long long)orientation inputMode:(id)mode {
    UIEdgeInsets padding = %orig;
    padding.bottom = 0.0;
    return padding;
}

%end

// --- 2. HOME BAR PASLĖPIMAS ---
%hook MTLumaDodgePillView

- (void)didMoveToWindow {
    %orig;
    self.hidden = YES;
}

- (void)layoutSubviews {
    %orig;
    self.hidden = YES;
}

%end

%hook MTStaticColorPillView

- (void)didMoveToWindow {
    %orig;
    self.hidden = YES;
}

- (void)layoutSubviews {
    %orig;
    self.hidden = YES;
}

%end

// --- 3. APATINĖS SAUGIOS ZONOS (SAFE AREA) SUMAŽINIMAS ---
%hook UIWindow

- (UIEdgeInsets)safeAreaInsets {
    UIEdgeInsets insets = %orig;
    if (insets.bottom > 0) {
        insets.bottom = 0.0;
    }
    return insets;
}

%end

// --- 4. VALDYMO CENTRO (CONTROL CENTER) BŪSENOS JUOSTOS DUBLIAMOSI PATAISA ---
%hook CCUIHeaderPocketView

- (void)layoutSubviews {
    %orig;
    self.hidden = YES;
}

%end

// --- 5. UŽAPVALINTŲ KAMPŲ ŠALINIMAS GRĮŽTANT IŠ MULTITASK ---
%hook UIScreen

- (double)_displayCornerRadius {
    return 0.0;
}

%end