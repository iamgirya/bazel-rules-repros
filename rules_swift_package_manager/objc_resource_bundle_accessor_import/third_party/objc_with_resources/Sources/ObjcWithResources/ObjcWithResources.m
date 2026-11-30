// SwiftPM places resource_bundle_accessor.h in a target-specific derived-sources
// directory and adds that directory to the header search path.  Some packages
// import the header explicitly rather than relying on the compiler's -include
// flag.  This file reproduces that pattern.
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
