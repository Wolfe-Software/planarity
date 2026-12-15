// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get themes => 'темы';

  @override
  String get shopThemes => 'магазин тем';

  @override
  String get themeDynamic => 'автоматическая';

  @override
  String get themeLight => 'светлая';

  @override
  String get themeDark => 'тёмная';

  @override
  String get themeBlueprint => 'чертёж';

  @override
  String get plusUpgrade => 'перейти на planarity+';

  @override
  String get plusStatus => 'статус';

  @override
  String get plusActive => 'активна';

  @override
  String get plusTitle => 'planarity+';

  @override
  String get plusInactive => 'неактивна';

  @override
  String get plusCancel => 'отменить подписку planarity+';

  @override
  String plusRenewsOn(String date) {
    return 'подписка продлится $date';
  }

  @override
  String plusAccessEndsOn(String date) {
    return 'доступ закончится $date';
  }

  @override
  String get plusBillingIssue => 'проверьте платёжные данные в app store';

  @override
  String get plusBillingDetails => 'платёжные данные доступны в app store';

  @override
  String get plusManage => 'управление подпиской';

  @override
  String get plusAppStore => 'app store';

  @override
  String get plusIncluded => 'входит в planarity+';

  @override
  String get plusAdFree => 'игра без рекламы';

  @override
  String get plusBrowseThemes => 'посмотреть все включённые темы';

  @override
  String get plusAfterCancel => 'если отменить подписку';

  @override
  String get plusAfterCancelDescription =>
      'преимущества обычно сохраняются до конца текущего периода подписки. затем темы, доступные только с planarity+, станут недоступны. темы, купленные отдельно, останутся у вас.';

  @override
  String get plusStoreUnavailable =>
      'оформи подписку planarity+ в приложении для ios';

  @override
  String get plusManagementUnavailable =>
      'не удалось открыть настройки подписки';

  @override
  String get purchaseRestore => 'восстановить покупки';

  @override
  String get purchaseRestored => 'покупки восстановлены';

  @override
  String get purchaseNothingToRestore =>
      'нет покупок для восстановления в этом аккаунте';

  @override
  String get purchaseRestoreFailed =>
      'не удалось восстановить покупки. попробуйте ещё раз.';

  @override
  String get purchaseUnavailable => 'покупки сейчас недоступны.';

  @override
  String get purchaseMonthly => 'на месяц';

  @override
  String get purchaseAnnual => 'на год';

  @override
  String get purchaseLifetime => 'навсегда · разовая покупка';

  @override
  String get purchaseWebRecurring =>
      'подписки продлеваются автоматически, пока вы их не отмените. управляйте веб-подписками в платёжном кабинете.';

  @override
  String get purchaseWebTheme =>
      'купите тему один раз и пользуйтесь ей всегда.';

  @override
  String get purchaseWebMemberTheme =>
      'купите темы по цене для planarity+ и сохраните их даже без подписки.';

  @override
  String purchaseRegularPrice(String price) {
    return 'обычная цена: $price';
  }

  @override
  String get purchasePending =>
      'покупка подтверждается. проверьте ещё раз чуть позже.';

  @override
  String get purchaseRetry => 'повторить попытку';

  @override
  String get membershipChecking => 'проверяем доступ…';

  @override
  String get membershipUnavailable => 'не удалось проверить доступ';

  @override
  String get plusWebBillingIssue =>
      'проверьте платёжные данные в платёжном кабинете';

  @override
  String get plusWebBillingDetails =>
      'сведения о подписке доступны в платёжном кабинете';

  @override
  String get plusWebPortal => 'платёжный кабинет';

  @override
  String get plusWebPortalEmail =>
      'откройте ссылку на платёжный кабинет из письма о подписке, чтобы управлять подпиской planarity+.';

  @override
  String get blueprintBuy => 'купить тему';

  @override
  String get blueprintOwned => 'куплено';

  @override
  String get blueprintIncluded => 'входит в planarity+';

  @override
  String get blueprintPurchaseOnIos => 'можно купить на iOS';

  @override
  String get themeChristmasTree => 'рождественская ёлка';

  @override
  String get themeConstellation => 'созвездие';

  @override
  String get themeKnot => 'узел';

  @override
  String remainingMovesSemantics(int count) {
    return 'осталось ходов: $count';
  }

  @override
  String get selectedTheme => 'выбранная тема';

  @override
  String currentTheme(String themeName) {
    return 'текущая тема: $themeName';
  }

  @override
  String get account => 'аккаунт';

  @override
  String get accountSettings => 'настройки аккаунта';

  @override
  String get accountDeleted => 'аккаунт удален';

  @override
  String get accountExistsSignInInstead => 'аккаунт уже существует - войдите';

  @override
  String addedFriend(String friendName) {
    return '$friendName добавлен';
  }

  @override
  String addFriendQuestion(String inviterName) {
    return 'добавить $inviterName в список друзей?';
  }

  @override
  String get addFriend => 'добавить друга';

  @override
  String get alreadySignedUp => 'уже зарегистрированы?';

  @override
  String get anonymousPlayer => 'анонимный игрок';

  @override
  String get appleSignInUnavailablePlatform =>
      'вход в систему через Apple недоступен на этой платформе';

  @override
  String get appleSignInUnavailableRightNow => 'вход в Apple сейчас недоступен';

  @override
  String get authConfigurationInvalid =>
      'Конфигурация аутентификации недействительна для этого приложения';

  @override
  String get authConfigurationMissing =>
      'конфигурация аутентификации отсутствует';

  @override
  String get back => 'назад';

  @override
  String get cancel => 'отмена';

  @override
  String get continueLabel => 'продолжить';

  @override
  String continueWithScore(int totalScore) {
    return 'продолжить - $totalScore';
  }

  @override
  String get continueWithApple => 'продолжить с Apple';

  @override
  String get continueWithGoogle => 'продолжить с Google';

  @override
  String get copyInviteLink => 'скопировать ссылку-приглашение';

  @override
  String get copyrightNateWolfe => '© nate wolfe';

  @override
  String get createAccountSubtitle =>
      'создайте учетную запись с вашим адресом электронной почты и паролем.';

  @override
  String get dailyGraphPuzzle => 'ежедневная головоломка с графами';

  @override
  String levelSubtitleUntangleMoves(int moveCount) {
    return 'распутайте граф за $moveCount ходов';
  }

  @override
  String get levelSubtitleNoCrossings => 'уберите все пересечения';

  @override
  String get levelSubtitleKeepStreak => 'продолжайте серию';

  @override
  String get levelSubtitlePerfectSolve => 'стремитесь к идеальному решению';

  @override
  String get dailyScore => 'дневной счет';

  @override
  String get decline => 'отклонить';

  @override
  String get deleteAccount => 'удалить аккаунт';

  @override
  String get details => 'подробности';

  @override
  String get detailsTooLong =>
      'Подробности должны содержать не более 1000 символов.';

  @override
  String get displayName => 'отображаемое имя';

  @override
  String get downloadOnAppStore => 'скачать в App Store';

  @override
  String get androidTesterBannerTitle => 'planarity скоро выйдет на android';

  @override
  String get androidTesterBannerBody =>
      'помогите нам протестировать приложение до выпуска';

  @override
  String get androidTesterBannerJoin => 'присоединиться';

  @override
  String get email => 'эл. почта';

  @override
  String get enterEmailAndPassword =>
      'введите адрес электронной почты и пароль';

  @override
  String get enterEmailFirst => 'сначала введите свой адрес электронной почты';

  @override
  String get enterValidEmail =>
      'введите действительный адрес электронной почты';

  @override
  String failedNodes(int nodeCount) {
    return 'граф $nodeCount не пройден';
  }

  @override
  String get friendInvite => 'приглашение друга';

  @override
  String get friends => 'друзья';

  @override
  String get global => 'глобально';

  @override
  String get globalSnapshot => 'глобальный снимок';

  @override
  String get globalTopScore => 'глобальный лучший результат';

  @override
  String get googleSignInUnavailablePlatform =>
      'вход в Google недоступен на этой платформе';

  @override
  String get googleSignInNotConfigured =>
      'Вход в Google не настроен для этого приложения';

  @override
  String get googleSignInNotConfiguredIos =>
      'Вход в Google не настроен для этого приложения iOS';

  @override
  String get home => 'главная';

  @override
  String get hideUserName => 'скрыть имя пользователя';

  @override
  String get ifEmailExistsResetLink =>
      'если этот адрес электронной почты существует, мы отправили ссылку для сброса';

  @override
  String get invalidEmailOrPassword =>
      'неверный адрес электронной почты или пароль';

  @override
  String get invalidNameTrySomethingElse =>
      'неверное имя – попробуйте что-нибудь другое';

  @override
  String get invite => 'пригласить';

  @override
  String get inviteLinkCopied => 'ссылка для приглашения скопирована';

  @override
  String get leaderboard => 'таблица лидеров';

  @override
  String get lifetimeScore => 'оценка за всю жизнь';

  @override
  String lifetimeScoreValue(int score) {
    return 'общий счет $score';
  }

  @override
  String get locked => 'заперто';

  @override
  String get macosKeychainNotConfigured =>
      'доступ к связке ключей Macos не настроен';

  @override
  String get moreOptions => 'больше возможностей';

  @override
  String get networkErrorCheckConnection =>
      'ошибка сети - проверьте подключение';

  @override
  String get newHere => 'новенький здесь?';

  @override
  String get noFriendsYet => 'ты еще не добавил друзей';

  @override
  String get noFriendsLeaderboard =>
      'вы еще не добавили друзей - откройте свой профиль, чтобы пригласить кого-нибудь';

  @override
  String get noGlobalScoresYet => 'глобальных результатов пока нет';

  @override
  String get originalByJohnTantalo => 'оригинал Джона Тантало';

  @override
  String get password => 'пароль';

  @override
  String get passwordMinLength => 'пароль должен быть не менее 6 символов';

  @override
  String get passwordTooWeak => 'пароль слишком слабый';

  @override
  String get planarity => 'planarity';

  @override
  String get privacyOptions => 'настройки конфиденциальности';

  @override
  String get rankingUpdate => 'обновление рейтинга';

  @override
  String rankingGlobalResult(int globalRank, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'ваше место в мировом рейтинге за $dateString: #$globalRank';
  }

  @override
  String rankingFriendsAndGlobalResult(
    int friendRank,
    int globalRank,
    DateTime date,
  ) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'ваше место среди друзей за $dateString: #$friendRank, в мировом рейтинге: #$globalRank';
  }

  @override
  String get planarGraphWikipedia => 'википедия: планарный граф';

  @override
  String get pressAgainToDelete => 'нажмите еще раз, чтобы удалить';

  @override
  String get profileTileOrder => 'account achievements friends themes plus';

  @override
  String get profile => 'профиль';

  @override
  String get profileSubtitle =>
      'обновить то, как ваше имя отображается в вашем профиле';

  @override
  String get reason => 'причина';

  @override
  String get remove => 'удалить';

  @override
  String removeFriendQuestion(String displayName) {
    return 'удалить $displayName из списка друзей?';
  }

  @override
  String get removeFriend => 'удалить друга';

  @override
  String get reportPlayer => 'пожаловаться на игрока';

  @override
  String get reportSubmitted => 'отчет отправлен';

  @override
  String get reportSubmittedUnableRemoveFriend =>
      'отчет отправлен – невозможно удалить друга';

  @override
  String get resetPassword => 'сбросить пароль';

  @override
  String get share => 'поделиться';

  @override
  String get shareInvitePrompt =>
      'поделитесь этим QR-кодом или ссылкой, чтобы пригласить друга';

  @override
  String get shareUnavailableBuild => 'общий доступ недоступен в этой сборке';

  @override
  String get signIn => 'войти';

  @override
  String get signInAgainBeforeDeleting =>
      'войдите в систему еще раз, прежде чем удалять свою учетную запись';

  @override
  String get signInMethodNotEnabled => 'этот метод входа не включен';

  @override
  String get signInSubtitle =>
      'войдите, используя свой адрес электронной почты и пароль';

  @override
  String get signOut => 'выйти';

  @override
  String get guestRankTitle => 'узнай своё место';

  @override
  String get guestRankDescription =>
      'создай бесплатный аккаунт, чтобы соревноваться с игроками со всего мира';

  @override
  String get signUp => 'зарегистрироваться';

  @override
  String get signUpToCompete => ' соревноваться с друзьями';

  @override
  String solvedNodes(int nodeCount) {
    return 'граф $nodeCount решен';
  }

  @override
  String get start => 'начать';

  @override
  String get submit => 'отправить';

  @override
  String get thisPlayer => 'этот игрок';

  @override
  String get tooManyAttempts =>
      'слишком много попыток – повторите попытку позже';

  @override
  String get unableAuthenticateRightNow =>
      'сейчас не могу пройти аутентификацию';

  @override
  String get unableCreateAccountRightNow => 'сейчас не могу создать аккаунт';

  @override
  String get unableCreateProfileRightNow =>
      'не могу сейчас создать свой профиль';

  @override
  String get unableDeleteAccountRightNow =>
      'не могу удалить свой аккаунт прямо сейчас';

  @override
  String get unableDeleteProfileRightNow =>
      'не могу удалить свой профиль прямо сейчас';

  @override
  String get unableLoadFriendsLeaderboard =>
      'сейчас невозможно загрузить таблицу лидеров друзей';

  @override
  String get unableLoadGlobalLeaderboard =>
      'сейчас невозможно загрузить глобальную таблицу лидеров';

  @override
  String get unableSendResetEmailRightNow =>
      'сейчас невозможно отправить электронное письмо для сброса';

  @override
  String get unableSubmitReportRightNow => 'сейчас невозможно отправить отчет';

  @override
  String get unableUpdateHiddenNames => 'невозможно обновить скрытые имена';

  @override
  String get unableCreateAccountNoUser => 'сейчас не могу создать аккаунт';

  @override
  String get unhideUserName => 'показать имя пользователя';

  @override
  String get you => 'ты';

  @override
  String get youAndYourFriends => 'ты и твои друзья';

  @override
  String get youAlreadyReportedPlayer => 'вы уже пожаловались на этого игрока';

  @override
  String get youCantAddYourself => 'ты не можешь добавить себя';

  @override
  String get yourGlobalPosition => 'ваша глобальная позиция';

  @override
  String get yourNewFriend => 'твой новый друг';

  @override
  String get friendAlreadyInList => 'этот друг уже в твоем списке';

  @override
  String get friendInviteNoLongerValid =>
      'это приглашение в друзья больше не действительно';

  @override
  String get about => 'о';

  @override
  String get aboutPlanarityTitle => 'что такое планарность';

  @override
  String get aboutDefinitions => 'определения';

  @override
  String get aboutGraphTerm => 'граф';

  @override
  String get aboutGraphDefinition =>
      'множество вершин вместе с множеством рёбер между ними';

  @override
  String get aboutVertexTerm => 'вершина';

  @override
  String get aboutVertexDefinition =>
      'один из объектов которые мы изображаем точками';

  @override
  String get aboutEdgeTerm => 'ребро';

  @override
  String get aboutEdgeDefinition =>
      'неупорядоченная пара различных вершин, которую мы решили изображать отрезком';

  @override
  String get aboutPlanarityTerm => 'планарность';

  @override
  String get aboutPlanarityDefinition =>
      'возможность нарисовать граф на плоскости так, чтобы вершины были в разных точках, а рёбра встречались только в общих концах и не проходили через другие вершины';

  @override
  String get aboutSharedVertex => 'общий конец';

  @override
  String get aboutCrossing => 'пересечение рёбер';

  @override
  String get aboutPlanarTitle => 'цикл планарен';

  @override
  String get aboutPlanarDescription =>
      'цикл проходит не менее чем по трём рёбрам и возвращается в первую вершину, не повторяя другие вершины. расставь вершины по порядку вокруг многоугольника и проведи рёбра вдоль его сторон. пересечений не будет. квадрат это показывает для четырёх вершин.';

  @override
  String get aboutSquare => 'рисунок без пересечений';

  @override
  String get aboutPractice => 'перетащи вершины, чтобы распутать тот же граф';

  @override
  String get aboutNoCrossings => 'пересечений нет';

  @override
  String get aboutCrossingsRemain => 'остались пересечения';

  @override
  String get aboutSeparateVertices => 'разведи наложившиеся вершины и рёбра';

  @override
  String aboutVertex(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'вершина $numberString';
  }

  @override
  String get aboutVertexHint => 'перемещай эту вершину клавишами со стрелками';

  @override
  String get aboutStartPolygon =>
      'соедини соседние вершины по сторонам многоугольника';

  @override
  String get aboutKeepEdge => 'оставь ребро, если оно не пересекает другое';

  @override
  String get aboutRejectEdge => 'не добавляй ребро, если оно пересекает другое';

  @override
  String get aboutGenerationTitle => 'как игра строит планарные графы';

  @override
  String get aboutGenerationStart =>
      'поместим вершины в углы выпуклого многоугольника, например квадрата. соединим соседние вершины вдоль сторон и получим рисунок без пересечений.';

  @override
  String get aboutGenerationRule =>
      'затем попробуем провести диагонали. две диагонали без общего конца пересекаются тогда и только тогда, когда их концы чередуются при обходе многоугольника. по этому правилу игра пропускает любую диагональ, которая пересекла бы уже выбранное ребро.';

  @override
  String get aboutPuzzleDescription =>
      'после добавления каждого ребра рисунок остаётся без пересечений, поэтому готовый граф планарный. затем игра разбрасывает вершины, не меняя рёбер. исходная расстановка по-прежнему подходит.\n\nпервые три уровня начинаются с точки, одного ребра и треугольника. все три уже нарисованы без пересечений.';

  @override
  String get aboutImpossibleTitle => 'не все графы планарны';

  @override
  String get aboutImpossibleDescription =>
      'раздели шесть вершин на две группы по три. соедини каждую вершину одной группы с каждой вершиной другой. получится девять рёбер. этот граф не планарен.';

  @override
  String get aboutWhy => 'доказательство';

  @override
  String get aboutImpossibleProof =>
      'предположим, что граф можно нарисовать без пересечений. по формуле эйлера этот связный граф с шестью вершинами и девятью рёбрами имел бы пять областей, включая внешнюю.\n\nкаждое ребро входит в цикл, а группы в любом цикле чередуются. у каждой области на границе не менее четырёх сторон рёбер, а у пяти областей не менее двадцати. но девять рёбер дают только восемнадцать сторон. это противоречие.';

  @override
  String get goal => 'цель';

  @override
  String get goalDescription =>
      'решайте как можно больше графиков каждый день, используя как можно меньше ходов';

  @override
  String get aboutPuzzleTitle => 'почему любой планарный граф можно распутать';

  @override
  String get aboutSolutionDescription =>
      'на планарном рисунке рёбра могут быть кривыми. в игре рёбра прямые. теорема фари утверждает, что любой конечный простой планарный граф можно нарисовать без пересечений и с прямыми рёбрами.\n\nподберём масштаб рисунка под игровое поле и передвинем каждую вершину на её место. рёбра остались те же, но больше не пересекаются. головоломка решена.';

  @override
  String get planarGraphDescription =>
      'любой планарный граф разрешим, потому что это планарный граф. Планарный граф — это граф, который можно нарисовать на плоской поверхности так, чтобы никакие ребра не пересекались, за исключением тех мест, где они встречаются в общих вершинах.';

  @override
  String get reportReasonInappropriateDisplayName =>
      'неподходящее отображаемое имя';

  @override
  String get reportReasonAbuse => 'оскорбления или домогательства';

  @override
  String get reportReasonImpersonation => 'выдача себя за другого';

  @override
  String get reportReasonSpam => 'спам или мошенничество';

  @override
  String get reportReasonOther => 'другое';

  @override
  String nodesCount(int count) {
    return 'узлов: $count';
  }

  @override
  String movesCount(int count) {
    return 'ходов: $count';
  }

  @override
  String scoreValue(int score) {
    return 'счёт $score';
  }

  @override
  String graphUnsolvedSemantics(int level) {
    return 'граф $level, не решён, играть';
  }

  @override
  String graphSolvedSemantics(int level, int moves, int score) {
    return 'граф $level, решён за $moves ходов, счёт $score, переиграть';
  }

  @override
  String graphBlockedSemantics(int level) {
    return 'граф $level, заблокирован';
  }

  @override
  String graphReplayInProgressSemantics(int level) {
    return 'граф $level, идёт повторное прохождение, продолжить';
  }

  @override
  String get replay => 'переиграть';

  @override
  String replayGraphQuestion(int level) {
    return 'переиграть граф $level';
  }

  @override
  String get replayWarning =>
      'до решения - результат будет сброшен до 0, а следующие графы будут заблокированы';

  @override
  String get resetAndReplay => 'сбросить и переиграть';

  @override
  String get unableSaveProgress => 'сейчас не удаётся сохранить прогресс';

  @override
  String get saveYourProgress => 'сохраните свой прогресс';

  @override
  String get saveProgressDescription =>
      'зарегистрируйтесь бесплатно, чтобы сохранить сегодняшние графы и достижения на всех устройствах.';

  @override
  String get achievements => 'достижения';

  @override
  String get achievementFirstStepTitle => 'первый шаг';

  @override
  String get achievementFirstStepDescription => 'решите свой первый граф';

  @override
  String get achievementPracticeTitle => 'практика';

  @override
  String get achievementPracticeDescription => 'решите 8 графов';

  @override
  String get achievementPersistenceTitle => 'упорство';

  @override
  String get achievementPersistenceDescription => 'решите 16 графов';

  @override
  String get achievementDedicationTitle => 'преданность';

  @override
  String get achievementDedicationDescription => 'решите 32 графа';

  @override
  String get achievementPlanarityTitle => 'планарность';

  @override
  String get achievementPlanarityDescription => 'решите 64 графа';

  @override
  String get achievementEfficientTitle => 'эффективность';

  @override
  String get achievementEfficientDescription =>
      'решите граф, сохранив не менее 2 ходов';

  @override
  String get achievementPreciseTitle => 'точность';

  @override
  String get achievementPreciseDescription =>
      'решите граф, сохранив не менее 4 ходов';

  @override
  String get achievementOptimalTitle => 'оптимальность';

  @override
  String get achievementOptimalDescription =>
      'решите граф, сохранив максимально возможное число ходов';

  @override
  String get achievementCloseCallTitle => 'на пределе';

  @override
  String get achievementCloseCallDescription =>
      'решите граф, не оставив ни одного хода';

  @override
  String get achievementSecondAttemptTitle => 'вторая попытка';

  @override
  String get achievementSecondAttemptDescription => 'переиграйте решённый граф';

  @override
  String get achievementImprovementTitle => 'улучшение';

  @override
  String get achievementImprovementDescription =>
      'превзойдите свой предыдущий результат при повторной игре';

  @override
  String get achievementRedemptionTitle => 'исправление';

  @override
  String get achievementRedemptionDescription =>
      'наберите больше нуля при повторной игре в графе, за который ранее получили 0';

  @override
  String get achievementPerfectedTitle => 'совершенство';

  @override
  String get achievementPerfectedDescription =>
      'улучшите результат решённого графа до максимально возможного при повторной игре';

  @override
  String get unableLoadProfile => 'сейчас не удаётся загрузить ваш профиль';

  @override
  String get unableShareRightNow => 'сейчас не удаётся поделиться';

  @override
  String get restart => 'начать заново';

  @override
  String get tutorialNodeInstruction =>
      'это вершина перетащите её в любое место';

  @override
  String get tutorialEdgesInstruction =>
      'вершины соединены рёбрами рёбра остаются прикреплёнными';

  @override
  String get tutorialSolvedInstruction =>
      'граф решён когда рёбра не пересекаются этот граф уже решён';
}
