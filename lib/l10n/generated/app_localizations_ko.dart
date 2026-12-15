// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get themes => '테마';

  @override
  String get shopThemes => '테마 상점';

  @override
  String get themeDynamic => '자동';

  @override
  String get themeLight => '라이트';

  @override
  String get themeDark => '다크';

  @override
  String get themeBlueprint => '청사진';

  @override
  String get plusUpgrade => 'planarity+로 업그레이드';

  @override
  String get plusStatus => '상태';

  @override
  String get plusActive => '이용 중';

  @override
  String get plusTitle => 'planarity+';

  @override
  String get plusInactive => '이용 중 아님';

  @override
  String get plusCancel => 'planarity+ 구독 취소';

  @override
  String plusRenewsOn(String date) {
    return '$date 갱신';
  }

  @override
  String plusAccessEndsOn(String date) {
    return '$date 이용 종료';
  }

  @override
  String get plusBillingIssue => '앱 스토어에서 결제 정보를 확인하세요';

  @override
  String get plusBillingDetails => '결제 세부 정보는 앱 스토어에서 확인할 수 있습니다';

  @override
  String get plusManage => '구독 관리';

  @override
  String get plusAppStore => '앱 스토어';

  @override
  String get plusIncluded => 'planarity+에 포함된 혜택';

  @override
  String get plusAdFree => '광고 없이 플레이';

  @override
  String get plusBrowseThemes => '포함된 모든 테마 둘러보기';

  @override
  String get plusAfterCancel => '구독을 취소하면';

  @override
  String get plusAfterCancelDescription =>
      '혜택은 보통 현재 구독 기간이 끝날 때까지 계속됩니다. 기간이 끝나면 planarity+로만 잠금 해제한 테마는 사용할 수 없습니다. 별도로 구매한 테마는 계속 사용할 수 있습니다.';

  @override
  String get plusStoreUnavailable => 'ios 앱에서 planarity+를 구독하세요';

  @override
  String get plusManagementUnavailable => '구독 설정을 열 수 없습니다';

  @override
  String get purchaseRestore => '구매 복원';

  @override
  String get purchaseRestored => '구매가 복원되었습니다';

  @override
  String get purchaseNothingToRestore => '이 계정에서 복원할 구매 내역이 없습니다';

  @override
  String get purchaseRestoreFailed => '구매를 복원할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get purchaseUnavailable => '지금은 구매할 수 없습니다.';

  @override
  String get purchaseMonthly => '월간';

  @override
  String get purchaseAnnual => '연간';

  @override
  String get purchaseLifetime => '평생 · 일회성 구매';

  @override
  String get purchaseWebRecurring =>
      '구독은 취소할 때까지 자동으로 갱신됩니다. 웹 구독은 결제 포털에서 관리할 수 있습니다.';

  @override
  String get purchaseWebTheme => '테마를 한 번 구매하면 계속 사용할 수 있습니다.';

  @override
  String get purchaseWebMemberTheme =>
      'planarity+ 회원가로 구입한 테마는 구독을 끝낸 후에도 사용할 수 있습니다.';

  @override
  String purchaseRegularPrice(String price) {
    return '정상가: $price';
  }

  @override
  String get purchasePending => '구매를 확인하고 있습니다. 잠시 후 다시 확인해 주세요.';

  @override
  String get purchaseRetry => '다시 시도';

  @override
  String get membershipChecking => '이용 권한을 확인하는 중…';

  @override
  String get membershipUnavailable => '이용 권한을 확인할 수 없습니다';

  @override
  String get plusWebBillingIssue => '결제 포털에서 결제 정보를 확인하세요';

  @override
  String get plusWebBillingDetails => '자세한 구독 정보는 결제 포털에서 확인하세요';

  @override
  String get plusWebPortal => '웹 결제 포털';

  @override
  String get plusWebPortalEmail =>
      '구독 이메일에 있는 결제 포털 링크를 열어 planarity+ 구독을 관리하세요.';

  @override
  String get blueprintBuy => '테마 구매';

  @override
  String get blueprintOwned => '구매 완료';

  @override
  String get blueprintIncluded => 'planarity+에 포함';

  @override
  String get blueprintPurchaseOnIos => 'iOS에서 구매 가능';

  @override
  String get themeChristmasTree => '크리스마스 트리';

  @override
  String get themeConstellation => '별자리';

  @override
  String get themeKnot => '매듭';

  @override
  String remainingMovesSemantics(int count) {
    return '남은 이동 횟수: $count회';
  }

  @override
  String get selectedTheme => '선택된 테마';

  @override
  String currentTheme(String themeName) {
    return '현재 테마: $themeName';
  }

  @override
  String get account => '계정';

  @override
  String get accountSettings => '계정 설정';

  @override
  String get accountDeleted => '계정이 삭제되었습니다';

  @override
  String get accountExistsSignInInstead => '계정이 있습니다 - 로그인하세요';

  @override
  String addedFriend(String friendName) {
    return '$friendName 추가됨';
  }

  @override
  String addFriendQuestion(String inviterName) {
    return '$inviterName을 친구 목록에 추가할까요?';
  }

  @override
  String get addFriend => '친구 추가';

  @override
  String get alreadySignedUp => '이미 가입했나요?';

  @override
  String get anonymousPlayer => '익명 플레이어';

  @override
  String get appleSignInUnavailablePlatform => '이 플랫폼에서는 Apple 로그인을 사용할 수 없습니다';

  @override
  String get appleSignInUnavailableRightNow => '현재 Apple 로그인을 사용할 수 없습니다';

  @override
  String get authConfigurationInvalid => '이 앱에 대한 인증 구성이 유효하지 않습니다';

  @override
  String get authConfigurationMissing => '인증 구성이 누락되었습니다';

  @override
  String get back => '뒤로';

  @override
  String get cancel => '취소';

  @override
  String get continueLabel => '계속';

  @override
  String continueWithScore(int totalScore) {
    return '계속 - $totalScore';
  }

  @override
  String get continueWithApple => 'Apple로 계속하기';

  @override
  String get continueWithGoogle => 'Google로 계속하기';

  @override
  String get copyInviteLink => '초대 링크 복사';

  @override
  String get copyrightNateWolfe => '© nate wolfe';

  @override
  String get createAccountSubtitle => '이메일과 비밀번호로 계정을 만드세요.';

  @override
  String get dailyGraphPuzzle => '일일 그래프 퍼즐';

  @override
  String levelSubtitleUntangleMoves(int moveCount) {
    return '$moveCount번 안에 그래프를 풀어보세요';
  }

  @override
  String get levelSubtitleNoCrossings => '모든 교차를 없애세요';

  @override
  String get levelSubtitleKeepStreak => '연속 기록을 이어가세요';

  @override
  String get levelSubtitlePerfectSolve => '완벽한 풀이에 도전하세요';

  @override
  String get dailyScore => '일일 점수';

  @override
  String get decline => '거부';

  @override
  String get deleteAccount => '계정 삭제';

  @override
  String get details => '상세 정보';

  @override
  String get detailsTooLong => '세부 정보는 1000자 이하여야 합니다';

  @override
  String get displayName => '표시 이름';

  @override
  String get downloadOnAppStore => 'App Store에서 다운로드';

  @override
  String get androidTesterBannerTitle => 'planarity가 android에 출시될 예정이에요';

  @override
  String get androidTesterBannerBody => '출시 전에 앱을 테스트해 주세요';

  @override
  String get androidTesterBannerJoin => '참여하기';

  @override
  String get email => '이메일';

  @override
  String get enterEmailAndPassword => '이메일과 비밀번호를 입력하세요';

  @override
  String get enterEmailFirst => '먼저 이메일을 입력하세요';

  @override
  String get enterValidEmail => '올바른 이메일을 입력해 주세요.';

  @override
  String failedNodes(int nodeCount) {
    return '그래프 $nodeCount 실패';
  }

  @override
  String get friendInvite => '친구 초대';

  @override
  String get friends => '친구';

  @override
  String get global => '글로벌';

  @override
  String get globalSnapshot => '글로벌 스냅샷';

  @override
  String get globalTopScore => '글로벌 최고 점수';

  @override
  String get googleSignInUnavailablePlatform =>
      '이 플랫폼에서는 Google 로그인을 사용할 수 없습니다';

  @override
  String get googleSignInNotConfigured => '이 앱에 대해 Google 로그인이 구성되지 않았습니다';

  @override
  String get googleSignInNotConfiguredIos =>
      '이 iOS 앱에 대해 Google 로그인이 구성되지 않았습니다';

  @override
  String get home => '홈';

  @override
  String get hideUserName => '사용자 이름 숨기기';

  @override
  String get ifEmailExistsResetLink => '해당 이메일이 있는 경우, 재설정 링크를 보내드렸습니다.';

  @override
  String get invalidEmailOrPassword => '유효하지 않은 이메일 또는 비밀번호입니다';

  @override
  String get invalidNameTrySomethingElse => '유효하지 않은 이름 - 다른 이름으로 시도하십시오';

  @override
  String get invite => '초대';

  @override
  String get inviteLinkCopied => '초대 링크 복사 완료';

  @override
  String get leaderboard => '순위표';

  @override
  String get lifetimeScore => '평생 점수';

  @override
  String lifetimeScoreValue(int score) {
    return '총점 $score';
  }

  @override
  String get locked => '잠김';

  @override
  String get macosKeychainNotConfigured => 'macos 키체인 액세스가 구성되지 않았습니다';

  @override
  String get moreOptions => '추가 옵션';

  @override
  String get networkErrorCheckConnection => '네트워크 오류 - 연결 확인';

  @override
  String get newHere => '처음이신가요?';

  @override
  String get noFriendsYet => '아직 친구를 추가하지 않았습니다';

  @override
  String get noFriendsLeaderboard => '아직 친구를 추가하지 않았습니다. 프로필을 열어 친구를 초대하세요.';

  @override
  String get noGlobalScoresYet => '아직 글로벌 점수가 없습니다';

  @override
  String get originalByJohnTantalo => '원저자명: John Tantalo';

  @override
  String get password => '비밀번호';

  @override
  String get passwordMinLength => '비밀번호는 최소 6자 이상이어야 합니다';

  @override
  String get passwordTooWeak => '안전하지 않은 비밀번호입니다';

  @override
  String get planarity => 'planarity';

  @override
  String get privacyOptions => '개인정보 옵션';

  @override
  String get rankingUpdate => '순위 업데이트';

  @override
  String rankingGlobalResult(int globalRank, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString에 전 세계 #$globalRank위를 기록했습니다';
  }

  @override
  String rankingFriendsAndGlobalResult(
    int friendRank,
    int globalRank,
    DateTime date,
  ) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString에 친구 중 #$friendRank위, 전 세계 #$globalRank위를 기록했습니다';
  }

  @override
  String get planarGraphWikipedia => '위키백과: 평면 그래프';

  @override
  String get pressAgainToDelete => '삭제하려면 다시 누르세요.';

  @override
  String get profileTileOrder => 'account achievements friends themes plus';

  @override
  String get profile => '프로필';

  @override
  String get profileSubtitle => '프로필에 회원님의 이름이 어떻게 표시되는지 업데이트하세요.';

  @override
  String get reason => '이유';

  @override
  String get remove => '삭제';

  @override
  String removeFriendQuestion(String displayName) {
    return '친구 목록에서 $displayName을 삭제할까요?';
  }

  @override
  String get removeFriend => '친구 삭제';

  @override
  String get reportPlayer => '플레이어 신고';

  @override
  String get reportSubmitted => '보고서 제출 완료';

  @override
  String get reportSubmittedUnableRemoveFriend => '제출된 보고서 - 친구를 제거할 수 없음';

  @override
  String get resetPassword => '비밀번호 재설정';

  @override
  String get share => '공유';

  @override
  String get shareInvitePrompt => '이 QR 코드 또는 링크를 공유하여 친구를 초대하세요';

  @override
  String get shareUnavailableBuild => '이 빌드에서는 공유를 사용할 수 없습니다';

  @override
  String get signIn => '로그인';

  @override
  String get signInAgainBeforeDeleting => '계정을 삭제하기 전에 다시 로그인하세요.';

  @override
  String get signInMethodNotEnabled => '이 로그인 방법은 활성화되지 않았습니다';

  @override
  String get signInSubtitle => '이메일과 비밀번호로 로그인';

  @override
  String get signOut => '로그아웃';

  @override
  String get guestRankTitle => '내 순위 확인';

  @override
  String get guestRankDescription => '무료 계정을 만들고 전 세계 플레이어와 경쟁하세요';

  @override
  String get signUp => '가입';

  @override
  String get signUpToCompete => ' 친구들과 경쟁하기 위해';

  @override
  String solvedNodes(int nodeCount) {
    return '그래프 $nodeCount 해결';
  }

  @override
  String get start => '시작';

  @override
  String get submit => '제출';

  @override
  String get thisPlayer => '이 플레이어';

  @override
  String get tooManyAttempts => '활성화 시도가 너무 많았습니다. 나중에 다시 시도해 주세요';

  @override
  String get unableAuthenticateRightNow => '현재 인증할 수 없습니다';

  @override
  String get unableCreateAccountRightNow => '지금 계정을 생성할 수 없습니다';

  @override
  String get unableCreateProfileRightNow => '현재 프로필을 생성할 수 없습니다';

  @override
  String get unableDeleteAccountRightNow => '지금 계정을 삭제할 수 없습니다';

  @override
  String get unableDeleteProfileRightNow => '지금 프로필을 삭제할 수 없습니다';

  @override
  String get unableLoadFriendsLeaderboard => '지금 친구 순위표를 로드할 수 없습니다';

  @override
  String get unableLoadGlobalLeaderboard => '지금 글로벌 리더보드를 로드할 수 없습니다';

  @override
  String get unableSendResetEmailRightNow => '지금 재설정 이메일을 보낼 수 없습니다';

  @override
  String get unableSubmitReportRightNow => '현재 보고서를 제출할 수 없습니다';

  @override
  String get unableUpdateHiddenNames => '숨겨진 이름을 업데이트할 수 없습니다';

  @override
  String get unableCreateAccountNoUser => '지금 계정을 생성할 수 없습니다';

  @override
  String get unhideUserName => '사용자 이름 숨기기 취소';

  @override
  String get you => '응답자 본인 ';

  @override
  String get youAndYourFriends => '당신과 당신의 친구들';

  @override
  String get youAlreadyReportedPlayer => '이 플레이어를 이미 신고하셨습니다';

  @override
  String get youCantAddYourself => '본인을 추가할 수 없습니다';

  @override
  String get yourGlobalPosition => '글로벌 포지션';

  @override
  String get yourNewFriend => '새 친구';

  @override
  String get friendAlreadyInList => '이 친구는 이미 목록에 있습니다';

  @override
  String get friendInviteNoLongerValid => '친구 초대가 더 이상 유효하지 않습니다';

  @override
  String get about => '약';

  @override
  String get aboutPlanarityTitle => '평면성이란';

  @override
  String get aboutDefinitions => '정의';

  @override
  String get aboutGraphTerm => '그래프';

  @override
  String get aboutGraphDefinition => '정점의 집합과 그 정점들 사이의 간선 집합';

  @override
  String get aboutVertexTerm => '정점';

  @override
  String get aboutVertexDefinition => '점으로 나타내기로 한 대상 하나';

  @override
  String get aboutEdgeTerm => '간선';

  @override
  String get aboutEdgeDefinition =>
      '순서가 없는 서로 다른 두 정점의 쌍으로, 여기서는 선분으로 나타내기로 한 것';

  @override
  String get aboutPlanarityTerm => '평면성';

  @override
  String get aboutPlanarityDefinition =>
      '정점을 서로 다른 점에 놓고 간선은 공통 끝점에서만 만나며 다른 정점을 지나지 않도록 그래프를 평면에 그릴 수 있는 성질';

  @override
  String get aboutSharedVertex => '공통 끝점';

  @override
  String get aboutCrossing => '간선 교차';

  @override
  String get aboutPlanarTitle => '사이클은 평면 그래프';

  @override
  String get aboutPlanarDescription =>
      '사이클은 간선을 최소 세 개 따라가다가 다른 정점을 반복하지 않고 처음 정점으로 돌아오는 경로입니다. 정점을 다각형 둘레에 순서대로 놓고 변을 따라 간선을 그리면 교차하지 않습니다. 정사각형은 정점이 네 개인 경우입니다.';

  @override
  String get aboutSquare => '교차 없는 그림';

  @override
  String get aboutPractice => '정점을 끌어서 같은 그래프 풀기';

  @override
  String get aboutNoCrossings => '교차 없음';

  @override
  String get aboutCrossingsRemain => '교차가 남아 있음';

  @override
  String get aboutSeparateVertices => '겹치는 정점과 간선 떼기';

  @override
  String aboutVertex(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return '정점 $numberString';
  }

  @override
  String get aboutVertexHint => '방향키로 이 정점을 움직이세요';

  @override
  String get aboutStartPolygon => '다각형 둘레의 이웃 정점 연결하기';

  @override
  String get aboutKeepEdge => '다른 간선과 교차하지 않는 간선 남기기';

  @override
  String get aboutRejectEdge => '다른 간선과 교차하는 간선 제외하기';

  @override
  String get aboutGenerationTitle => '게임이 평면 그래프를 만드는 방법';

  @override
  String get aboutGenerationStart =>
      '정사각형처럼 볼록한 다각형의 꼭짓점에 정점을 놓습니다. 이웃한 정점을 다각형의 변을 따라 이으면 교차가 없는 그림이 됩니다.';

  @override
  String get aboutGenerationRule =>
      '이제 대각선을 추가해 봅니다. 공통 끝점이 없는 두 대각선은 각각의 끝점이 다각형 둘레를 따라 번갈아 나올 때에만 교차하고 그때는 반드시 교차합니다. 게임은 이 규칙으로 이미 고른 간선과 교차할 대각선을 제외합니다.';

  @override
  String get aboutPuzzleDescription =>
      '간선을 추가할 때마다 교차가 없는 그림이 유지되므로 완성된 그래프는 평면 그래프입니다. 게임은 간선을 그대로 두고 정점을 흩어 놓습니다. 원래 배치는 여전히 유효합니다.\n\n처음 세 레벨은 점 하나와 간선 하나와 삼각형으로 각각 시작합니다. 모두 이미 교차 없이 그려져 있습니다.';

  @override
  String get aboutImpossibleTitle => '평면 그래프가 아닌 경우';

  @override
  String get aboutImpossibleDescription =>
      '정점 여섯 개를 세 개씩 두 그룹으로 나눕니다. 한 그룹의 각 정점을 다른 그룹의 모든 정점에 연결합니다. 간선은 아홉 개입니다. 이 그래프는 평면 그래프가 아닙니다.';

  @override
  String get aboutWhy => '증명';

  @override
  String get aboutImpossibleProof =>
      '교차 없이 그릴 수 있다고 가정합니다. 오일러 공식에 따르면 정점 여섯 개와 간선 아홉 개를 가진 이 연결 그래프에는 바깥 영역을 포함해 면이 다섯 개 있습니다.\n\n각 간선은 사이클에 속하며 모든 사이클은 두 그룹을 번갈아 지납니다. 따라서 각 면의 경계에는 간선의 면 쪽이 최소 네 개 필요해 면 다섯 개에는 최소 스무 개가 필요합니다. 하지만 간선마다 양쪽을 세어도 간선 아홉 개로는 열여덟 개뿐입니다. 이는 모순입니다.';

  @override
  String get goal => '목표';

  @override
  String get goalDescription => '가능한 한 적은 움직임으로 매일 가능한 한 많은 그래프를 풀 수 있습니다.';

  @override
  String get aboutPuzzleTitle => '모든 평면 그래프를 풀 수 있는 이유';

  @override
  String get aboutSolutionDescription =>
      '평면에 그릴 때는 곡선 간선도 쓸 수 있지만 게임은 직선 간선을 씁니다. 파리의 정리에 따르면 모든 유한 단순 평면 그래프는 간선을 직선으로 하여 교차 없이 그릴 수도 있습니다.\n\n그 그림을 보드에 맞게 줄이거나 늘린 뒤 각 정점을 제자리로 옮깁니다. 같은 간선들이 더 이상 교차하지 않으므로 퍼즐이 풀립니다.';

  @override
  String get planarGraphDescription =>
      '평면도의 모든 그래프는 평면 그래프이기 때문에 해결할 수 있습니다. 평면 그래프는 평평한 표면에 그릴 수 있는 그래프입니다. 공유된 꼭지점에서 만나는 곳을 제외하고는 가장자리가 교차하지 않습니다.';

  @override
  String get reportReasonInappropriateDisplayName => '부적절한 표시 이름';

  @override
  String get reportReasonAbuse => '학대 또는 괴롭힘';

  @override
  String get reportReasonImpersonation => '사칭';

  @override
  String get reportReasonSpam => '스팸 또는 사기';

  @override
  String get reportReasonOther => '기타';

  @override
  String nodesCount(int count) {
    return '노드 $count개';
  }

  @override
  String movesCount(int count) {
    return '$count번 이동';
  }

  @override
  String scoreValue(int score) {
    return '점수 $score';
  }

  @override
  String graphUnsolvedSemantics(int level) {
    return '그래프 $level, 미해결, 플레이';
  }

  @override
  String graphSolvedSemantics(int level, int moves, int score) {
    return '그래프 $level, $moves번 만에 해결, 점수 $score, 다시 플레이';
  }

  @override
  String graphBlockedSemantics(int level) {
    return '그래프 $level, 잠김';
  }

  @override
  String graphReplayInProgressSemantics(int level) {
    return '그래프 $level, 다시 플레이 진행 중, 계속';
  }

  @override
  String get replay => '다시 플레이';

  @override
  String replayGraphQuestion(int level) {
    return '그래프 $level 다시 플레이';
  }

  @override
  String get replayWarning => '해결할 때까지 - 점수는 0으로 초기화되고 이후 그래프는 잠깁니다';

  @override
  String get resetAndReplay => '초기화하고 다시 플레이';

  @override
  String get unableSaveProgress => '지금은 진행 상황을 저장할 수 없습니다';

  @override
  String get saveYourProgress => '진행 상황 저장';

  @override
  String get saveProgressDescription => '무료로 가입하고 오늘의 그래프와 업적을 모든 기기에서 이어가세요.';

  @override
  String get achievements => '업적';

  @override
  String get achievementFirstStepTitle => '첫걸음';

  @override
  String get achievementFirstStepDescription => '첫 번째 그래프 풀기';

  @override
  String get achievementPracticeTitle => '연습';

  @override
  String get achievementPracticeDescription => '그래프 8개 풀기';

  @override
  String get achievementPersistenceTitle => '끈기';

  @override
  String get achievementPersistenceDescription => '그래프 16개 풀기';

  @override
  String get achievementDedicationTitle => '헌신';

  @override
  String get achievementDedicationDescription => '그래프 32개 풀기';

  @override
  String get achievementPlanarityTitle => '평면성';

  @override
  String get achievementPlanarityDescription => '그래프 64개 풀기';

  @override
  String get achievementEfficientTitle => '효율적';

  @override
  String get achievementEfficientDescription => '2번 이상 이동을 남기고 그래프 풀기';

  @override
  String get achievementPreciseTitle => '정확함';

  @override
  String get achievementPreciseDescription => '4번 이상 이동을 남기고 그래프 풀기';

  @override
  String get achievementOptimalTitle => '최적';

  @override
  String get achievementOptimalDescription => '가능한 최대 이동 횟수를 남기고 그래프 풀기';

  @override
  String get achievementCloseCallTitle => '아슬아슬';

  @override
  String get achievementCloseCallDescription => '이동 횟수를 남기지 않고 그래프 풀기';

  @override
  String get achievementSecondAttemptTitle => '두 번째 도전';

  @override
  String get achievementSecondAttemptDescription => '푼 그래프 다시 플레이하기';

  @override
  String get achievementImprovementTitle => '향상';

  @override
  String get achievementImprovementDescription => '다시 플레이해 이전 점수 넘기기';

  @override
  String get achievementRedemptionTitle => '명예 회복';

  @override
  String get achievementRedemptionDescription =>
      '이전에 0점을 받은 그래프를 다시 플레이해 0점보다 높은 점수 얻기';

  @override
  String get achievementPerfectedTitle => '완벽 달성';

  @override
  String get achievementPerfectedDescription =>
      '푼 그래프를 다시 플레이해 가능한 최고 점수로 향상하기';

  @override
  String get unableLoadProfile => '지금은 프로필을 불러올 수 없습니다';

  @override
  String get unableShareRightNow => '지금은 공유할 수 없습니다';

  @override
  String get restart => '다시 시작';

  @override
  String get tutorialNodeInstruction => '이것은 꼭짓점입니다 원하는 곳으로 드래그하세요';

  @override
  String get tutorialEdgesInstruction =>
      '꼭짓점은 변으로 연결되어 있으며 변은 계속 연결된 상태로 유지됩니다';

  @override
  String get tutorialSolvedInstruction =>
      '어떤 변도 교차하지 않으면 그래프가 풀립니다 이 그래프는 이미 풀려 있습니다';
}
