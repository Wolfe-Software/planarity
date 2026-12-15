// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get themes => 'テーマ';

  @override
  String get shopThemes => 'テーマショップ';

  @override
  String get themeDynamic => '自動';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get themeBlueprint => '青写真';

  @override
  String get plusUpgrade => 'planarity+ にアップグレード';

  @override
  String get plusStatus => 'ステータス';

  @override
  String get plusActive => '有効';

  @override
  String get plusTitle => 'planarity+';

  @override
  String get plusInactive => '無効';

  @override
  String get plusCancel => 'planarity+ を解約';

  @override
  String plusRenewsOn(String date) {
    return '更新日 $date';
  }

  @override
  String plusAccessEndsOn(String date) {
    return '利用終了日 $date';
  }

  @override
  String get plusBillingIssue => 'app store でお支払い情報を確認してください';

  @override
  String get plusBillingDetails => 'お支払いの詳細は app store で確認できます';

  @override
  String get plusManage => 'サブスクリプションを管理';

  @override
  String get plusAppStore => 'app store';

  @override
  String get plusIncluded => 'planarity+ に含まれる特典';

  @override
  String get plusAdFree => '広告なしでプレイ';

  @override
  String get plusBrowseThemes => '対象のテーマをすべて見る';

  @override
  String get plusAfterCancel => '解約した場合';

  @override
  String get plusAfterCancelDescription =>
      '通常は現在の契約期間が終わるまで特典を利用できます。期間終了後は planarity+ でのみ利用できたテーマは使えなくなります。個別に購入したテーマは引き続き使えます。';

  @override
  String get plusStoreUnavailable => 'ios アプリで planarity+ に登録できます';

  @override
  String get plusManagementUnavailable => 'サブスクリプションの設定を開けませんでした';

  @override
  String get purchaseRestore => '購入を復元';

  @override
  String get purchaseRestored => '購入を復元しました';

  @override
  String get purchaseNothingToRestore => 'このアカウントには復元できる購入がありません';

  @override
  String get purchaseRestoreFailed => '購入を復元できませんでした。もう一度お試しください。';

  @override
  String get purchaseUnavailable => '現在購入できません。';

  @override
  String get purchaseMonthly => '月額';

  @override
  String get purchaseAnnual => '年額';

  @override
  String get purchaseLifetime => '無期限 · 買い切り';

  @override
  String get purchaseWebRecurring =>
      '解約するまでサブスクリプションは自動更新されます。ウェブで購入したサブスクリプションは請求ポータルで管理できます。';

  @override
  String get purchaseWebTheme => 'テーマは一度購入すれば、ずっと使えます。';

  @override
  String get purchaseWebMemberTheme => 'planarity+ 会員価格で購入したテーマは、解約後も使えます。';

  @override
  String purchaseRegularPrice(String price) {
    return '通常価格：$price';
  }

  @override
  String get purchasePending => '購入を確認しています。しばらくしてからもう一度ご確認ください。';

  @override
  String get purchaseRetry => '再試行';

  @override
  String get membershipChecking => '利用権を確認しています…';

  @override
  String get membershipUnavailable => '利用権を確認できませんでした';

  @override
  String get plusWebBillingIssue => '請求ポータルでお支払い情報を確認してください';

  @override
  String get plusWebBillingDetails => 'サブスクリプションの詳細は請求ポータルで確認できます';

  @override
  String get plusWebPortal => 'ウェブ請求ポータル';

  @override
  String get plusWebPortalEmail =>
      'planarity+ のサブスクリプションを管理するには、登録時のメールに記載された請求ポータルのリンクを開いてください。';

  @override
  String get blueprintBuy => 'テーマを購入';

  @override
  String get blueprintOwned => '購入済み';

  @override
  String get blueprintIncluded => 'planarity+ に含まれます';

  @override
  String get blueprintPurchaseOnIos => 'iOS で購入できます';

  @override
  String get themeChristmasTree => 'クリスマスツリー';

  @override
  String get themeConstellation => '星座';

  @override
  String get themeKnot => '結び目';

  @override
  String remainingMovesSemantics(int count) {
    return '残り$count手';
  }

  @override
  String get selectedTheme => '選択中のテーマ';

  @override
  String currentTheme(String themeName) {
    return '現在のテーマ：$themeName';
  }

  @override
  String get account => 'アカウント';

  @override
  String get accountSettings => 'アカウント設定';

  @override
  String get accountDeleted => 'アカウントを削除しました';

  @override
  String get accountExistsSignInInstead => 'アカウントは存在します - ログインしてください';

  @override
  String addedFriend(String friendName) {
    return '$friendName を追加しました';
  }

  @override
  String addFriendQuestion(String inviterName) {
    return '$inviterName を友達リストに追加しますか？';
  }

  @override
  String get addFriend => '友達を追加';

  @override
  String get alreadySignedUp => '登録済みですか？';

  @override
  String get anonymousPlayer => '匿名プレイヤー';

  @override
  String get appleSignInUnavailablePlatform => 'appleサインインはこのプラットフォームでは利用できません';

  @override
  String get appleSignInUnavailableRightNow => 'appleサインインは現在利用できません';

  @override
  String get authConfigurationInvalid => 'このアプリでは認証設定が無効です';

  @override
  String get authConfigurationMissing => '認証設定がありません';

  @override
  String get back => '戻る';

  @override
  String get cancel => 'キャンセル';

  @override
  String get continueLabel => '続ける';

  @override
  String continueWithScore(int totalScore) {
    return '続ける - $totalScore';
  }

  @override
  String get continueWithApple => 'Appleで続行';

  @override
  String get continueWithGoogle => 'Googleで続行';

  @override
  String get copyInviteLink => '招待リンク';

  @override
  String get copyrightNateWolfe => '© nate wolfe';

  @override
  String get createAccountSubtitle => 'メールアドレスとパスワードでアカウントを作成します。';

  @override
  String get dailyGraphPuzzle => 'デイリーグラフパズル';

  @override
  String levelSubtitleUntangleMoves(int moveCount) {
    return '$moveCount手でグラフをほどこう';
  }

  @override
  String get levelSubtitleNoCrossings => 'すべての交差をなくそう';

  @override
  String get levelSubtitleKeepStreak => '連勝を続けよう';

  @override
  String get levelSubtitlePerfectSolve => '完璧な解法を狙おう';

  @override
  String get dailyScore => 'デイリースコア';

  @override
  String get decline => '';

  @override
  String get deleteAccount => 'アカウントを削除';

  @override
  String get details => '詳細';

  @override
  String get detailsTooLong => '詳細は1000文字以内で入力してください';

  @override
  String get displayName => '表示名';

  @override
  String get downloadOnAppStore => 'App Storeでダウンロード';

  @override
  String get androidTesterBannerTitle => 'planarityがandroidに登場予定';

  @override
  String get androidTesterBannerBody => '先行テストに参加してご協力ください';

  @override
  String get androidTesterBannerJoin => '参加する';

  @override
  String get email => 'メール';

  @override
  String get enterEmailAndPassword => 'あなたのメールアドレスとパスワードを入力してください';

  @override
  String get enterEmailFirst => '最初にメールアドレスを入力してください';

  @override
  String get enterValidEmail => '有効なメールアドレスを入力してください';

  @override
  String failedNodes(int nodeCount) {
    return 'グラフ $nodeCount 失敗';
  }

  @override
  String get friendInvite => '友達の招待';

  @override
  String get friends => '友達';

  @override
  String get global => 'グローバル';

  @override
  String get globalSnapshot => 'グローバルスナップショット';

  @override
  String get globalTopScore => 'グローバルトップスコア';

  @override
  String get googleSignInUnavailablePlatform =>
      'googleサインインはこのプラットフォームでは利用できません';

  @override
  String get googleSignInNotConfigured => 'このアプリにはgoogleサインインが設定されていません';

  @override
  String get googleSignInNotConfiguredIos => 'このiOSアプリにはgoogleサインインが設定されていません';

  @override
  String get home => 'ホーム';

  @override
  String get hideUserName => 'ユーザー名を非表示にする';

  @override
  String get ifEmailExistsResetLink => 'そのメールが存在する場合、リセットリンクを送信しました';

  @override
  String get invalidEmailOrPassword => '無効なメールアドレスまたはパスワードです';

  @override
  String get invalidNameTrySomethingElse => '名前が無効です-他のものをお試しください';

  @override
  String get invite => '招待';

  @override
  String get inviteLinkCopied => '招待リンクをコピーしました';

  @override
  String get leaderboard => 'ランキング';

  @override
  String get lifetimeScore => '生涯スコア';

  @override
  String lifetimeScoreValue(int score) {
    return '合計スコア $score';
  }

  @override
  String get locked => 'ロックされています';

  @override
  String get macosKeychainNotConfigured => 'macosキーチェーンアクセスが設定されていません';

  @override
  String get moreOptions => '更なるオプション';

  @override
  String get networkErrorCheckConnection => 'ネットワークエラー-接続を確認してください';

  @override
  String get newHere => 'はじめてですか？';

  @override
  String get noFriendsYet => 'まだ友達を追加していません';

  @override
  String get noFriendsLeaderboard => 'まだ友達を追加していません。プロフィールを開いて誰かを招待してください';

  @override
  String get noGlobalScoresYet => 'グローバルスコアはまだありません';

  @override
  String get originalByJohnTantalo => 'オリジナル： John Tantalo';

  @override
  String get password => 'パスワード';

  @override
  String get passwordMinLength => 'パスワードは6文字以上なければなりません';

  @override
  String get passwordTooWeak => 'パスワードが弱すぎます';

  @override
  String get planarity => 'planarity';

  @override
  String get privacyOptions => 'プライバシー設定';

  @override
  String get rankingUpdate => 'ランキング更新';

  @override
  String rankingGlobalResult(int globalRank, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateStringの世界ランキングは#$globalRank位でした';
  }

  @override
  String rankingFriendsAndGlobalResult(
    int friendRank,
    int globalRank,
    DateTime date,
  ) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateStringのフレンドランキングは#$friendRank位、世界ランキングは#$globalRank位でした';
  }

  @override
  String get planarGraphWikipedia => 'wikipedia:平面グラフ';

  @override
  String get pressAgainToDelete => 'もう一度押すと削除されます';

  @override
  String get profileTileOrder => 'plus account themes achievements friends';

  @override
  String get profile => 'プロフィール';

  @override
  String get profileSubtitle => 'プロフィールに表示される名前を更新する';

  @override
  String get reason => 'Reason';

  @override
  String get remove => '削除';

  @override
  String removeFriendQuestion(String displayName) {
    return '$displayName を友達リストから削除しますか？';
  }

  @override
  String get removeFriend => '友達を削除';

  @override
  String get reportPlayer => 'プレイヤーを通報';

  @override
  String get reportSubmitted => '新規レポートの提出';

  @override
  String get reportSubmittedUnableRemoveFriend => 'レポートが送信されました-友達を削除できません';

  @override
  String get resetPassword => 'パスワードのリセット';

  @override
  String get share => '共有';

  @override
  String get shareInvitePrompt => 'このQRコードまたはリンクをシェアして友達を招待しましょう';

  @override
  String get shareUnavailableBuild => '共有はこのビルドでは利用できません';

  @override
  String get signIn => 'ログイン';

  @override
  String get signInAgainBeforeDeleting => 'アカウントを削除する前に再度サインインしてください';

  @override
  String get signInMethodNotEnabled => 'このサインイン方法は有効ではありません';

  @override
  String get signInSubtitle => 'メールアドレスとパスワードでサインイン';

  @override
  String get signOut => 'ログアウト';

  @override
  String get guestRankTitle => 'ランキングを確認';

  @override
  String get guestRankDescription => '無料アカウントを作って世界中のプレイヤーと競いましょう';

  @override
  String get signUp => '登録';

  @override
  String get signUpToCompete => ' 友達と競い合うために';

  @override
  String solvedNodes(int nodeCount) {
    return 'グラフ $nodeCount 解決';
  }

  @override
  String get start => '開始';

  @override
  String get submit => '送信';

  @override
  String get thisPlayer => 'このプレイヤー';

  @override
  String get tooManyAttempts => '試行回数が多すぎます。しばらくしてからもう一度お試';

  @override
  String get unableAuthenticateRightNow => '現在認証できません';

  @override
  String get unableCreateAccountRightNow => '現在アカウントを作成できません';

  @override
  String get unableCreateProfileRightNow => '現在プロフィールを作成できません';

  @override
  String get unableDeleteAccountRightNow => '現在アカウントを削除できません';

  @override
  String get unableDeleteProfileRightNow => '現在プロフィールを削除できません';

  @override
  String get unableLoadFriendsLeaderboard => '現在フレンドリーリーダーボードを読み込めません';

  @override
  String get unableLoadGlobalLeaderboard => '現在グローバルリーダーボードを読み込めません';

  @override
  String get unableSendResetEmailRightNow => '現在リセットメールを送信できません';

  @override
  String get unableSubmitReportRightNow => '現在レポートを送信できません';

  @override
  String get unableUpdateHiddenNames => '非表示の名前を更新できません';

  @override
  String get unableCreateAccountNoUser => '現在アカウントを作成できません';

  @override
  String get unhideUserName => 'ユーザー名の非表示を解除';

  @override
  String get you => '問い合わせ';

  @override
  String get youAndYourFriends => 'あなたとあなたの友達Timeline Name';

  @override
  String get youAlreadyReportedPlayer => '通報済みのプレイヤーです';

  @override
  String get youCantAddYourself => '自分自身を追加することはできません';

  @override
  String get yourGlobalPosition => 'あなたのグローバルポジション';

  @override
  String get yourNewFriend => '新規のお友達';

  @override
  String get friendAlreadyInList => 'この友達は既にあなたのリストにあります';

  @override
  String get friendInviteNoLongerValid => 'その友達の招待は無効になりました';

  @override
  String get about => '説明';

  @override
  String get aboutPlanarityTitle => '平面性とは';

  @override
  String get aboutDefinitions => '定義';

  @override
  String get aboutGraphTerm => 'グラフ';

  @override
  String get aboutGraphDefinition => '頂点の集合と、それらの間の辺の集合';

  @override
  String get aboutVertexTerm => '頂点';

  @override
  String get aboutVertexDefinition => '点で表すことにした対象の一つ';

  @override
  String get aboutEdgeTerm => '辺';

  @override
  String get aboutEdgeDefinition => '異なる二つの頂点からなる順序のない組で、ここでは線分で表すことにしたもの';

  @override
  String get aboutPlanarityTerm => '平面性';

  @override
  String get aboutPlanarityDefinition =>
      '頂点を別々の点に置き、辺は共通の端点でのみ接し、ほかの頂点を通らないようにグラフを平面上に描けること';

  @override
  String get aboutSharedVertex => '共通の端点';

  @override
  String get aboutCrossing => '辺の交差';

  @override
  String get aboutPlanarTitle => 'サイクルは平面的';

  @override
  String get aboutPlanarDescription =>
      'サイクルは少なくとも3本の辺をたどり、ほかの頂点を繰り返さずに最初の頂点へ戻る道です。頂点を順番に多角形の周りに置き、辺を多角形の辺に沿って描きます。交差はありません。正方形は頂点が4つの場合です。';

  @override
  String get aboutSquare => '交差のない描き方';

  @override
  String get aboutPractice => '頂点をドラッグして同じグラフの交差をなくす';

  @override
  String get aboutNoCrossings => '交差なし';

  @override
  String get aboutCrossingsRemain => '交差あり';

  @override
  String get aboutSeparateVertices => '重なっている頂点や辺を離す';

  @override
  String aboutVertex(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return '頂点 $numberString';
  }

  @override
  String get aboutVertexHint => '矢印キーでこの頂点を動かす';

  @override
  String get aboutStartPolygon => '多角形の周りで隣り合う頂点を結ぶ';

  @override
  String get aboutKeepEdge => 'ほかの辺と交差しない辺を残す';

  @override
  String get aboutRejectEdge => 'ほかの辺と交差する辺は加えない';

  @override
  String get aboutGenerationTitle => 'ゲームが平面グラフを作るしくみ';

  @override
  String get aboutGenerationStart =>
      '正方形などの凸多角形の角に頂点を置きます。隣り合う頂点を多角形の辺に沿って結ぶと、交差のない図になります。';

  @override
  String get aboutGenerationRule =>
      '次に対角線を加えてみます。共通の端点を持たない二本の対角線が交差するのは、二本の端点が多角形に沿って交互に並ぶときだけで、そのときは必ず交差します。ゲームはこの規則を使い、すでにある辺と交差する対角線を除きます。';

  @override
  String get aboutPuzzleDescription =>
      '辺を加えるたびに交差のない図が保たれるので、できあがったグラフは平面的です。そのあとゲームは辺を変えずに頂点を散らします。元の配置はそのまま使えます。\n\n最初の三つのレベルは一点、一本の辺、三角形から始まります。どれも最初から交差なしで描けます。';

  @override
  String get aboutImpossibleTitle => '平面的でないグラフもある';

  @override
  String get aboutImpossibleDescription =>
      '6つの頂点を3つずつ2組に分けます。一方の組の各頂点を他方の組のすべての頂点と結びます。辺は9本です。このグラフは平面的ではありません。';

  @override
  String get aboutWhy => '証明';

  @override
  String get aboutImpossibleProof =>
      '交差なしで描けると仮定します。オイラーの公式によると、頂点が6つで辺が9本のこの連結グラフには外側を含めて5つの面があります。\n\n各辺はサイクルに属し、どのサイクルも2組の頂点を交互に通ります。したがって各面の境界には少なくとも4つの辺の側が必要で、5つの面には少なくとも20必要です。しかし辺は1本につき2側しかなく、9本では18です。これは矛盾です。';

  @override
  String get goal => '目標';

  @override
  String get goalDescription => 'できるだけ少ない動きで毎日できるだけ多くのグラフを解く';

  @override
  String get aboutPuzzleTitle => 'どの平面グラフにも解がある理由';

  @override
  String get aboutSolutionDescription =>
      '平面グラフを描くときは曲線も使えますが、このゲームでは辺は直線です。ファーリの定理によると、有限な単純平面グラフはすべて、辺を直線で交差なしに描けます。\n\nその図を盤面に収まる大きさにして、各頂点を対応する場所に移します。同じ辺の交差がなくなり、パズルが解けます。';

  @override
  String get planarGraphDescription =>
      '平面性のすべてのグラフは、平面グラフであるため解決可能です。平面グラフは、共有頂点で会う場合を除き、エッジが交差しないように平面上に描画できるグラフです。';

  @override
  String get reportReasonInappropriateDisplayName => '不適切な表示名';

  @override
  String get reportReasonAbuse => '虐待または嫌がらせ';

  @override
  String get reportReasonImpersonation => 'なりすまし';

  @override
  String get reportReasonSpam => 'スパムまたは詐欺';

  @override
  String get reportReasonOther => 'その他';

  @override
  String nodesCount(int count) {
    return '$count個のノード';
  }

  @override
  String movesCount(int count) {
    return '$count手';
  }

  @override
  String scoreValue(int score) {
    return 'スコア $score';
  }

  @override
  String graphUnsolvedSemantics(int level) {
    return 'グラフ $level、未クリア、プレイ';
  }

  @override
  String graphSolvedSemantics(int level, int moves, int score) {
    return 'グラフ $level、$moves 手でクリア、スコア $score、リプレイ';
  }

  @override
  String graphBlockedSemantics(int level) {
    return 'グラフ $level、ロック中';
  }

  @override
  String graphReplayInProgressSemantics(int level) {
    return 'グラフ $level、リプレイ中、続ける';
  }

  @override
  String get replay => 'リプレイ';

  @override
  String replayGraphQuestion(int level) {
    return 'グラフ$levelをもう一度プレイ';
  }

  @override
  String get replayWarning => '解くまで - スコアは0にリセットされ、以降のグラフはロックされます';

  @override
  String get resetAndReplay => 'リセットしてリプレイ';

  @override
  String get unableSaveProgress => '現在、進行状況を保存できません';

  @override
  String get saveYourProgress => '進行状況を保存';

  @override
  String get saveProgressDescription => '無料登録すると、今日のグラフと実績をすべてのデバイスで引き継げます。';

  @override
  String get achievements => '実績';

  @override
  String get achievementFirstStepTitle => 'はじめの一歩';

  @override
  String get achievementFirstStepDescription => '最初のグラフを解く';

  @override
  String get achievementPracticeTitle => '練習';

  @override
  String get achievementPracticeDescription => 'グラフを8個解く';

  @override
  String get achievementPersistenceTitle => '粘り強さ';

  @override
  String get achievementPersistenceDescription => 'グラフを16個解く';

  @override
  String get achievementDedicationTitle => 'ひたむきさ';

  @override
  String get achievementDedicationDescription => 'グラフを32個解く';

  @override
  String get achievementPlanarityTitle => 'プラナリティ';

  @override
  String get achievementPlanarityDescription => 'グラフを64個解く';

  @override
  String get achievementEfficientTitle => '効率的';

  @override
  String get achievementEfficientDescription => '2手以上残してグラフを解く';

  @override
  String get achievementPreciseTitle => '正確無比';

  @override
  String get achievementPreciseDescription => '4手以上残してグラフを解く';

  @override
  String get achievementOptimalTitle => '最適解';

  @override
  String get achievementOptimalDescription => '残り手数を最大限残してグラフを解く';

  @override
  String get achievementCloseCallTitle => '間一髪';

  @override
  String get achievementCloseCallDescription => '残り0手でグラフを解く';

  @override
  String get achievementSecondAttemptTitle => '再挑戦';

  @override
  String get achievementSecondAttemptDescription => 'クリア済みのグラフをリプレイする';

  @override
  String get achievementImprovementTitle => '自己ベスト更新';

  @override
  String get achievementImprovementDescription => 'リプレイで以前のスコアを上回る';

  @override
  String get achievementRedemptionTitle => '雪辱';

  @override
  String get achievementRedemptionDescription =>
      '以前のスコアが0だったグラフをリプレイし、1点以上獲得する';

  @override
  String get achievementPerfectedTitle => '完全攻略';

  @override
  String get achievementPerfectedDescription => 'クリア済みのグラフをリプレイし、最高スコアまで更新する';

  @override
  String get unableLoadProfile => '現在、プロフィールを読み込めません';

  @override
  String get unableShareRightNow => '現在、共有できません';

  @override
  String get restart => 'やり直す';

  @override
  String get tutorialNodeInstruction => 'これは頂点です好きな場所にドラッグしてください';

  @override
  String get tutorialEdgesInstruction => '頂点は辺でつながっています辺は頂点につながったままです';

  @override
  String get tutorialSolvedInstruction =>
      'どの辺も交差していなければグラフはクリアですこれはすでにクリアしています';
}
