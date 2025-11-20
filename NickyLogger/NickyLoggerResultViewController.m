//
//  NickyLoggerResultViewController.m
//  DPLife
//
//  Created by NickyTsui on 2020/11/5.
//  Copyright © 2020 Nickytsui. All rights reserved.
//

#import "NickyLoggerResultViewController.h"

@interface NickyLoggerResultViewController ()
@property (weak, nonatomic) IBOutlet UITextView *textView;

@end

@implementation NickyLoggerResultViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.textView.text = self.logContent;
    // Do any additional setup after loading the view from its nib.
}
- (void)setLogContent:(NSString *)logContent{
    _logContent = logContent;
    self.textView.text = logContent;
}
- (IBAction)closeAction:(id)sender {
    [self dismissViewControllerAnimated:YES completion:nil];
}
- (IBAction)cpContentAction:(id)sender {
    UIPasteboard.generalPasteboard.string = self.logContent;
}
- (IBAction)onShareAction:(id)sender {
    NSString *item = self.logContent;
    

    // 1. 临时文件路径
    NSString *tempDir = NSTemporaryDirectory();
    NSString *filePath = [tempDir stringByAppendingPathComponent:@"applog.txt"];
    NSURL *fileURL = [NSURL fileURLWithPath:filePath];
    
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_BACKGROUND, 0), ^{
        // 2. 写入文件（UTF-8 编码）
        NSError *error = nil;
        BOOL success = [item writeToFile:filePath atomically:YES encoding:NSUTF8StringEncoding error:&error];
        if (!success) {
            NSLog(@"写入文件失败: %@", error);
            return;
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            // 3. 创建 UIActivityViewController
            UIActivityViewController *activityVC = [[UIActivityViewController alloc] initWithActivityItems:@[fileURL] applicationActivities:nil];
            
            // iPad 上需要指定弹出位置
            if (([UIDevice currentDevice].userInterfaceIdiom == UIUserInterfaceIdiomPad)) {
                activityVC.popoverPresentationController.sourceView = self.view;
                activityVC.popoverPresentationController.sourceRect = CGRectMake(self.view.bounds.size.width/2,
                                                                                 self.view.bounds.size.height/2,
                                                                                 0, 0);
                activityVC.popoverPresentationController.permittedArrowDirections = 0;
            }
            // 4. 显示分享界面
            [self presentViewController:activityVC animated:YES completion:nil];
        });
    });
    
    
}

/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

@end
