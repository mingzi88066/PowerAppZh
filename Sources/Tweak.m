// SPDX-License-Identifier: MIT
//
// PowerApp 简体中文化 + 去除首次启动提示弹窗。
// 目标进程：com.dave1482.PowerApp（PowerAppRa1n，v7.0 rootless）。
//

#import <UIKit/UIKit.h>
#import <os/log.h>
#import <substrate.h>
#import "CLogText.h"

static os_log_t TweakLog(void) {
    static os_log_t log;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        log = os_log_create(APELIN_PACKAGE_ID, "tweak");
    });
    return log;
}

// MARK: - 翻译

static NSString *PZTranslateString(NSString *input) {
    if (input == nil || input.length == 0) {
        return input;
    }

    static NSDictionary<NSString *, NSString *> *map;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        map = @{
            // 导航栏 / 按钮（多行标题保持换行）
            @"Back": @"返回",
            @"Settings": @"设置",
            @"Changelog": @"更新日志",
            @"PowerApp Rootless": @"PowerApp",
            @"Reboot": @"重启",
            @"Shutdown": @"关机",
            @"Soft Reboot": @"软重启",
            @"Soft\nReboot": @"软重启",
            @"Safe Mode": @"安全模式",
            @"Respring": @"注销",
            @"Respring\n(\"killall\")": @"注销\n(\"killall\")",
            @"Respring\n(\"sbreload\")": @"注销\n(\"sbreload\")",
            @"Refresh Cache": @"刷新缓存",
            @"Refresh\nCache": @"刷新\n缓存",
            @"Exit PowerApp Rootless": @"退出\nPowerApp",
            @"Exit\nPowerApp": @"退出\nPowerApp",
            @"Exit\nSafe Mode": @"退出\n安全模式",
            @"Non-Substrate Mode": @"非 Substrate 模式",
            @"Substrate\nSafe Mode": @"Substrate\n安全模式",
            @"Substitute\nSafe Mode": @"Substitute\n安全模式",

            // 设置页分区与表格项
            @"Information": @"信息",
            @"App Icon": @"应用图标",
            @"Developer": @"开发者",
            @"Copyright © Dave1482": @"版权所有 © Dave1482",
            @"Respring Mode": @"注销方式",
            @"Button Border Thickness": @"按钮边框粗细",
            @"None": @"无",
            @"Thin": @"细",
            @"Thick": @"粗",
            @"THICC": @"超粗",
            @"Quick Action Reboot Mode": @"快速操作重启方式",
            @"Full": @"完整重启",
            @"Soft": @"软重启",
            @"Theme": @"主题",
            @"Light Theme": @"浅色主题",
            @"Light": @"浅色",
            @"Dark": @"深色",
            @"Auto": @"自动",
            @"Alerts": @"警告提示",
            @"App Version:": @"应用版本:",
            @"iOS Version:": @"iOS 版本:",
            @"Device Model:": @"设备型号:",
            @"Default": @"默认",
            @"Gray": @"灰色",
            @"Original": @"原始",
            @"Blue": @"蓝色",
            @"Light (by @project11x)": @"浅色（@project11x 制作）",
            @"PayPal": @"PayPal",
            @"Twitter": @"Twitter",
            @"GitHub": @"GitHub",
            @"Project Page": @"项目主页",
            @"Repo": @"软件源",

            // 更新日志
            @"Version 7.0:\n• Added Rootless Jailbreak support (specifically for palera1n)\n• Added latest devices to device list\n\nVersion 6.1.1:\n• Bug fixes\n\nVersion 6.1:\n• Added latest devices to device list\n• Added 2 new alternative icons\n• Enabled userspace reboots on certain jailbreaks where it was disabled\n• Fixed missing Safe Mode Quick Action icon\n\nVersion 6.0.1:\n• Added latest devices to device list\n• Fixed Settings text being cut off on small screen devices\n• Fixed icon remaining on homescreen after uninstall\n• Moved to Chariz Repo\n\nVersion 6.0:\n• Added dark mode back\nto Settings (< iOS 13)\n• Added links for all 4 main package managers when checking for updates or downloading ldRun\n• Added alternate\napp icons (iOS 10.3+)\n• Added quick action icons (iOS 9+)\n• Added Developer section to Settings\n• Added Donation link\nto Settings (PayPal)\n• Added option to\ncustomize button borders\n• Added option for automatic\ntheme changing (iOS 13+)\n• Settings now properly fills screen\n• Reintroduced Settings scrolling\n• Developer Information alert changes\n• Added a \"First Launch\"\ninformation alert\n• Changed Check for Update Alert to Action Sheets on supported devices\n• Disabled Soft Reboot for certain jailbreaks\n• Added ldRun button for certain jailbreaks\n• Only recolor app if light theme was changed\n• Code optimizations\n• Bug Fixes\n\nVersion 5.2:\n• Added app icon shortcuts (iOS 9+)\n• Code improvements\n\nVersion 5.1:\n• Shutdown button fix when using alerts\n• Settings page remodel\n• UI Fixes\n• Added more device models\n• Launchctl reboot support\n• Remove \"Lock Device\"\n• When pressing Exit PowerApp,\ncall \"exit\" instead of \"abort\"\n• New package made for devices below iOS 8, available on\nhttps://repo.dave1482.com\n\nVersion 5.0:\n• Button Redesign\n• New Commands Options\nfor Respring in Settings\n• Fixed Alerts Settings label\n• Early iOS 14-15 Preparations\n\nVersion 4.4.1:\n• Added latest devices to device list\n\nVersion 4.4.0:\n• Support for Coolstar's uicache\n• arm64e Support (not sure if it matters though)\n\nVersion 4.3.4:\n• Fixed Changelog ordering\n\nVersion 4.3.3:\n• Fixed Check for Update always triggering in v4.3.2\n\nVersion 4.3.2:\n• Fixed icon on iOS3-6\n\nVersion 4.3.1:\n• Electra12 Sileo URL correction when checking for updates\n• Changed my Repo references to https\n\nVersion 4.3.0:\n• Added iOS 8/9 support back (newest features\navailable on iOS 8/9 devices again!)\n\nVersion 4.2:\n• Reintroduce Check for Update Feature\n• Moved to Dynastic Repo\n\nVersion 4.1.2:\n• Bug Fixes\n\nVersion 4.1.1:\n• Added New Property List for Future Updates\n• Added Device & App Info to Settings Page\n• Added Setting to Show or Hide Device & App Info\n\nVersion 4.1.0:\n• Reverted Changes for iOS 7-9\n• Last Version for iOS 8.x and lower\n• Changed Changelog code for version number coloring\n\nVersion 4.0.2:\n• Bug Fixes\n\nVersion 4.0.1:\n• Fixed Reboot and Shutdown not working first try\n• Detects Substrate/Substitute\nfor correct button labeling\n• Fixed no icon showing\n• Fixed crashing on iOS 9\n• Fixed Changelog not showing changelog\n\nVersion 4.0:\n• Proper iOS 9-11.3.1 support\n• Proper Electra/KPPless support\n• New Icons\n• Fixed Startup Code to Better Support\nDifferent/Future iOS Versions\n• Fixed Changelog scrolling to Bottom First\n• PowerApp Now Cleans Up After Itself (Finally!)\n\nVersion 3.0.3:\n** Last Version for Devices Below iOS 10 **\n• Bug Fixes\n\nVersion 3.0.2:\n• Xcode also used for iOS 7 (New Binary)\n• Fixed iOS 7 Crashes\n• Added \"Lock Device\" Button\n• Added \"Exit PowerApp\" Button\n• Added New Setting\n• Developer Information is in Settings and Changelog\n\nVersion 3.0.1:\n• New Binary for iOS 8.0+\n• iOS 9 support (with Multitasking on iPad)\n• Optimized for speed\n• Xcode used for iOS 8.0+\n• Replaced a deprecated function\n• iPad gets landscape mode\n\nVersion 3.0:\n** Last Version for Devices Below iOS 7 **\n• New Binary for iOS 7.0+\n• Changed Icon\n• 64-bit support\n• Lighter package by removing\nBackground and OTA Updates\n• Updated Button Titles\n• Changed \"ChangeLog\" to \"Changelog\"\n• Moved Settings to its Own Page\n• Dark and Light Theme, Color will\nbe Available in PowerApp+\n\nVersion 2.1:\n• Enhanced Update Feature\n• Removed Settings in Settings App\n• 4\" and iPad Screen Support\n• More iOS 7 Style\n• Next Update Version Will Show\n• Naming Update Feature\n\"OTA Updates\"\n• Fixed UI to Support Large Screens\n\nVersion 2.0:\n• New, Original Background\n• New, Original Startup Screen\n• Settings Page\n• New Nav Bar\n• Optional Warnings\n• New Update Feature\n• Changed Reboot Function\n\nVersion 1.3:\n• Switched ChangeLog Info\n• New Icon\n• New Startup Screen/Background\n• New uicache Function\n• Changed 3 Title Colors\n• Added Warnings\n• Changed Email in Info\n\nVersion 1.2:\n• Released on BigBoss\n• Changed Navigation Bar\n• Changed Background\n• Deleted Useless Files\n• Removed Extras\n\nVersion 1.1:\n• Wasn't Released on BigBoss\n• Changed Background\n• Changed Startup Screen\n• Changed Transitions\n• Added ChangeLog\n• Removed Useless Buttons/Files\n\nVersion 1.0:\n• Initial Release\n": PZChineseChangelogText(),

            // 弹窗与按钮
            @"Done": @"完成",
            @"Yes": @"确定",
            @"No": @"取消",
            @"Cancel": @"取消",
            @"Are you sure?": @"确定吗？",
            @"This will REBOOT your device.\n\nContinue?": @"即将重启设备。\n\n继续？",
            @"This will SHUTDOWN your device.\n\nContinue?": @"即将关机。\n\n继续？",
            @"This will REBOOT your device, but you should still retain your jailbreak.\n\nContinue?": @"即将重启设备，但越狱通常会保留。\n\n继续？",
            @"This will Respring your device. This will stop all apps!\n\nContinue?": @"即将注销设备。这会关闭所有应用！\n\n继续？",
            @"Using this will put it into Safe Mode!\n\nContinue?": @"此操作会将设备置入安全模式！\n\n继续？",
            @"This should exit you out of Safe Mode!\n\nContinue?": @"此操作应能退出安全模式！\n\n继续？",
            @"This will exit you out of Safe Mode!\n\nContinue?": @"即将退出安全模式！\n\n继续？",
            @"This refreshes the SpringBoard so you can see your new apps without respringing. This will temporarily freeze your Home Screen (Exit this app after this is complete)!\n\nContinue?": @"将刷新 SpringBoard，让新装应用无需注销即可显示。这会暂时卡住主屏幕（完成后请退出本应用）！\n\n继续？",
            @"This only kills PowerApp. Great if you want to save your home button.\n\nContinue?": @"只会关闭 PowerApp，想省着点用 Home 键的话很有用。\n\n继续？",
            @"New Update Available": @"有可用更新",
            @"Unable to sbreload": @"无法执行 sbreload",
            @"Your device is missing the \"sbreload\" command to run successfully.\n\nChange Respring setting to the \"killall\" option and respring?": @"设备缺少 \"sbreload\" 命令，无法成功执行。\n\n要把注销方式改为 \"killall\" 并立即注销吗？",
            @"App Information": @"应用信息",
            @"Nice try buddy": @"想得美",

            // App Information 长文案（Settings / Changelog 右上角按钮）
            @"\nPLEASE READ!!\n\nTo show this information again, press the top right button in either Settings or Changelog\n\nReboot:\nFully reboots your device\n\nShutdown:\nFully powers off your device\n\nSoft Reboot:\nReboots everything but the kernel and should preserve the jailbreak\n\nRespring:\nResprings with your selected\ncommand in PowerApp's Settings.\n\nSafe Mode:\nResprings into safe mode.\n\nExit Safe Mode:\nResprings with sbreload to exit Safe Mode.\n\nRefresh Cache:\nReloads the home screen with \"uicache\"\n\nMore information in the Developer section of the Settings page.": @"\n请仔细阅读！\n\n要再次查看本信息，请按设置页或更新日志页右上角的按钮。\n\n重启：\n完全重启设备\n\n关机：\n完全关闭设备电源\n\n软重启：\n重启内核以外的所有内容，通常能保留越狱\n\n注销：\n按你在 PowerApp 设置中选择的命令注销。\n\n安全模式：\n以安全模式注销。\n\n退出安全模式：\n用 sbreload 注销以退出安全模式。\n\n刷新缓存：\n用 \"uicache\" 重新加载主屏幕\n\n更多信息见设置页的\"开发者\"分区。",
        };
    });

    NSString *translated = map[input];
    if (translated != nil) {
        return translated;
    }

    // 动态版本号的检查更新提示
    if ([input hasPrefix:@"PowerApp v"]) {
        if ([input hasSuffix:@"\nAvailable!"]) {
            return [input stringByReplacingOccurrencesOfString:@"\nAvailable!" withString:@"\n新版本可用！"];
        }
        if ([input hasSuffix:@"\nis available but for some reason you don't have Sileo or Cydia."]) {
            return [input stringByReplacingOccurrencesOfString:@"\nis available but for some reason you don't have Sileo or Cydia."
                                                  withString:@"\n有新版本，但出于某种原因你没有 Sileo 或 Cydia。"];
        }
    }

    return input;
}

// MARK: - 去除启动提示弹窗

static void (*OriginalPresentViewController)(id, SEL, UIViewController *, BOOL, void (^)(void));

static void HookedPresentViewController(id self, SEL _cmd, UIViewController *viewController,
                                        BOOL animated, void (^completion)(void)) {
    if ([viewController isKindOfClass:[UIAlertController class]]) {
        UIAlertController *alert = (UIAlertController *)viewController;
        NSString *title = alert.title;
        NSString *message = alert.message;
        BOOL isWelcomeAlert = ([title containsString:@"Thank You For Using"] ||
                               ([title containsString:@"PowerApp!"] && [message containsString:@"PLEASE READ"]));
        if (isWelcomeAlert) {
            os_log(TweakLog(), "Suppressed welcome alert: %{public}@", title);
            if (completion != NULL) {
                completion();
            }
            return;
        }
    }
    if (OriginalPresentViewController != NULL) {
        OriginalPresentViewController(self, _cmd, viewController, animated, completion);
    }
}

// MARK: - 文本控件 hook

static void (*OriginalUILabelSetText)(id, SEL, NSString *);

static void HookedUILabelSetText(id self, SEL _cmd, NSString *text) {
    if (OriginalUILabelSetText != NULL) {
        OriginalUILabelSetText(self, _cmd, PZTranslateString(text));
    }
}

static void (*OriginalUIButtonSetTitle)(id, SEL, NSString *, UIControlState);

static void HookedUIButtonSetTitle(id self, SEL _cmd, NSString *title, UIControlState state) {
    if (OriginalUIButtonSetTitle != NULL) {
        OriginalUIButtonSetTitle(self, _cmd, PZTranslateString(title), state);
    }
}

static void (*OriginalUIBarButtonItemSetTitle)(id, SEL, NSString *);

static void HookedUIBarButtonItemSetTitle(id self, SEL _cmd, NSString *title) {
    if (OriginalUIBarButtonItemSetTitle != NULL) {
        OriginalUIBarButtonItemSetTitle(self, _cmd, PZTranslateString(title));
    }
}

static void (*OriginalUIViewControllerSetTitle)(id, SEL, NSString *);

static void HookedUIViewControllerSetTitle(id self, SEL _cmd, NSString *title) {
    if (OriginalUIViewControllerSetTitle != NULL) {
        OriginalUIViewControllerSetTitle(self, _cmd, PZTranslateString(title));
    }
}

static void (*OriginalUINavigationItemSetTitle)(id, SEL, NSString *);

static void HookedUINavigationItemSetTitle(id self, SEL _cmd, NSString *title) {
    if (OriginalUINavigationItemSetTitle != NULL) {
        OriginalUINavigationItemSetTitle(self, _cmd, PZTranslateString(title));
    }
}

static void (*OriginalUITextViewSetText)(id, SEL, NSString *);

static void HookedUITextViewSetText(id self, SEL _cmd, NSString *text) {
    if (OriginalUITextViewSetText != NULL) {
        OriginalUITextViewSetText(self, _cmd, PZTranslateString(text));
    }
}

static void (*OriginalUINavigationBarPushItem)(id, SEL, UINavigationItem *, BOOL);

static void HookedUINavigationBarPushItem(id self, SEL _cmd, UINavigationItem *item, BOOL animated) {
    if (item != nil) {
        item.title = PZTranslateString(item.title);
        item.leftBarButtonItem.title = PZTranslateString(item.leftBarButtonItem.title);
        item.rightBarButtonItem.title = PZTranslateString(item.rightBarButtonItem.title);
    }
    if (OriginalUINavigationBarPushItem != NULL) {
        OriginalUINavigationBarPushItem(self, _cmd, item, animated);
    }
}

static UISegmentedControl *(*OriginalSegmentedInitWithItems)(id, SEL, NSArray *);

static UISegmentedControl *HookedSegmentedInitWithItems(id self, SEL _cmd, NSArray *items) {
    if (OriginalSegmentedInitWithItems != NULL) {
        NSMutableArray *translated = [NSMutableArray arrayWithCapacity:items.count];
        for (id item in items) {
            if ([item isKindOfClass:[NSString class]]) {
                [translated addObject:PZTranslateString(item)];
            } else {
                [translated addObject:item];
            }
        }
        return OriginalSegmentedInitWithItems(self, _cmd, translated);
    }
    return nil;
}

static void PZTranslateViewTree(UIView *view) {
    if (view == nil) {
        return;
    }
    if ([view isKindOfClass:[UILabel class]]) {
        UILabel *label = (UILabel *)view;
        label.text = PZTranslateString(label.text);
    } else if ([view isKindOfClass:[UIButton class]]) {
        UIButton *button = (UIButton *)view;
        NSArray<NSNumber *> *states = @[@(UIControlStateNormal), @(UIControlStateHighlighted),
                                       @(UIControlStateSelected), @(UIControlStateDisabled)];
        for (NSNumber *stateNumber in states) {
            UIControlState state = (UIControlState)stateNumber.unsignedIntegerValue;
            NSString *title = [button titleForState:state];
            if (title.length > 0) {
                [button setTitle:PZTranslateString(title) forState:state];
            }
        }
    } else if ([view isKindOfClass:[UITextView class]]) {
        UITextView *textView = (UITextView *)view;
        if (textView.text.length > 0) {
            textView.text = PZTranslateString(textView.text);
        }
    } else if ([view isKindOfClass:[UISegmentedControl class]]) {
        UISegmentedControl *segmented = (UISegmentedControl *)view;
        for (NSUInteger index = 0; index < segmented.numberOfSegments; index++) {
            NSString *title = [segmented titleForSegmentAtIndex:index];
            if (title.length > 0) {
                [segmented setTitle:PZTranslateString(title) forSegmentAtIndex:index];
            }
        }
    }
    for (UIView *subview in view.subviews) {
        PZTranslateViewTree(subview);
    }
}

static void PZTranslateNavigationBar(UINavigationBar *bar) {
    if (bar == nil) {
        return;
    }
    for (UINavigationItem *item in bar.items) {
        item.title = PZTranslateString(item.title);
        item.prompt = PZTranslateString(item.prompt);
        item.leftBarButtonItem.title = PZTranslateString(item.leftBarButtonItem.title);
        item.rightBarButtonItem.title = PZTranslateString(item.rightBarButtonItem.title);
        item.backBarButtonItem.title = PZTranslateString(item.backBarButtonItem.title);
    }
    PZTranslateViewTree(bar);
}

static void (*OriginalVCViewWillAppear)(id, SEL, BOOL);

static void HookedVCViewWillAppear(id self, SEL _cmd, BOOL animated) {
    if (OriginalVCViewWillAppear != NULL) {
        OriginalVCViewWillAppear(self, _cmd, animated);
    }
    if ([self isKindOfClass:[UIViewController class]]) {
        UIViewController *vc = (UIViewController *)self;
        PZTranslateNavigationBar(vc.navigationController.navigationBar);
        PZTranslateViewTree(vc.view);
    }
}

// MARK: - 弹窗构造 hook

static UIAlertController *(*OriginalAlertControllerWithTitle)(id, SEL, NSString *, NSString *, UIAlertControllerStyle);

static UIAlertController *HookedAlertControllerWithTitle(id self, SEL _cmd, NSString *title, NSString *message,
                                                         UIAlertControllerStyle preferredStyle) {
    if (OriginalAlertControllerWithTitle != NULL) {
        return OriginalAlertControllerWithTitle(self, _cmd, PZTranslateString(title), PZTranslateString(message), preferredStyle);
    }
    return nil;
}

static UIAlertAction *(*OriginalAlertActionWithTitle)(id, SEL, NSString *, UIAlertActionStyle, void (^)(UIAlertAction *));

static UIAlertAction *HookedAlertActionWithTitle(id self, SEL _cmd, NSString *title, UIAlertActionStyle style,
                                                 void (^handler)(UIAlertAction *)) {
    if (OriginalAlertActionWithTitle != NULL) {
        return OriginalAlertActionWithTitle(self, _cmd, PZTranslateString(title), style, handler);
    }
    return nil;
}

// MARK: - 安装

static void PZHook(Class cls, SEL sel, IMP hook, IMP *original) {
    if (cls != Nil) {
        MSHookMessageEx(cls, sel, hook, original);
    }
}

__attribute__((constructor)) static void TweakInitialize(void) {
    // Apelin 的 confirm_loaded 通过这个标记与 build id 确认加载，保持原样。
    os_log(TweakLog(), "ApelinLoaded %{public}s in %{public}s", APELIN_BUILD_ID, getprogname());

    PZHook(objc_getClass("UIViewController"),
           @selector(presentViewController:animated:completion:),
           (IMP)HookedPresentViewController,
           (IMP *)&OriginalPresentViewController);

    PZHook(objc_getClass("UILabel"), @selector(setText:), (IMP)HookedUILabelSetText, (IMP *)&OriginalUILabelSetText);
    PZHook(objc_getClass("UIButton"), @selector(setTitle:forState:), (IMP)HookedUIButtonSetTitle, (IMP *)&OriginalUIButtonSetTitle);
    PZHook(objc_getClass("UIBarButtonItem"), @selector(setTitle:), (IMP)HookedUIBarButtonItemSetTitle, (IMP *)&OriginalUIBarButtonItemSetTitle);
    PZHook(objc_getClass("UIViewController"), @selector(setTitle:), (IMP)HookedUIViewControllerSetTitle, (IMP *)&OriginalUIViewControllerSetTitle);
    PZHook(objc_getClass("UINavigationItem"), @selector(setTitle:), (IMP)HookedUINavigationItemSetTitle, (IMP *)&OriginalUINavigationItemSetTitle);
    PZHook(objc_getClass("UITextView"), @selector(setText:), (IMP)HookedUITextViewSetText, (IMP *)&OriginalUITextViewSetText);
    PZHook(objc_getClass("UINavigationBar"), @selector(pushNavigationItem:animated:),
           (IMP)HookedUINavigationBarPushItem, (IMP *)&OriginalUINavigationBarPushItem);
    PZHook(objc_getClass("UISegmentedControl"), @selector(initWithItems:),
           (IMP)HookedSegmentedInitWithItems, (IMP *)&OriginalSegmentedInitWithItems);
    PZHook(objc_getClass("UIViewController"), @selector(viewWillAppear:),
           (IMP)HookedVCViewWillAppear, (IMP *)&OriginalVCViewWillAppear);

    Class alertMeta = object_getClass(objc_getClass("UIAlertController"));
    PZHook(alertMeta, @selector(alertControllerWithTitle:message:preferredStyle:),
           (IMP)HookedAlertControllerWithTitle, (IMP *)&OriginalAlertControllerWithTitle);

    Class actionMeta = object_getClass(objc_getClass("UIAlertAction"));
    PZHook(actionMeta, @selector(actionWithTitle:style:handler:),
           (IMP)HookedAlertActionWithTitle, (IMP *)&OriginalAlertActionWithTitle);
}
