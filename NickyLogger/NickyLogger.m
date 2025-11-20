//
//  NickyLogger.m
//  DPLife
//
//  Created by NickyTsui on 2020/11/5.
//  Copyright © 2020 Nickytsui. All rights reserved.
//

#import "NickyLogger.h"
#import <UIKit/UIKit.h>
@interface NickyLogger ()
@property (strong,nonatomic) NSMutableString             *logContent;
@end
@implementation NickyLogger
+ (void)load{
    [super load];
    BOOL usingProdEnv = [NSUserDefaults.standardUserDefaults boolForKey:NICKY_LOG_STARTUP_LOGGER_ENV_KEY];
    NickyLogger.logger.usingProdEnv = usingProdEnv;
    NSLog(@"当前使用的API配置为[%@]", NickyLogger.logger.usingProdEnv ? @"正式" : @"测试");
    BOOL startupLogger = [NSUserDefaults.standardUserDefaults boolForKey:NICKY_LOG_STARTUP_LOGGER_KEY];
    if (startupLogger){
        [NickyLogger.logger start];
    }
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if (UIApplication.sharedApplication.applicationSupportsShakeToEdit == false){
            [UIApplication.sharedApplication setApplicationSupportsShakeToEdit:YES];
        }
    });
}

+ (instancetype)shareInstance{
    return self.logger;
}
+ (instancetype)logger{
    static dispatch_once_t onceToken;
    static NickyLogger *logger;
    dispatch_once(&onceToken, ^{
        logger = [[NickyLogger alloc]init];
    });
    return logger;
}
+ (void)setProdEnv:(BOOL)usingProdEnv{
    NickyLogger.logger.usingProdEnv = usingProdEnv;
    [NSUserDefaults.standardUserDefaults setBool:usingProdEnv forKey:NICKY_LOG_STARTUP_LOGGER_ENV_KEY];
    [NSUserDefaults.standardUserDefaults synchronize];
    
    UILabel *label = [[UILabel alloc]initWithFrame:UIScreen.mainScreen.bounds];
    label.numberOfLines = 0;
    label.backgroundColor = [UIColor whiteColor];
    label.text = [@"请等待5秒钟..." stringByAppendingFormat:@"\n正在切换到[%@环境]\nApp将会结束，请再次自行启动",usingProdEnv ? @"正式" : @"测试"];
    label.textAlignment = NSTextAlignmentCenter;
    label.font = [UIFont boldSystemFontOfSize:40];
    label.userInteractionEnabled = true;
//
    UIWindow *window = nil;
    if (@available(iOS 13.0, *)) {
        for (UIWindowScene *scene in UIApplication.sharedApplication.connectedScenes) {
            if ([scene isKindOfClass:UIWindowScene.class]) {
                for (UIWindow *w in scene.windows) {
                    if (w.isKeyWindow) {
                        window = w;
                        break;
                    }
                }
            }
        }
        if (window == nil) {
            window = UIApplication.sharedApplication.keyWindow;
        }
    } else {
        window = UIApplication.sharedApplication.keyWindow;
    }
    [window addSubview:label];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        exit(0);
    });
    
}
+ (void)setStartupLogger:(BOOL)startupLogger{
    [NSUserDefaults.standardUserDefaults setBool:startupLogger forKey:NICKY_LOG_STARTUP_LOGGER_KEY];
    [NSUserDefaults.standardUserDefaults synchronize];
}
+ (void)log:(NSString *)content{
    [NickyLogger.logger log:content];
}

- (void)log:(NSString *)content{
    if (!self.logging){
        return;
    }
    if (self.logContent && [self.logContent isKindOfClass:[NSMutableString class]]) {
        [self.logContent appendFormat:@"%@\n\n",content];
    }
}
- (void)start{
    self.logContent = [[NSMutableString alloc]init];
    self.logging = YES;
}
- (void)stop:(void (^)(NSString *))finishBlock{
    self.logging = NO;
    if (finishBlock){
        finishBlock(self.logContent.copy);
    }
    _logContent = nil;
}
- (NSString *)currentContent {
    return self.logContent;
}
@end

