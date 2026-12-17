#import <UIKit/UIKit.h>

%hookf(BOOL, MGGetBoolAnswer, CFStringRef property) {
    if (property) {
        NSString *prop = (__bridge NSString *)property;
        if ([prop isEqualToString:@"LowPowerModeSupported"] ||
            [prop isEqualToString:@"gas-gauge-battery"]) {
            return YES;
        }
    }
    return %orig;
}

%hook BatteryUIController

- (BOOL)shouldShowLowPowerMode {
    return YES;
}

- (BOOL)isBatteryPercentageSupported {
    return YES;
}

%end

%ctor {
    %init(MGGetBoolAnswer = MSFindSymbol(NULL, "_MGGetBoolAnswer"));
}
