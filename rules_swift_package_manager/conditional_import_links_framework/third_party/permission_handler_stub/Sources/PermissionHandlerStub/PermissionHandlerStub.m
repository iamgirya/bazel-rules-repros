// Objective-C source that mirrors permission_handler_apple's pattern:
// system frameworks are imported only inside #if guards controlled by
// the manifest's cSettings.define values.  When the define is 0, SwiftPM
// compiles the import out; the framework is never used or autolinked.
#import <Foundation/Foundation.h>

#if PERMISSION_EVENTS
#import <EventKit/EventKit.h>
#endif

#if PERMISSION_ASSISTANT
#import <Intents/Intents.h>
#endif

@interface PermissionHandlerStub : NSObject
@end

@implementation PermissionHandlerStub
@end
