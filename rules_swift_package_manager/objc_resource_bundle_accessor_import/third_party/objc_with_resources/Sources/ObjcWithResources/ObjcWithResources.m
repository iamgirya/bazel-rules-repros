// Xcode puts resource_bundle_accessor.h on the header search path, so this
// import works there.
#import "resource_bundle_accessor.h"
#import "ObjcWithResources.h"

@implementation ObjcGreeter
+ (NSString *)greeting {
    NSBundle *bundle = SWIFTPM_MODULE_BUNDLE;
    NSURL *url = [bundle URLForResource:@"greeting" withExtension:@"txt"];
    NSError *error = nil;
    NSString *text = [NSString stringWithContentsOfURL:url
                                              encoding:NSUTF8StringEncoding
                                                 error:&error];
    return text ? [text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]]
                : @"(resource not found)";
}
@end
