#import "helpers.h"
void EZLog(EZLogLevel level, NSString *tag, NSString *message) {
    static const char *names[] = {"DEBUG", "INFO", "WARN", "ERROR"};
    NSLog(@"[EZ %s] %@: %@", names[MIN(MAX(level, 0), 3)], tag, message);
}
