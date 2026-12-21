// helpers.h — standalone subset of EZCompleteAI's helpers.
// The full helpers.m carries chat/gallery/thread machinery these apps do
// not ship; the shared classes ported here only need the EZLog surface.
#import <Foundation/Foundation.h>
typedef NS_ENUM(NSInteger, EZLogLevel) {
    EZLogLevelDebug = 0, EZLogLevelInfo = 1,
    EZLogLevelWarning = 2, EZLogLevelError = 3,
};
void EZLog(EZLogLevel level, NSString *tag, NSString *message);
#define EZLogf(level, tag, fmt, ...) EZLog((level),(tag),[NSString stringWithFormat:(fmt),##__VA_ARGS__])
