// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get themes => '主题';

  @override
  String get shopThemes => '主题商店';

  @override
  String get themeDynamic => '自动';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get themeBlueprint => '蓝图';

  @override
  String get plusUpgrade => '升级到 planarity+';

  @override
  String get plusStatus => '状态';

  @override
  String get plusActive => '已启用';

  @override
  String get plusTitle => 'planarity+';

  @override
  String get plusInactive => '未启用';

  @override
  String get plusCancel => '取消 planarity+ 订阅';

  @override
  String plusRenewsOn(String date) {
    return '将于 $date 续订';
  }

  @override
  String plusAccessEndsOn(String date) {
    return '使用权限将于 $date 结束';
  }

  @override
  String get plusBillingIssue => '请在 app store 中检查付款信息';

  @override
  String get plusBillingDetails => '在 app store 中查看账单详情';

  @override
  String get plusManage => '管理订阅';

  @override
  String get plusAppStore => 'app store';

  @override
  String get plusIncluded => 'planarity+ 包含的权益';

  @override
  String get plusAdFree => '无广告畅玩';

  @override
  String get plusBrowseThemes => '浏览所有包含的主题';

  @override
  String get plusAfterCancel => '取消订阅后';

  @override
  String get plusAfterCancelDescription =>
      '权益通常保留到当前订阅周期结束。之后，仅通过 planarity+ 解锁的主题将无法使用。单独购买的主题仍归你所有。';

  @override
  String get plusStoreUnavailable => '请在 ios 应用中订阅 planarity+';

  @override
  String get plusManagementUnavailable => '无法打开订阅设置';

  @override
  String get purchaseRestore => '恢复购买';

  @override
  String get purchaseRestored => '购买已恢复';

  @override
  String get purchaseNothingToRestore => '此账户没有可恢复的购买';

  @override
  String get purchaseRestoreFailed => '无法恢复购买，请重试。';

  @override
  String get purchaseUnavailable => '暂时无法购买。';

  @override
  String get purchaseMonthly => '月付';

  @override
  String get purchaseAnnual => '年付';

  @override
  String get purchaseLifetime => '终身 · 一次性购买';

  @override
  String get purchaseWebRecurring => '订阅会自动续订，直到你取消。你可以在账单门户管理网页订阅。';

  @override
  String get purchaseWebTheme => '主题只需购买一次，即可永久使用。';

  @override
  String get purchaseWebMemberTheme => '以 planarity+ 会员价购买的主题，在订阅结束后仍可使用。';

  @override
  String purchaseRegularPrice(String price) {
    return '原价：$price';
  }

  @override
  String get purchasePending => '正在确认你的购买。请稍后再查看。';

  @override
  String get purchaseRetry => '重试';

  @override
  String get membershipChecking => '正在验证访问权限…';

  @override
  String get membershipUnavailable => '无法验证访问权限';

  @override
  String get plusWebBillingIssue => '请在账单门户检查付款信息';

  @override
  String get plusWebBillingDetails => '请在账单门户查看订阅详情';

  @override
  String get plusWebPortal => '网页账单门户';

  @override
  String get plusWebPortalEmail => '打开订阅邮件中的账单门户链接，管理你的 planarity+ 订阅。';

  @override
  String get blueprintBuy => '购买主题';

  @override
  String get blueprintOwned => '已购买';

  @override
  String get blueprintIncluded => '包含在 planarity+ 中';

  @override
  String get blueprintPurchaseOnIos => '可在 iOS 上购买';

  @override
  String get themeChristmasTree => '圣诞树';

  @override
  String get themeConstellation => '星座';

  @override
  String get themeKnot => '绳结';

  @override
  String remainingMovesSemantics(int count) {
    return '还剩$count步';
  }

  @override
  String get selectedTheme => '已选主题';

  @override
  String currentTheme(String themeName) {
    return '当前主题：$themeName';
  }

  @override
  String get account => '账户';

  @override
  String get accountSettings => '账户设置';

  @override
  String get accountDeleted => '账户已删除';

  @override
  String get accountExistsSignInInstead => '账户已存在 - 请登录';

  @override
  String addedFriend(String friendName) {
    return '已添加 $friendName';
  }

  @override
  String addFriendQuestion(String inviterName) {
    return '将 $inviterName 添加到好友列表？';
  }

  @override
  String get addFriend => '添加好友';

  @override
  String get alreadySignedUp => '已经注册了？';

  @override
  String get anonymousPlayer => '匿名玩家';

  @override
  String get appleSignInUnavailablePlatform => '此平台不支持 Apple 登录';

  @override
  String get appleSignInUnavailableRightNow => 'Apple 登录暂时不可用';

  @override
  String get authConfigurationInvalid => '此应用的身份验证配置无效';

  @override
  String get authConfigurationMissing => '缺少身份验证配置';

  @override
  String get back => '返回';

  @override
  String get cancel => '取消';

  @override
  String get continueLabel => '继续';

  @override
  String continueWithScore(int totalScore) {
    return '继续 - $totalScore';
  }

  @override
  String get continueWithApple => '使用 Apple 继续';

  @override
  String get continueWithGoogle => '使用 Google 继续';

  @override
  String get copyInviteLink => '复制邀请链接';

  @override
  String get copyrightNateWolfe => '© nate wolfe';

  @override
  String get createAccountSubtitle => '使用邮箱和密码创建账户';

  @override
  String get dailyGraphPuzzle => '每日图形谜题';

  @override
  String levelSubtitleUntangleMoves(int moveCount) {
    return '在 $moveCount 步内解开图形';
  }

  @override
  String get levelSubtitleNoCrossings => '消除所有交叉';

  @override
  String get levelSubtitleKeepStreak => '延续连胜';

  @override
  String get levelSubtitlePerfectSolve => '追求完美解法';

  @override
  String get dailyScore => '每日得分';

  @override
  String get decline => '拒绝';

  @override
  String get deleteAccount => '删除账户';

  @override
  String get details => '详情';

  @override
  String get detailsTooLong => '详情必须不超过 1000 个字符';

  @override
  String get displayName => '显示名称';

  @override
  String get downloadOnAppStore => '在 App Store 下载';

  @override
  String get androidTesterBannerTitle => 'planarity 即将登陆安卓';

  @override
  String get androidTesterBannerBody => '欢迎加入早期测试，帮助我们改进应用';

  @override
  String get androidTesterBannerJoin => '加入';

  @override
  String get email => '邮箱';

  @override
  String get enterEmailAndPassword => '请输入邮箱和密码';

  @override
  String get enterEmailFirst => '请先输入邮箱';

  @override
  String get enterValidEmail => '请输入有效邮箱';

  @override
  String failedNodes(int nodeCount) {
    return '图 $nodeCount 失败';
  }

  @override
  String get friendInvite => '好友邀请';

  @override
  String get friends => '好友';

  @override
  String get global => '全球';

  @override
  String get globalSnapshot => '全球概览';

  @override
  String get globalTopScore => '全球最高分';

  @override
  String get googleSignInUnavailablePlatform => '此平台不支持 Google 登录';

  @override
  String get googleSignInNotConfigured => '此应用未配置 Google 登录';

  @override
  String get googleSignInNotConfiguredIos => '此 iOS 应用未配置 Google 登录';

  @override
  String get home => '主页';

  @override
  String get hideUserName => '隐藏用户名';

  @override
  String get ifEmailExistsResetLink => '如果该邮箱存在，我们已发送重置链接';

  @override
  String get invalidEmailOrPassword => '邮箱或密码无效';

  @override
  String get invalidNameTrySomethingElse => '名称无效 - 请换一个';

  @override
  String get invite => '邀请';

  @override
  String get inviteLinkCopied => '邀请链接已复制';

  @override
  String get leaderboard => '排行榜';

  @override
  String get lifetimeScore => '总得分';

  @override
  String lifetimeScoreValue(int score) {
    return '总得分 $score';
  }

  @override
  String get locked => '已锁定';

  @override
  String get macosKeychainNotConfigured => 'macOS 钥匙串访问未配置';

  @override
  String get moreOptions => '更多选项';

  @override
  String get networkErrorCheckConnection => '网络错误 - 请检查连接';

  @override
  String get newHere => '新用户？';

  @override
  String get noFriendsYet => '你还没有添加任何好友';

  @override
  String get noFriendsLeaderboard => '你还没有添加任何好友 - 打开个人资料邀请别人';

  @override
  String get noGlobalScoresYet => '还没有全球得分';

  @override
  String get originalByJohnTantalo => 'john tantalo 原作';

  @override
  String get password => '密码';

  @override
  String get passwordMinLength => '密码至少需要 6 个字符';

  @override
  String get passwordTooWeak => '密码太弱';

  @override
  String get planarity => 'planarity';

  @override
  String get privacyOptions => '隐私选项';

  @override
  String get rankingUpdate => '排名更新';

  @override
  String rankingGlobalResult(int globalRank, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '你在 $dateString 的全球排名为第 #$globalRank 名';
  }

  @override
  String rankingFriendsAndGlobalResult(
    int friendRank,
    int globalRank,
    DateTime date,
  ) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '你在 $dateString 的好友排名为第 #$friendRank 名，全球排名为第 #$globalRank 名';
  }

  @override
  String get planarGraphWikipedia => '维基百科：平面图';

  @override
  String get pressAgainToDelete => '再次按下以删除';

  @override
  String get profileTileOrder => 'achievements friends account themes plus';

  @override
  String get profile => '个人资料';

  @override
  String get profileSubtitle => '更新你的名字在个人资料中的显示方式';

  @override
  String get reason => '原因';

  @override
  String get remove => '移除';

  @override
  String removeFriendQuestion(String displayName) {
    return '从好友列表中移除 $displayName？';
  }

  @override
  String get removeFriend => '移除好友';

  @override
  String get reportPlayer => '举报玩家';

  @override
  String get reportSubmitted => '举报已提交';

  @override
  String get reportSubmittedUnableRemoveFriend => '举报已提交 - 无法移除好友';

  @override
  String get resetPassword => '重置密码';

  @override
  String get share => '分享';

  @override
  String get shareInvitePrompt => '分享此二维码或链接来邀请好友';

  @override
  String get shareUnavailableBuild => '此版本无法分享';

  @override
  String get signIn => '登录';

  @override
  String get signInAgainBeforeDeleting => '删除账户前请重新登录';

  @override
  String get signInMethodNotEnabled => '此登录方式未启用';

  @override
  String get signInSubtitle => '使用邮箱和密码登录';

  @override
  String get signOut => '退出登录';

  @override
  String get guestRankTitle => '看看你的排名';

  @override
  String get guestRankDescription => '创建免费账户，与世界各地的玩家一较高下';

  @override
  String get signUp => '注册';

  @override
  String get signUpToCompete => ' 来和好友竞争';

  @override
  String solvedNodes(int nodeCount) {
    return '图 $nodeCount 已解决';
  }

  @override
  String get start => '开始';

  @override
  String get submit => '提交';

  @override
  String get thisPlayer => '这位玩家';

  @override
  String get tooManyAttempts => '尝试次数过多 - 请稍后再试';

  @override
  String get unableAuthenticateRightNow => '现在无法验证身份';

  @override
  String get unableCreateAccountRightNow => '现在无法创建账户';

  @override
  String get unableCreateProfileRightNow => '现在无法创建你的个人资料';

  @override
  String get unableDeleteAccountRightNow => '现在无法删除你的账户';

  @override
  String get unableDeleteProfileRightNow => '现在无法删除你的个人资料';

  @override
  String get unableLoadFriendsLeaderboard => '现在无法加载好友排行榜';

  @override
  String get unableLoadGlobalLeaderboard => '现在无法加载全球排行榜';

  @override
  String get unableSendResetEmailRightNow => '现在无法发送重置邮件';

  @override
  String get unableSubmitReportRightNow => '现在无法提交举报';

  @override
  String get unableUpdateHiddenNames => '无法更新隐藏名称';

  @override
  String get unableCreateAccountNoUser => '现在无法创建账户';

  @override
  String get unhideUserName => '显示用户名';

  @override
  String get you => '你';

  @override
  String get youAndYourFriends => '你和你的好友';

  @override
  String get youAlreadyReportedPlayer => '你已经举报过这位玩家';

  @override
  String get youCantAddYourself => '你不能添加自己';

  @override
  String get yourGlobalPosition => '你的全球排名';

  @override
  String get yourNewFriend => '你的新好友';

  @override
  String get friendAlreadyInList => '这位好友已在你的列表中';

  @override
  String get friendInviteNoLongerValid => '该好友邀请已失效';

  @override
  String get about => '关于';

  @override
  String get aboutPlanarityTitle => '什么是平面性';

  @override
  String get aboutDefinitions => '定义';

  @override
  String get aboutGraphTerm => '图';

  @override
  String get aboutGraphDefinition => '一个顶点集合和一个连接这些顶点的边集合';

  @override
  String get aboutVertexTerm => '顶点';

  @override
  String get aboutVertexDefinition => '选来用点表示的一个对象';

  @override
  String get aboutEdgeTerm => '边';

  @override
  String get aboutEdgeDefinition => '由两个不同顶点组成的无序对，我们选择用一条线段来表示它';

  @override
  String get aboutPlanarityTerm => '平面性';

  @override
  String get aboutPlanarityDefinition =>
      '能把图画在平面上，每个顶点的位置都不同，各条边只在共同端点处相遇，也不经过其他顶点';

  @override
  String get aboutSharedVertex => '共同端点';

  @override
  String get aboutCrossing => '边相交';

  @override
  String get aboutPlanarTitle => '环是平面图';

  @override
  String get aboutPlanarDescription =>
      '从一个顶点出发，经过至少三条边，回到起点且不重复经过其他顶点，就形成一个环。把顶点按顺序放在多边形上，沿多边形的边画线，就不会相交。正方形展示了四个顶点的情形。';

  @override
  String get aboutSquare => '一种没有交叉的画法';

  @override
  String get aboutPractice => '拖动顶点来解开同一个图';

  @override
  String get aboutNoCrossings => '没有交叉';

  @override
  String get aboutCrossingsRemain => '还有交叉';

  @override
  String get aboutSeparateVertices => '分开重叠的顶点和边';

  @override
  String aboutVertex(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return '顶点 $numberString';
  }

  @override
  String get aboutVertexHint => '使用方向键移动这个顶点';

  @override
  String get aboutStartPolygon => '连接多边形上相邻的顶点';

  @override
  String get aboutKeepEdge => '保留不与其他边交叉的边';

  @override
  String get aboutRejectEdge => '舍去与其他边交叉的边';

  @override
  String get aboutGenerationTitle => '游戏如何生成平面图';

  @override
  String get aboutGenerationStart =>
      '把顶点放在凸多边形的各个角上，比如正方形。沿多边形的边连接相邻顶点，就得到一个没有交叉的画法。';

  @override
  String get aboutGenerationRule =>
      '接着尝试添加对角线。没有共同端点的两条对角线相交，当且仅当它们的端点沿多边形边界交替出现。游戏用这条规则跳过会与已保留的边相交的对角线。';

  @override
  String get aboutPuzzleDescription =>
      '每次添加边之后，画法仍然没有交叉，所以最终得到的是平面图。接下来游戏打散顶点，但不改变边的连接关系。原来的摆法仍然有效。\n\n前三关分别从一个点、一条边和一个三角形开始。它们本来就没有交叉。';

  @override
  String get aboutImpossibleTitle => '有些图不是平面图';

  @override
  String get aboutImpossibleDescription =>
      '把六个顶点分成两组，每组三个。将一组的每个顶点与另一组的每个顶点相连。这样得到九条边。这个图不是平面图。';

  @override
  String get aboutWhy => '证明';

  @override
  String get aboutImpossibleProof =>
      '假设这个图能画成没有交叉的样子。按欧拉公式，这个有六个顶点和九条边的连通图会有五个面，包括外部的面。\n\n每条边都属于一个环，而每个环都在两组之间交替经过顶点。因此每个面的边界至少需要四个边侧，五个面至少需要二十个。但每条边只有两个侧，九条边总共只有十八个。这就产生了矛盾。';

  @override
  String get goal => '目标';

  @override
  String get goalDescription => '每天用尽可能少的步数解决尽可能多的图形';

  @override
  String get aboutPuzzleTitle => '为什么每个平面图都有解';

  @override
  String get aboutSolutionDescription =>
      '平面图的边可以画成曲线，但游戏用直线段。法里定理说明，每个有限简单平面图也可以用直线段画出，且没有交叉。\n\n把这张图缩放到棋盘内，再把每个顶点移到图中对应的位置。边的连接关系不变，而交叉消失了，谜题就解开了。';

  @override
  String get planarGraphDescription =>
      'planarity 中的每个图都有解，因为它是平面图。平面图是可以画在平面上且边不会相交的图，除非它们在共同顶点处相遇。';

  @override
  String get reportReasonInappropriateDisplayName => '显示名称不当';

  @override
  String get reportReasonAbuse => '辱骂或骚扰';

  @override
  String get reportReasonImpersonation => '冒充他人';

  @override
  String get reportReasonSpam => '垃圾信息或诈骗';

  @override
  String get reportReasonOther => '其他';

  @override
  String nodesCount(int count) {
    return '$count 个节点';
  }

  @override
  String movesCount(int count) {
    return '$count 步';
  }

  @override
  String scoreValue(int score) {
    return '得分 $score';
  }

  @override
  String graphUnsolvedSemantics(int level) {
    return '图形 $level，未解开，开始';
  }

  @override
  String graphSolvedSemantics(int level, int moves, int score) {
    return '图形 $level，已用 $moves 步解开，得分 $score，重新挑战';
  }

  @override
  String graphBlockedSemantics(int level) {
    return '图形 $level，已锁定';
  }

  @override
  String graphReplayInProgressSemantics(int level) {
    return '图形 $level，正在重新挑战，继续';
  }

  @override
  String get replay => '重新挑战';

  @override
  String replayGraphQuestion(int level) {
    return '重新挑战图形 $level';
  }

  @override
  String get replayWarning => '直到解开 - 分数将重置为 0，更高关卡的图形将被锁定';

  @override
  String get resetAndReplay => '重置并重新挑战';

  @override
  String get unableSaveProgress => '目前无法保存进度';

  @override
  String get saveYourProgress => '保存你的进度';

  @override
  String get saveProgressDescription => '免费注册，即可在所有设备上保留今日图形和成就。';

  @override
  String get achievements => '成就';

  @override
  String get achievementFirstStepTitle => '第一步';

  @override
  String get achievementFirstStepDescription => '解开你的第一个图形';

  @override
  String get achievementPracticeTitle => '练习';

  @override
  String get achievementPracticeDescription => '解开 8 个图形';

  @override
  String get achievementPersistenceTitle => '坚持不懈';

  @override
  String get achievementPersistenceDescription => '解开 16 个图形';

  @override
  String get achievementDedicationTitle => '全心投入';

  @override
  String get achievementDedicationDescription => '解开 32 个图形';

  @override
  String get achievementPlanarityTitle => '平面性';

  @override
  String get achievementPlanarityDescription => '解开 64 个图形';

  @override
  String get achievementEfficientTitle => '高效';

  @override
  String get achievementEfficientDescription => '至少剩余 2 步时解开一个图形';

  @override
  String get achievementPreciseTitle => '精准';

  @override
  String get achievementPreciseDescription => '至少剩余 4 步时解开一个图形';

  @override
  String get achievementOptimalTitle => '最优';

  @override
  String get achievementOptimalDescription => '以尽可能多的剩余步数解开一个图形';

  @override
  String get achievementCloseCallTitle => '险胜';

  @override
  String get achievementCloseCallDescription => '剩余 0 步时解开一个图形';

  @override
  String get achievementSecondAttemptTitle => '再次尝试';

  @override
  String get achievementSecondAttemptDescription => '重新挑战一个已解开的图形';

  @override
  String get achievementImprovementTitle => '更进一步';

  @override
  String get achievementImprovementDescription => '重新挑战时超过之前的分数';

  @override
  String get achievementRedemptionTitle => '扳回一局';

  @override
  String get achievementRedemptionDescription => '重新挑战一个之前得分为 0 的图形，并取得非零分数';

  @override
  String get achievementPerfectedTitle => '臻于完美';

  @override
  String get achievementPerfectedDescription => '重新挑战一个已解开的图形，将其提升至最高可能分数';

  @override
  String get unableLoadProfile => '目前无法加载你的个人资料';

  @override
  String get unableShareRightNow => '目前无法分享';

  @override
  String get restart => '重新开始';

  @override
  String get tutorialNodeInstruction => '这是一个顶点可将它拖到任意位置';

  @override
  String get tutorialEdgesInstruction => '顶点由边连接移动时边会保持连接';

  @override
  String get tutorialSolvedInstruction => '所有边都不相交时图形即为解开状态这个图形已经解开';
}
