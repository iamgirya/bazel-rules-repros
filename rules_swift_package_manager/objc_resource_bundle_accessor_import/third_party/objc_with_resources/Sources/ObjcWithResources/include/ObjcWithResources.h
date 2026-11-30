#pragma once

#ifdef __OBJC__
#import <Foundation/Foundation.h>

@interface ObjcGreeter : NSObject
+ (NSString *)greeting;
@end
#endif
