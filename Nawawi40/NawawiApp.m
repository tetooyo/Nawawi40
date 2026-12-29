#import <UIKit/UIKit.h>

@interface HadithDetailViewController : UIViewController
@property (nonatomic, strong) NSDictionary *hadith;
@property (nonatomic, strong) UIWebView *webView;
@end

@implementation HadithDetailViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0.08 green:0.09 blue:0.11 alpha:1.0];

    NSNumber *num = self.hadith[@"number"] ?: @1;
    self.title = [NSString stringWithFormat:@"Хадис %@", num];

    self.webView = [[UIWebView alloc] initWithFrame:self.view.bounds];
    self.webView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    self.webView.backgroundColor = [UIColor colorWithRed:0.08 green:0.09 blue:0.11 alpha:1.0];
    self.webView.opaque = NO;
    [self.view addSubview:self.webView];

    [self renderHadith];
}

- (void)renderHadith {
    NSString *title = self.hadith[@"title"] ?: @"";
    NSString *text = self.hadith[@"translation"] ?: @"";
    NSString *source = self.hadith[@"source"] ?: @"";

    NSString *sourceBlock = @"";
    if (source.length > 0) {
        sourceBlock = [NSString stringWithFormat:@"<div class='src'>%@</div>", source];
    }

    NSString *html = [NSString stringWithFormat:
        @"<!DOCTYPE html><html lang='ru'><head><meta charset='utf-8'>"
         "<meta name='viewport' content='width=device-width, initial-scale=1.0'>"
         "<style>"
         "body { background:#14171c; color:#f2f4f8; font-family:-apple-system,sans-serif; padding:20px 22px; line-height:1.65; }"
         "h1 { font-size:20px; color:#4ade80; margin:0 0 16px 0; }"
         ".tr { font-size:18px; color:#e5e7eb; white-space:pre-line; }"
         ".src { font-size:14px; color:#9ca3af; margin-top:18px; }"
         "</style></head><body>"
         "<h1>%@</h1><div class='tr'>%@</div>%@</body></html>",
        title, text, sourceBlock
    ];

    [self.webView loadHTMLString:html baseURL:nil];
}

@end

@interface HadithListViewController : UITableViewController
@property (nonatomic, strong) NSArray<NSDictionary *> *hadiths;
@end

@implementation HadithListViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"40 хадисов ан-Навави";
    self.tableView.backgroundColor = [UIColor colorWithRed:0.08 green:0.09 blue:0.11 alpha:1.0];
    self.tableView.separatorColor = [UIColor colorWithRed:0.18 green:0.20 blue:0.24 alpha:1.0];
    [self loadHadiths];
}

- (void)loadHadiths {
    NSString *path = [[NSBundle mainBundle] pathForResource:@"hadiths" ofType:@"json"];
    if (path) {
        NSData *data = [NSData dataWithContentsOfFile:path];
        if (data) {
            id json = [NSJSONSerialization JSONObjectWithData:data options:0 error:nil];
            if ([json isKindOfClass:[NSArray class]]) {
                self.hadiths = json;
            }
        }
    }
    if (!self.hadiths) {
        self.hadiths = @[];
    }
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.hadiths.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *cellId = @"HadithCell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:cellId];
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:cellId];
        cell.backgroundColor = [UIColor colorWithRed:0.08 green:0.09 blue:0.11 alpha:1.0];
        cell.textLabel.textColor = [UIColor whiteColor];
        cell.textLabel.font = [UIFont systemFontOfSize:16.0];
        cell.textLabel.numberOfLines = 2;
        cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
        UIView *sel = [[UIView alloc] init];
        sel.backgroundColor = [UIColor colorWithRed:0.15 green:0.18 blue:0.23 alpha:1.0];
        cell.selectedBackgroundView = sel;
    }

    NSDictionary *h = self.hadiths[indexPath.row];
    cell.textLabel.text = [NSString stringWithFormat:@"%@. %@", h[@"number"], h[@"title"]];
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 56.0;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    HadithDetailViewController *detail = [[HadithDetailViewController alloc] init];
    detail.hadith = self.hadiths[indexPath.row];
    [self.navigationController pushViewController:detail animated:YES];
}

@end

@interface NawawiAppDelegate : UIResponder <UIApplicationDelegate>
@property (nonatomic, strong) UIWindow *window;
@end

@implementation NawawiAppDelegate

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    self.window = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];

    HadithListViewController *listVC = [[HadithListViewController alloc] initWithStyle:UITableViewStylePlain];
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:listVC];
    nav.navigationBar.barStyle = UIBarStyleBlack;
    nav.navigationBar.tintColor = [UIColor colorWithRed:0.30 green:0.85 blue:0.50 alpha:1.0];

    self.window.rootViewController = nav;
    [self.window makeKeyAndVisible];
    return YES;
}

@end