/* 앱 설정 → 오픈소스 라이선스 및 개인정보 (included by three_ds_home.m after three_ds_appearance_page.m).
 * Displays CartDeck's local-only privacy summary and full verbatim license texts for RetroArch and
 * every bundled open-source libretro core from multisystem/licenses/. */

@interface RADeckLicenseDetail : UIViewController
@property(nonatomic, copy) NSString *licenseTitle;
@property(nonatomic, copy) NSString *filePath;
@property(nonatomic, strong) UITextView *textView;
@end

@implementation RADeckLicenseDetail
- (void)viewDidLoad
{
   [super viewDidLoad];
   self.title = self.licenseTitle ?: CDLoc(@"licenses.title", @"Open Source & Privacy");
   self.view.backgroundColor = rd_bg();

   UITextView *tv = [[UITextView alloc] init];
   tv.translatesAutoresizingMaskIntoConstraints = NO;
   tv.editable = NO;
   tv.selectable = YES;
   tv.alwaysBounceVertical = YES;
   tv.backgroundColor = UIColor.clearColor;
   tv.textColor = rd_ink();
   tv.font = [UIFont monospacedSystemFontOfSize:12.0 weight:UIFontWeightRegular];
   tv.textContainerInset = UIEdgeInsetsMake(16, 16, 32, 16);
   NSString *body = self.filePath.length
      ? [NSString stringWithContentsOfFile:self.filePath encoding:NSUTF8StringEncoding error:nil]
      : nil;
   if (!body.length && self.filePath.length)
      body = [NSString stringWithContentsOfFile:self.filePath encoding:NSISOLatin1StringEncoding error:nil];
   tv.text = body.length ? body : CDLoc(@"licenses.unavailable", @"License text could not be loaded.");
   [self.view addSubview:tv];
   self.textView = tv;
   [NSLayoutConstraint activateConstraints:@[
      [tv.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor],
      [tv.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
      [tv.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
      [tv.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor]
   ]];
}
- (void)traitCollectionDidChange:(UITraitCollection *)previous
{
   [super traitCollectionDidChange:previous];
   self.view.backgroundColor = rd_bg();
   self.textView.textColor = rd_ink();
}
@end

@interface RADeckLicenses : UITableViewController
@property(nonatomic, strong) NSArray<NSDictionary<NSString *, NSString *> *> *items;
@end

@implementation RADeckLicenses
- (void)viewDidLoad
{
   [super viewDidLoad];
   self.title = CDLoc(@"licenses.title", @"Open Source & Privacy");
   rd_tactical_table(self.tableView, YES);
   [self.tableView registerClass:RADeckAppSettingCell.class forCellReuseIdentifier:@"rlpRow"];
   [self loadBundledLicenses];
}

- (void)loadBundledLicenses
{
   NSString *resRoot = [NSBundle mainBundle].resourcePath;
   NSString *licDir  = [resRoot stringByAppendingPathComponent:@"multisystem/licenses"];
   NSFileManager *fm = [NSFileManager defaultManager];
   NSMutableArray<NSDictionary<NSString *, NSString *> *> *list = [NSMutableArray array];

   void (^addEntry)(NSString *, NSString *, NSString *, NSString *) =
      ^(NSString *title, NSString *sub, NSString *badge, NSString *file) {
      NSString *path = [licDir stringByAppendingPathComponent:file];
      if (![fm fileExistsAtPath:path])
         return;
      [list addObject:@{
         @"title": title ?: @"",
         @"sub":   sub ?: @"",
         @"badge": badge ?: @"",
         @"path":  path
      }];
   };

   addEntry(CDLoc(@"licenses.summary_row", @"CartDeck Open Source Notices"),
            CDLoc(@"licenses.summary_sub", @"Core repositories, pinned commits & privacy"),
            @"MD", @"CartDeck-OpenSource-Notices.md");
   addEntry(@"RetroArch", @"libretro frontend", @"GPL-3.0", @"RetroArch-GPL-3.0.txt");
   addEntry(@"Azahar", @"3DS", @"GPL-3.0", @"Azahar-GPL-3.0.txt");
   addEntry(@"Azahar · GPLv2", @"3DS", @"GPL-2.0+", @"Azahar-GPL-2.0.txt");
   addEntry(@"MoltenVK", @"Vulkan · Metal", @"Apache-2.0", @"MoltenVK.txt");
   addEntry(@"FAAD2", @"3DS · Azahar", @"GPL-2.0+", @"FAAD2.txt");
   addEntry(@"SoundTouch", @"3DS · Azahar", @"LGPL-2.1", @"SoundTouch-LGPL.txt");
   addEntry(@"libarchive", @"CartDeck", @"BSD", @"libarchive.txt");
   addEntry(@"MAME · libretro", @"Arcade", @"MIT", @"mame-libretro.txt");
   addEntry(@"FFmpeg", @"PSP · PPSSPP", @"LGPL-2.1+", @"FFmpeg-LGPL-2.1.txt");
   addEntry(@"MAME · GPLv2+", @"Arcade", @"GPL-2.0-or-later", @"mame/GPL-2.0");
   addEntry(@"MAME · 3rd party", @"Arcade", @"24", @"mame-components.txt");

   NSString *coresPath = [resRoot stringByAppendingPathComponent:@"multisystem/cores.json"];
   NSData *coresData   = coresPath ? [NSData dataWithContentsOfFile:coresPath] : nil;
   NSDictionary *json  = coresData ? [NSJSONSerialization JSONObjectWithData:coresData options:0 error:nil] : nil;
   NSArray *cores      = [json isKindOfClass:NSDictionary.class] && [json[@"cores"] isKindOfClass:NSArray.class]
      ? json[@"cores"] : @[];
   NSString *fwRoot    = [NSBundle mainBundle].privateFrameworksPath;

   for (NSDictionary *core in cores)
   {
      NSString *cid     = [core[@"id"] isKindOfClass:NSString.class] ? core[@"id"] : nil;
      NSString *library = [core[@"library"] isKindOfClass:NSString.class] ? core[@"library"] : cid;
      NSString *lic     = [core[@"license"] isKindOfClass:NSString.class] ? core[@"license"] : @"";
      NSArray *systems  = [core[@"systems"] isKindOfClass:NSArray.class] ? core[@"systems"] : @[];
      if (!cid.length)
         continue;
      NSString *fwPath = [fwRoot stringByAppendingPathComponent:
         [NSString stringWithFormat:@"%@.libretro.framework/%@.libretro", cid, cid]];
      if (![fm fileExistsAtPath:fwPath])
         continue;
      NSString *file = [cid isEqualToString:@"mgba"] ? @"mGBA-MPL-2.0.txt" : [cid stringByAppendingString:@".txt"];
      NSString *sub  = systems.count ? [systems componentsJoinedByString:@" · "] : @"libretro core";
      addEntry(library, sub, lic, file);
   }

   self.items = list;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)table { return 2; }
- (NSInteger)tableView:(UITableView *)table numberOfRowsInSection:(NSInteger)section
{
   return section == 0 ? 1 : (NSInteger)self.items.count;
}
- (CGFloat)tableView:(UITableView *)table heightForHeaderInSection:(NSInteger)section { return section == 0 ? 30.0 : 44.0; }
- (CGFloat)tableView:(UITableView *)table heightForFooterInSection:(NSInteger)section { return 0.01; }
- (UIView *)tableView:(UITableView *)table viewForFooterInSection:(NSInteger)section
{
   return RARCH_AUTORELEASE_R([[UIView alloc] initWithFrame:CGRectZero]);
}
- (UIView *)tableView:(UITableView *)table viewForHeaderInSection:(NSInteger)section
{
   NSString *title = section == 0
      ? CDLoc(@"licenses.sec.privacy", @"Privacy")
      : CDLoc(@"licenses.sec.components", @"Open Source Components");
   CGFloat h = section == 0 ? 30.0 : 44.0;
   UIView *wrap = [[UIView alloc] initWithFrame:CGRectMake(0, 0, table.bounds.size.width, h)];
   wrap.backgroundColor = UIColor.clearColor;
   UILabel *lbl = ra_threeds_text(title, rd_font(12.5, UIFontWeightSemibold), rd_sub());
   lbl.translatesAutoresizingMaskIntoConstraints = NO;
   [wrap addSubview:lbl];
   [NSLayoutConstraint activateConstraints:@[
      [lbl.leadingAnchor constraintEqualToAnchor:wrap.leadingAnchor constant:22],
      [lbl.bottomAnchor constraintEqualToAnchor:wrap.bottomAnchor constant:-6]
   ]];
   return wrap;
}

- (UITableViewCell *)tableView:(UITableView *)table cellForRowAtIndexPath:(NSIndexPath *)path
{
   RADeckAppSettingCell *cell = [table dequeueReusableCellWithIdentifier:@"rlpRow" forIndexPath:path];
   BOOL dark = self.traitCollection.userInterfaceStyle == UIUserInterfaceStyleDark;
   UIColor *icTint = [rd_ink() colorWithAlphaComponent:dark ? 0.78 : 0.74];
   NSInteger rowsInSec = [self tableView:table numberOfRowsInSection:path.section];
   BOOL isLast = (path.row == rowsInSec - 1);

   cell.borderless = YES;
   cell.iconBox.backgroundColor = UIColor.clearColor;
   cell.iconBox.layer.borderWidth = 0;
   cell.themePill.hidden = YES;
   cell.themePill.onSelect = nil;
   cell.toggle.hidden = YES;
   cell.valPill.backgroundColor = UIColor.clearColor;
   cell.valPill.layer.borderWidth = 0;
   cell.valLbl.font = [UIFont monospacedDigitSystemFontOfSize:12 weight:UIFontWeightRegular];
   cell.valLbl.textColor = rd_sub();
   cell.pillLead.constant = 0; cell.pillTrail.constant = 0;
   cell.pillTop.constant = 0; cell.pillBot.constant = 0;

   if (path.section == 0)
   {
      cell.iconGlyph.image = [[UIImage systemImageNamed:@"hand.raised.fill"
         withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:17 weight:UIImageSymbolWeightMedium]]
         imageWithTintColor:icTint renderingMode:UIImageRenderingModeAlwaysOriginal];
      cell.titleLbl.text = CDLoc(@"pro.legal.privacy", @"Privacy Policy");
      cell.titleLbl.textColor = rd_ink();
      cell.subLbl.hidden = NO;
      cell.subLbl.text = @"ftgjuha.github.io/cartdeck/privacy/";
      cell.subLbl.numberOfLines = 1;
      cell.valPill.hidden = YES;
      cell.chevLbl.hidden = NO;
      cell.selectableRow = YES;
   }
   else
   {
      NSDictionary<NSString *, NSString *> *item = self.items[(NSUInteger)path.row];
      NSString *sym = path.row == 0 ? @"doc.richtext.fill" : @"doc.text.fill";
      cell.iconGlyph.image = [[UIImage systemImageNamed:sym
         withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:17 weight:UIImageSymbolWeightMedium]]
         imageWithTintColor:icTint renderingMode:UIImageRenderingModeAlwaysOriginal];
      cell.titleLbl.text = item[@"title"];
      cell.titleLbl.textColor = rd_ink();
      cell.subLbl.hidden = ![item[@"sub"] length];
      cell.subLbl.text = item[@"sub"];
      cell.subLbl.textColor = rd_sub();
      cell.subLbl.numberOfLines = 1;
      NSString *badge = item[@"badge"];
      cell.valPill.hidden = !badge.length;
      cell.valLbl.text = badge;
      cell.chevLbl.hidden = NO;
      cell.chevLbl.textColor = dark ? [UIColor colorWithWhite:1 alpha:0.40] : [ra_threeds_rgb(0x161822) colorWithAlphaComponent:0.38];
      cell.selectableRow = YES;
   }

   cell.hairline.hidden = isLast;
   cell.hairline.backgroundColor = dark ? [UIColor colorWithWhite:1 alpha:0.105] : [UIColor colorWithWhite:0 alpha:0.095];
   cell.backgroundColor = UIColor.clearColor;
   cell.contentView.backgroundColor = UIColor.clearColor;
   cell.selectionStyle = UITableViewCellSelectionStyleNone;
   return cell;
}

- (void)tableView:(UITableView *)table didSelectRowAtIndexPath:(NSIndexPath *)path
{
   [table deselectRowAtIndexPath:path animated:YES];
   if (path.section == 0)
   {
      [UIApplication.sharedApplication openURL:[NSURL URLWithString:RDMemberPrivacyURLString] options:@{} completionHandler:nil];
      return;
   }
   if (path.section != 1 || (NSUInteger)path.row >= self.items.count)
      return;
   NSDictionary<NSString *, NSString *> *item = self.items[(NSUInteger)path.row];
   RADeckLicenseDetail *detail = [[RADeckLicenseDetail alloc] init];
   detail.licenseTitle = item[@"title"];
   detail.filePath = item[@"path"];
   [self.navigationController pushViewController:detail animated:YES];
}
@end
