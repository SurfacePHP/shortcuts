#import "SurfaceApplePlugin.h"
#import <objc/runtime.h>

static NSString *launch;

static void performShortcut(id delegate, SEL selector, UIWindowScene *scene,
                            UIApplicationShortcutItem *item, void (^complete)(BOOL)) {
    launch = item.type;
    complete(YES);
}

// Called while NSH configures its own scene delegate, before UIKit queries it.
void surface_register_shortcuts(Class delegate, UISceneConnectionOptions *options) {
    SEL action = @selector(windowScene:performActionForShortcutItem:completionHandler:);
    class_addMethod(delegate, action, (IMP)performShortcut, "v@:@@@?");
    if (options.shortcutItem) launch = options.shortcutItem.type;
}

SURFACE_APPLE_PLUGIN(shortcuts, ^(NSString *op, NSDictionary *args, SurfaceCompletion done) {
    UIApplication *app = UIApplication.sharedApplication;
    if ([op isEqualToString:@"take"]) { done(launch, nil); launch = nil; return; }
    if ([op isEqualToString:@"pin"]) { done(@NO, nil); return; }
    if ([op isEqualToString:@"ids"]) { done([app.shortcutItems valueForKey:@"type"] ?: @[], nil); return; }
    NSString *key = args[@"id"], *label = args[@"label"];
    BOOL add = [op isEqualToString:@"set"];
    if ((!add && ![op isEqualToString:@"remove"]) || ![key isKindOfClass:NSString.class] || !key.length ||
        (add && (![label isKindOfClass:NSString.class] || !label.length))) { done(nil, @"Invalid shortcut"); return; }
    NSMutableArray *items = [NSMutableArray new];
    for (UIApplicationShortcutItem *item in app.shortcutItems)
        if (![item.type isEqualToString:key]) [items addObject:item];
    if (add) {
        if (items.count >= 4) { done(@NO, nil); return; }
        [items addObject:[[UIApplicationShortcutItem alloc] initWithType:key localizedTitle:label
            localizedSubtitle:nil icon:nil userInfo:nil]];
    }
    app.shortcutItems = items;
    done(@YES, nil);
})
