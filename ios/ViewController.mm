#import <UIKit/UIKit.h>

// 调用 C++ 函数
extern "C" {
    int calculate_sum(int a, int b);
    const char* get_message();
}

@interface ViewController : UIViewController

@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *messageLabel;
@property (nonatomic, strong) UILabel *resultLabel;
@property (nonatomic, strong) UIButton *testButton;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor = [UIColor whiteColor];

    // 标题
    self.titleLabel = [[UILabel alloc] init];

    self.titleLabel.text = @"IOSJGT";
    self.titleLabel.font =
        [UIFont boldSystemFontOfSize:32];

    self.titleLabel.textAlignment =
        NSTextAlignmentCenter;

    // 欢迎文字
    self.messageLabel = [[UILabel alloc] init];

    self.messageLabel.text = @"Hello iPhone!";
    self.messageLabel.font =
        [UIFont systemFontOfSize:22];

    self.messageLabel.textAlignment =
        NSTextAlignmentCenter;

    // 测试按钮
    self.testButton =
        [UIButton buttonWithType:UIButtonTypeSystem];

    [self.testButton setTitle:@"运行 C++ 测试"
                    forState:UIControlStateNormal];

    self.testButton.titleLabel.font =
        [UIFont boldSystemFontOfSize:20];

    [self.testButton addTarget:self
                        action:@selector(runTest)
              forControlEvents:UIControlEventTouchUpInside];

    // 结果文字
    self.resultLabel = [[UILabel alloc] init];

    self.resultLabel.text = @"等待测试...";
    self.resultLabel.font =
        [UIFont systemFontOfSize:18];

    self.resultLabel.textAlignment =
        NSTextAlignmentCenter;

    self.resultLabel.numberOfLines = 0;

    // 添加控件
    [self.view addSubview:self.titleLabel];
    [self.view addSubview:self.messageLabel];
    [self.view addSubview:self.testButton];
    [self.view addSubview:self.resultLabel];
}

// 自动调整布局
- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];

    CGFloat width = self.view.bounds.size.width;
    CGFloat centerY = self.view.bounds.size.height / 2;

    self.titleLabel.frame =
        CGRectMake(20, centerY - 180, width - 40, 50);

    self.messageLabel.frame =
        CGRectMake(20, centerY - 110, width - 40, 40);

    self.testButton.frame =
        CGRectMake(40, centerY - 30, width - 80, 55);

    self.resultLabel.frame =
        CGRectMake(20, centerY + 60, width - 40, 100);
}

// 点击按钮调用 C++
- (void)runTest {

    int result = calculate_sum(100, 200);

    NSString *message =
        [NSString stringWithUTF8String:get_message()];

    self.resultLabel.text =
        [NSString stringWithFormat:
            @"%@\n100 + 200 = %d",
            message,
            result];
}

@end
