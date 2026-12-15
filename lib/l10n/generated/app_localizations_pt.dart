// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get themes => 'temas';

  @override
  String get shopThemes => 'loja de temas';

  @override
  String get themeDynamic => 'dinâmico';

  @override
  String get themeLight => 'claro';

  @override
  String get themeDark => 'escuro';

  @override
  String get themeBlueprint => 'planta técnica';

  @override
  String get plusUpgrade => 'mudar para planarity+';

  @override
  String get plusStatus => 'status';

  @override
  String get plusActive => 'ativo';

  @override
  String get plusTitle => 'planarity+';

  @override
  String get plusInactive => 'inativo';

  @override
  String get plusCancel => 'cancelar planarity+';

  @override
  String plusRenewsOn(String date) {
    return 'renova em $date';
  }

  @override
  String plusAccessEndsOn(String date) {
    return 'o acesso termina em $date';
  }

  @override
  String get plusBillingIssue =>
      'verifique seus dados de cobrança na app store';

  @override
  String get plusBillingDetails => 'consulte os dados de cobrança na app store';

  @override
  String get plusManage => 'gerenciar assinatura';

  @override
  String get plusAppStore => 'app store';

  @override
  String get plusIncluded => 'incluído no planarity+';

  @override
  String get plusAdFree => 'jogue sem anúncios';

  @override
  String get plusBrowseThemes => 'explorar todos os temas incluídos';

  @override
  String get plusAfterCancel => 'se você cancelar';

  @override
  String get plusAfterCancelDescription =>
      'os benefícios normalmente continuam até o fim do período atual da assinatura. depois, os temas desbloqueados apenas pelo planarity+ deixam de estar disponíveis. os temas que você comprou separadamente continuam seus.';

  @override
  String get plusStoreUnavailable => 'assine planarity+ no app para ios';

  @override
  String get plusManagementUnavailable =>
      'não foi possível abrir as configurações da assinatura';

  @override
  String get purchaseRestore => 'restaurar compras';

  @override
  String get purchaseRestored => 'compras restauradas';

  @override
  String get purchaseNothingToRestore =>
      'não há compras para restaurar nesta conta';

  @override
  String get purchaseRestoreFailed =>
      'não foi possível restaurar as compras. tente novamente.';

  @override
  String get purchaseUnavailable =>
      'as compras não estão disponíveis no momento.';

  @override
  String get purchaseMonthly => 'mensal';

  @override
  String get purchaseAnnual => 'anual';

  @override
  String get purchaseLifetime => 'vitalício · compra única';

  @override
  String get purchaseWebRecurring =>
      'as assinaturas se renovam automaticamente até serem canceladas. gerencie as assinaturas da web no portal de cobrança.';

  @override
  String get purchaseWebTheme => 'compre um tema uma vez e fique com ele.';

  @override
  String get purchaseWebMemberTheme =>
      'compre temas pelo preço do planarity+ e continue com eles mesmo sem planarity+.';

  @override
  String purchaseRegularPrice(String price) {
    return 'preço normal: $price';
  }

  @override
  String get purchasePending =>
      'sua compra está sendo confirmada. confira novamente em instantes.';

  @override
  String get purchaseRetry => 'tentar novamente';

  @override
  String get membershipChecking => 'verificando o acesso…';

  @override
  String get membershipUnavailable => 'não foi possível verificar o acesso';

  @override
  String get plusWebBillingIssue =>
      'confira seus dados de pagamento no portal de cobrança';

  @override
  String get plusWebBillingDetails =>
      'veja os detalhes da assinatura no portal de cobrança';

  @override
  String get plusWebPortal => 'portal de cobrança da web';

  @override
  String get plusWebPortalEmail =>
      'abra o link do portal de cobrança no e-mail da assinatura para gerenciar o planarity+.';

  @override
  String get blueprintBuy => 'comprar tema';

  @override
  String get blueprintOwned => 'comprado';

  @override
  String get blueprintIncluded => 'incluído no planarity+';

  @override
  String get blueprintPurchaseOnIos => 'disponível para compra no iOS';

  @override
  String get themeChristmasTree => 'árvore de Natal';

  @override
  String get themeConstellation => 'constelação';

  @override
  String get themeKnot => 'nó';

  @override
  String remainingMovesSemantics(int count) {
    return 'movimentos restantes: $count';
  }

  @override
  String get selectedTheme => 'tema selecionado';

  @override
  String currentTheme(String themeName) {
    return 'tema atual: $themeName';
  }

  @override
  String get account => 'conta';

  @override
  String get accountSettings => 'definições da conta';

  @override
  String get accountDeleted => 'conta excluída';

  @override
  String get accountExistsSignInInstead => 'a conta existe - entre';

  @override
  String addedFriend(String friendName) {
    return '$friendName adicionado';
  }

  @override
  String addFriendQuestion(String inviterName) {
    return 'adicionar $inviterName à sua lista de amigos?';
  }

  @override
  String get addFriend => 'adicionar amigo';

  @override
  String get alreadySignedUp => 'já se cadastrou?';

  @override
  String get anonymousPlayer => 'jogador anônimo';

  @override
  String get appleSignInUnavailablePlatform =>
      'o início de sessão da apple não está disponível nesta plataforma';

  @override
  String get appleSignInUnavailableRightNow =>
      'o início de sessão da apple não está disponível de momento';

  @override
  String get authConfigurationInvalid =>
      'a configuração de autenticação é inválida para este aplicativo';

  @override
  String get authConfigurationMissing => 'configuração de autenticação ausente';

  @override
  String get back => 'voltar';

  @override
  String get cancel => 'cancelar';

  @override
  String get continueLabel => 'continuar';

  @override
  String continueWithScore(int totalScore) {
    return 'continuar - $totalScore';
  }

  @override
  String get continueWithApple => 'Continuar com conta Apple';

  @override
  String get continueWithGoogle => 'Continuar com o Google';

  @override
  String get copyInviteLink => 'copiar link de convite';

  @override
  String get copyrightNateWolfe => '© nate wolfe';

  @override
  String get createAccountSubtitle =>
      'crie uma conta com o seu e-mail e palavra-passe.';

  @override
  String get dailyGraphPuzzle => 'quebra-cabeça diário de grafos';

  @override
  String levelSubtitleUntangleMoves(int moveCount) {
    return 'desembarace o grafo em $moveCount movimentos';
  }

  @override
  String get levelSubtitleNoCrossings => 'elimine todos os cruzamentos';

  @override
  String get levelSubtitleKeepStreak => 'mantenha a sequência';

  @override
  String get levelSubtitlePerfectSolve => 'busque uma solução perfeita';

  @override
  String get dailyScore => 'pontuação diária';

  @override
  String get decline => 'declínio';

  @override
  String get deleteAccount => 'excluir conta';

  @override
  String get details => 'detalhes';

  @override
  String get detailsTooLong => 'os detalhes devem ter 1000 caracteres ou menos';

  @override
  String get displayName => 'Nome a apresentar';

  @override
  String get downloadOnAppStore => 'baixar na App Store';

  @override
  String get androidTesterBannerTitle => 'planarity está chegando ao android';

  @override
  String get androidTesterBannerBody =>
      'ajude a testar o app antes do lançamento';

  @override
  String get androidTesterBannerJoin => 'participar';

  @override
  String get email => 'email';

  @override
  String get enterEmailAndPassword => 'Introduza o seu e-mail e palavra-passe';

  @override
  String get enterEmailFirst => 'introduza o seu e-mail primeiro';

  @override
  String get enterValidEmail => 'Digite um e-mail válido';

  @override
  String failedNodes(int nodeCount) {
    return 'grafo $nodeCount falhou';
  }

  @override
  String get friendInvite => 'convite de amigo';

  @override
  String get friends => 'amigos';

  @override
  String get global => 'global';

  @override
  String get globalSnapshot => 'instantâneo global';

  @override
  String get globalTopScore => 'pontuação máxima global';

  @override
  String get googleSignInUnavailablePlatform =>
      'o login do google não está disponível nesta plataforma';

  @override
  String get googleSignInNotConfigured =>
      'o login do google não está configurado para este aplicativo';

  @override
  String get googleSignInNotConfiguredIos =>
      'o login do google não está configurado para este aplicativo para iOS';

  @override
  String get home => 'início';

  @override
  String get hideUserName => 'Ocultar o nome do utilizador';

  @override
  String get ifEmailExistsResetLink =>
      'se esse e-mail existir, enviamos um link de redefinição';

  @override
  String get invalidEmailOrPassword => 'E-mail ou senha inválidos.';

  @override
  String get invalidNameTrySomethingElse => 'nome inválido - tente outra coisa';

  @override
  String get invite => 'convidar';

  @override
  String get inviteLinkCopied => 'link de convite copiado';

  @override
  String get leaderboard => 'classificação';

  @override
  String get lifetimeScore => 'pontuação ao longo da vida';

  @override
  String lifetimeScoreValue(int score) {
    return 'pontuação total $score';
  }

  @override
  String get locked => 'bloqueado';

  @override
  String get macosKeychainNotConfigured =>
      'o acesso ao chaveiro macos não está configurado';

  @override
  String get moreOptions => 'mais opções';

  @override
  String get networkErrorCheckConnection =>
      'erro de rede - verifique a sua ligação';

  @override
  String get newHere => 'É novo aqui?';

  @override
  String get noFriendsYet => 'ainda não adicionou nenhum amigo';

  @override
  String get noFriendsLeaderboard =>
      'ainda não adicionou nenhum amigo - abra o seu perfil para convidar alguém';

  @override
  String get noGlobalScoresYet => 'ainda não há pontuações globais';

  @override
  String get originalByJohnTantalo => 'original por john tantalo';

  @override
  String get password => 'senha';

  @override
  String get passwordMinLength =>
      'A palavra-passe deve ter pelo menos 6 caracteres';

  @override
  String get passwordTooWeak => 'A senha é fraca demais!';

  @override
  String get planarity => 'planarity';

  @override
  String get privacyOptions => 'opções de privacidade';

  @override
  String get rankingUpdate => 'atualização da classificação';

  @override
  String rankingGlobalResult(int globalRank, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'você ficou em #$globalRank no mundo em $dateString';
  }

  @override
  String rankingFriendsAndGlobalResult(
    int friendRank,
    int globalRank,
    DateTime date,
  ) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'você ficou em #$friendRank entre amigos e em #$globalRank no mundo em $dateString';
  }

  @override
  String get planarGraphWikipedia => 'wikipedia: grafo planar';

  @override
  String get pressAgainToDelete => 'prima novamente para eliminar';

  @override
  String get profileTileOrder => 'friends achievements account plus themes';

  @override
  String get profile => 'perfil';

  @override
  String get profileSubtitle =>
      'atualize a forma como o seu nome aparece no seu perfil';

  @override
  String get reason => 'motivo';

  @override
  String get remove => 'remover';

  @override
  String removeFriendQuestion(String displayName) {
    return 'remover $displayName da sua lista de amigos?';
  }

  @override
  String get removeFriend => 'Remover amigo';

  @override
  String get reportPlayer => 'Denunciar o nome do jogador?';

  @override
  String get reportSubmitted => 'Relaório enviado';

  @override
  String get reportSubmittedUnableRemoveFriend =>
      'relatório enviado - não foi possível remover amigo';

  @override
  String get resetPassword => 'redefinir a palavra-passe';

  @override
  String get share => 'compartilhar';

  @override
  String get shareInvitePrompt =>
      'compartilhar este código QR ou link para convidar um amigo';

  @override
  String get shareUnavailableBuild =>
      'a partilha não está disponível nesta compilação';

  @override
  String get signIn => 'entrar';

  @override
  String get signInAgainBeforeDeleting =>
      'iniciar sessão novamente antes de eliminar a sua conta';

  @override
  String get signInMethodNotEnabled =>
      'este método de início de sessão não está ativado';

  @override
  String get signInSubtitle =>
      'iniciar sessão com o seu e-mail e palavra-passe';

  @override
  String get signOut => 'sair';

  @override
  String get guestRankTitle => 'veja sua posição';

  @override
  String get guestRankDescription =>
      'crie uma conta grátis para competir com jogadores do mundo todo';

  @override
  String get signUp => 'cadastrar';

  @override
  String get signUpToCompete => ' para competir com os seus amigos';

  @override
  String solvedNodes(int nodeCount) {
    return 'grafo $nodeCount resolvido';
  }

  @override
  String get start => 'começar';

  @override
  String get submit => 'enviar';

  @override
  String get thisPlayer => 'este jogador';

  @override
  String get tooManyAttempts =>
      'muitas tentativas, por favor, tente novamente mais tarde';

  @override
  String get unableAuthenticateRightNow => 'não é possível autenticar agora';

  @override
  String get unableCreateAccountRightNow => 'incapaz de criar conta agora';

  @override
  String get unableCreateProfileRightNow =>
      'não é possível criar o seu perfil agora';

  @override
  String get unableDeleteAccountRightNow =>
      'não é possível eliminar a sua conta neste momento';

  @override
  String get unableDeleteProfileRightNow =>
      'não é possível eliminar o seu perfil neste momento';

  @override
  String get unableLoadFriendsLeaderboard =>
      'incapaz de carregar a tabela de classificação de amigos agora';

  @override
  String get unableLoadGlobalLeaderboard =>
      'incapaz de carregar a tabela de classificação global agora';

  @override
  String get unableSendResetEmailRightNow =>
      'não foi possível enviar o e-mail de redefinição no momento';

  @override
  String get unableSubmitReportRightNow =>
      'não é possível enviar o relatório agora';

  @override
  String get unableUpdateHiddenNames => 'incapaz de atualizar nomes ocultos';

  @override
  String get unableCreateAccountNoUser => 'incapaz de criar conta agora';

  @override
  String get unhideUserName => 'unside nome de utilizador';

  @override
  String get you => 'você';

  @override
  String get youAndYourFriends => 'Você e os seus amigosTimeline Name';

  @override
  String get youAlreadyReportedPlayer => 'já denunciou este jogador';

  @override
  String get youCantAddYourself => 'Não se pode adicionar a si mesmo!';

  @override
  String get yourGlobalPosition => 'a sua posição global';

  @override
  String get yourNewFriend => 'o seu novo amigo';

  @override
  String get friendAlreadyInList => 'este amigo já está na sua lista';

  @override
  String get friendInviteNoLongerValid =>
      'esse convite de amigo já não é válido';

  @override
  String get about => 'abaut';

  @override
  String get aboutPlanarityTitle => 'o que é planaridade';

  @override
  String get aboutDefinitions => 'definições';

  @override
  String get aboutGraphTerm => 'grafo';

  @override
  String get aboutGraphDefinition =>
      'um conjunto de vértices junto com um conjunto de arestas entre eles';

  @override
  String get aboutVertexTerm => 'vértice';

  @override
  String get aboutVertexDefinition =>
      'um dos objetos que escolhemos representar por um ponto';

  @override
  String get aboutEdgeTerm => 'aresta';

  @override
  String get aboutEdgeDefinition =>
      'um par não ordenado de vértices distintos que escolhemos representar por um segmento de reta';

  @override
  String get aboutPlanarityTerm => 'planaridade';

  @override
  String get aboutPlanarityDefinition =>
      'a possibilidade de desenhar um grafo no plano com cada vértice em um ponto distinto e com arestas que só se encontram nas extremidades em comum e não passam por nenhum outro vértice';

  @override
  String get aboutSharedVertex => 'extremidade em comum';

  @override
  String get aboutCrossing => 'cruzamento de arestas';

  @override
  String get aboutPlanarTitle => 'um ciclo é planar';

  @override
  String get aboutPlanarDescription =>
      'um ciclo segue pelo menos três arestas e volta ao primeiro vértice sem repetir nenhum outro. coloque os vértices em ordem ao redor de um polígono e trace as arestas nos lados. elas não se cruzam. o quadrado mostra isso para quatro vértices.';

  @override
  String get aboutSquare => 'um desenho sem cruzamentos';

  @override
  String get aboutPractice =>
      'arraste os vértices para desenrolar o mesmo grafo';

  @override
  String get aboutNoCrossings => 'sem cruzamentos';

  @override
  String get aboutCrossingsRemain => 'ainda há cruzamentos';

  @override
  String get aboutSeparateVertices =>
      'separe os vértices e as arestas sobrepostos';

  @override
  String aboutVertex(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'vértice $numberString';
  }

  @override
  String get aboutVertexHint => 'use as teclas de seta para mover este vértice';

  @override
  String get aboutStartPolygon =>
      'ligue os vértices vizinhos ao redor de um polígono';

  @override
  String get aboutKeepEdge => 'mantenha uma aresta que não cruza outra';

  @override
  String get aboutRejectEdge => 'descarte uma aresta que cruza outra';

  @override
  String get aboutGenerationTitle => 'como o jogo constrói grafos planares';

  @override
  String get aboutGenerationStart =>
      'colocamos os vértices nos cantos de um polígono convexo como um quadrado. ligamos os vizinhos pelos lados para obter um desenho sem cruzamentos.';

  @override
  String get aboutGenerationRule =>
      'depois tentamos adicionar diagonais. duas diagonais sem extremidade em comum se cruzam exatamente quando suas extremidades se alternam ao redor do polígono. com essa regra o jogo descarta qualquer diagonal que cruzaria uma aresta já escolhida.';

  @override
  String get aboutPuzzleDescription =>
      'cada aresta adicionada mantém o desenho sem cruzamentos. por isso o grafo final é planar. depois o jogo espalha os vértices sem mudar as arestas. a disposição original continua válida.\n\nos três primeiros níveis começam com um ponto, uma única aresta e um triângulo. todos já têm um desenho sem cruzamentos.';

  @override
  String get aboutImpossibleTitle => 'alguns grafos não são planares';

  @override
  String get aboutImpossibleDescription =>
      'divida seis vértices em dois grupos de três. ligue cada vértice de um grupo a todos os vértices do outro. são nove arestas. o grafo não é planar.';

  @override
  String get aboutWhy => 'demonstração';

  @override
  String get aboutImpossibleProof =>
      'suponha que o grafo possa ser desenhado sem cruzamentos. pela fórmula de euler, esse grafo conexo com seis vértices e nove arestas teria cinco faces contando a externa.\n\ncada aresta pertence a um ciclo e os ciclos alternam entre os dois grupos. cada face precisa de pelo menos quatro lados de aresta e cinco faces precisam de pelo menos vinte. mas as nove arestas só fornecem dezoito lados. isso é uma contradição.';

  @override
  String get goal => 'objetivo';

  @override
  String get goalDescription =>
      'resolva o maior número possível de gráficos todos os dias com o menor número possível de movimentos';

  @override
  String get aboutPuzzleTitle => 'por que todo grafo planar tem solução';

  @override
  String get aboutSolutionDescription =>
      'um desenho planar pode ter arestas curvas. o jogo usa arestas retas. o teorema de fáry diz que todo grafo planar simples e finito também tem um desenho com arestas retas e sem cruzamentos.\n\najuste o tamanho do desenho ao tabuleiro e mova cada vértice para o seu lugar. as mesmas arestas ficam sem cruzamentos e o quebra-cabeça está resolvido.';

  @override
  String get planarGraphDescription =>
      'cada grafo em planaridade é solúvel porque é um grafo planar. Um grafo planar é um grafo que pode ser desenhado em uma superfície plana para que nenhuma aresta se cruze, exceto onde eles se encontram em vértices compartilhados.';

  @override
  String get reportReasonInappropriateDisplayName =>
      'nome de exibição inapropriado';

  @override
  String get reportReasonAbuse => 'abuso ou assédio';

  @override
  String get reportReasonImpersonation => 'falsificação de identidade';

  @override
  String get reportReasonSpam => 'spam ou golpe';

  @override
  String get reportReasonOther => 'outro';

  @override
  String nodesCount(int count) {
    return '$count nós';
  }

  @override
  String movesCount(int count) {
    return '$count movimentos';
  }

  @override
  String scoreValue(int score) {
    return 'pontuação $score';
  }

  @override
  String graphUnsolvedSemantics(int level) {
    return 'grafo $level, não resolvido, jogar';
  }

  @override
  String graphSolvedSemantics(int level, int moves, int score) {
    return 'grafo $level, resolvido em $moves movimentos, pontuação $score, jogar novamente';
  }

  @override
  String graphBlockedSemantics(int level) {
    return 'grafo $level, bloqueado';
  }

  @override
  String graphReplayInProgressSemantics(int level) {
    return 'grafo $level, repetição em andamento, continuar';
  }

  @override
  String get replay => 'jogar novamente';

  @override
  String replayGraphQuestion(int level) {
    return 'jogar novamente o grafo $level';
  }

  @override
  String get replayWarning =>
      'até resolver - a pontuação será reposta para 0 e os grafos seguintes ficarão bloqueados';

  @override
  String get resetAndReplay => 'repor e jogar novamente';

  @override
  String get unableSaveProgress =>
      'não é possível guardar o progresso neste momento';

  @override
  String get saveYourProgress => 'guarde o seu progresso';

  @override
  String get saveProgressDescription =>
      'registe-se gratuitamente para manter os grafos de hoje e as suas conquistas em todos os dispositivos.';

  @override
  String get achievements => 'conquistas';

  @override
  String get achievementFirstStepTitle => 'primeiro passo';

  @override
  String get achievementFirstStepDescription => 'resolva o seu primeiro grafo';

  @override
  String get achievementPracticeTitle => 'prática';

  @override
  String get achievementPracticeDescription => 'resolva 8 grafos';

  @override
  String get achievementPersistenceTitle => 'persistência';

  @override
  String get achievementPersistenceDescription => 'resolva 16 grafos';

  @override
  String get achievementDedicationTitle => 'dedicação';

  @override
  String get achievementDedicationDescription => 'resolva 32 grafos';

  @override
  String get achievementPlanarityTitle => 'planaridade';

  @override
  String get achievementPlanarityDescription => 'resolva 64 grafos';

  @override
  String get achievementEfficientTitle => 'eficiente';

  @override
  String get achievementEfficientDescription =>
      'resolva um grafo com pelo menos 2 movimentos restantes';

  @override
  String get achievementPreciseTitle => 'preciso';

  @override
  String get achievementPreciseDescription =>
      'resolva um grafo com pelo menos 4 movimentos restantes';

  @override
  String get achievementOptimalTitle => 'ótimo';

  @override
  String get achievementOptimalDescription =>
      'resolva um grafo com o máximo possível de movimentos restantes';

  @override
  String get achievementCloseCallTitle => 'por pouco';

  @override
  String get achievementCloseCallDescription =>
      'resolva um grafo sem movimentos restantes';

  @override
  String get achievementSecondAttemptTitle => 'segunda tentativa';

  @override
  String get achievementSecondAttemptDescription =>
      'jogue novamente um grafo resolvido';

  @override
  String get achievementImprovementTitle => 'melhoria';

  @override
  String get achievementImprovementDescription =>
      'supere a sua pontuação anterior ao jogar novamente';

  @override
  String get achievementRedemptionTitle => 'redenção';

  @override
  String get achievementRedemptionDescription =>
      'obtenha uma pontuação superior a zero ao jogar novamente um grafo em que antes obteve 0';

  @override
  String get achievementPerfectedTitle => 'aperfeiçoado';

  @override
  String get achievementPerfectedDescription =>
      'melhore um grafo resolvido até à pontuação máxima possível ao jogar novamente';

  @override
  String get unableLoadProfile =>
      'não é possível carregar o seu perfil neste momento';

  @override
  String get unableShareRightNow => 'não é possível partilhar neste momento';

  @override
  String get restart => 'recomeçar';

  @override
  String get tutorialNodeInstruction =>
      'isto é um vértice arraste-o para qualquer lugar';

  @override
  String get tutorialEdgesInstruction =>
      'os vértices estão ligados por arestas as arestas permanecem ligadas';

  @override
  String get tutorialSolvedInstruction =>
      'um grafo está resolvido quando nenhuma aresta se cruza este já está resolvido';
}
