//
//  NickyLogger.h
//  DPLife
//
//  Created by NickyTsui on 2020/11/5.
//  Copyright © 2020 Nickytsui. All rights reserved.
//

#import <Foundation/Foundation.h>

#define NICKY_LOG_STARTUP_LOGGER_KEY @"_startup_logger"
#define NICKY_LOG_STARTUP_LOGGER_ENV_KEY @"_startup_logger_usingProdEnv"

typedef void(^NickyLoggerRequiredPresentSetting)(void);
@interface NickyLogger : NSObject
@property (assign,nonatomic) BOOL               usingProdEnv;
@property (assign,nonatomic) BOOL               logging;
@property (copy, nonatomic) NSString    *currentContent;
@property (copy, nonatomic) NickyLoggerRequiredPresentSetting presentSettingBlock;
+ (instancetype)shareInstance;
+ (instancetype)logger;

+ (void)setProdEnv:(BOOL)usingProdEnv;

+ (void)setStartupLogger:(BOOL)startupLogger;

- (void)start;

- (void)stop:(void(^)(NSString *content))finishBlock;

+ (void)log:(NSString *)content;


@end

 
