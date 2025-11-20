//
//  UIViewController+NickyLogger.m
//  DPLife
//
//  Created by NickyTsui on 2020/11/5.
//  Copyright © 2020 Nickytsui. All rights reserved.
//

#import "UIViewController+NickyLogger.h"
#import "NickyLogger.h"
#import "NickyLoggerResultViewController.h"

@implementation UIViewController (NickyLogger)
- (void)motionEnded:(UIEventSubtype)motion withEvent:(UIEvent *)event{
    //摇动结束
    if (event.subtype == UIEventSubtypeMotionShake)
    {
        // your code
        __weak typeof(self) weakSelf = self;
        UIAlertController *alertController = [UIAlertController alertControllerWithTitle:@"老徐调试工具" message:@"选择操作" preferredStyle:UIAlertControllerStyleActionSheet];
    
        BOOL startup = [NSUserDefaults.standardUserDefaults boolForKey:NICKY_LOG_STARTUP_LOGGER_KEY];
        
        [alertController addAction:[UIAlertAction actionWithTitle:@"打开日志" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
            
            NickyLoggerResultViewController *result = [[NickyLoggerResultViewController alloc]init];
            result.logContent = NickyLogger.logger.currentContent;
            [weakSelf presentViewController:result animated:YES completion:nil];
        }]];
        
        if (NickyLogger.logger.logging){
            [alertController addAction:[UIAlertAction actionWithTitle:@"停止记录并打开" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
                [NickyLogger.logger stop:^(NSString *content) {
                    NickyLoggerResultViewController *result = [[NickyLoggerResultViewController alloc]init];
                    result.logContent = content;
                    result.modalPresentationStyle = UIModalPresentationFullScreen;
                    [weakSelf presentViewController:result animated:YES completion:nil];
                    
                }];
            }]];
            
        }else{
            [alertController addAction:[UIAlertAction actionWithTitle:@"开始记录" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
                [NickyLogger.logger start];
            }]];
        }
        if (startup){
            [alertController addAction:[UIAlertAction actionWithTitle:@"关闭启动时记录" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
                [NickyLogger setStartupLogger:NO];
            }]];
        }
        else{
            [alertController addAction:[UIAlertAction actionWithTitle:@"启动时开始记录" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
                [NickyLogger setStartupLogger:YES];
            }]];
        }
        
        NSString *env = NickyLogger.logger.usingProdEnv ? @"正式环境" : @"测试环境";
        NSString *toenv = NickyLogger.logger.usingProdEnv ? @"测试环境" : @"正式环境";
        [alertController addAction:[UIAlertAction actionWithTitle:[NSString stringWithFormat:@"切换为%@(当前%@)",toenv,env] style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
            [NickyLogger setProdEnv:!NickyLogger.logger.usingProdEnv];
        }]];
        [alertController addAction:[UIAlertAction actionWithTitle:@"打开设置" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
//            [NickyLoggerBridge toSetting:weakSelf];
            if (NickyLogger.shareInstance.presentSettingBlock) {
                NickyLogger.shareInstance.presentSettingBlock();
            }
//            XSettingViewController *vc = [[XSettingViewController alloc]init];
//            [weakSelf presentViewController:vc animated:YES completion:^{
//                
//            }];
        }]];
        [alertController addAction:[UIAlertAction actionWithTitle:@"取消" style:UIAlertActionStyleCancel handler:^(UIAlertAction * _Nonnull action) {
            
        }]];
        [self presentViewController:alertController animated:YES completion:^{
            
        }];
    }
}
@end

