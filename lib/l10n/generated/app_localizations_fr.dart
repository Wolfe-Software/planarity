// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get themes => 'thèmes';

  @override
  String get shopThemes => 'boutique de thèmes';

  @override
  String get themeDynamic => 'dynamique';

  @override
  String get themeLight => 'clair';

  @override
  String get themeDark => 'sombre';

  @override
  String get themeBlueprint => 'plan technique';

  @override
  String get plusUpgrade => 'passer à planarity+';

  @override
  String get plusStatus => 'statut';

  @override
  String get plusActive => 'actif';

  @override
  String get plusTitle => 'planarity+';

  @override
  String get plusInactive => 'inactif';

  @override
  String get plusCancel => 'résilier planarity+';

  @override
  String plusRenewsOn(String date) {
    return 'renouvellement le $date';
  }

  @override
  String plusAccessEndsOn(String date) {
    return 'fin de l’accès le $date';
  }

  @override
  String get plusBillingIssue =>
      'vérifie tes informations de facturation dans l’app store';

  @override
  String get plusBillingDetails =>
      'consulte les informations de facturation dans l’app store';

  @override
  String get plusManage => 'gérer l’abonnement';

  @override
  String get plusAppStore => 'app store';

  @override
  String get plusIncluded => 'inclus avec planarity+';

  @override
  String get plusAdFree => 'joue sans publicité';

  @override
  String get plusBrowseThemes => 'parcourir tous les thèmes inclus';

  @override
  String get plusAfterCancel => 'si tu résilies';

  @override
  String get plusAfterCancelDescription =>
      'les avantages restent généralement disponibles jusqu’à la fin de la période d’abonnement en cours. ensuite, les thèmes débloqués uniquement avec planarity+ ne sont plus disponibles. les thèmes achetés séparément restent à toi.';

  @override
  String get plusStoreUnavailable => 'abonne-toi à planarity+ dans l’app ios';

  @override
  String get plusManagementUnavailable =>
      'impossible d’ouvrir les paramètres de l’abonnement';

  @override
  String get purchaseRestore => 'restaurer les achats';

  @override
  String get purchaseRestored => 'achats restaurés';

  @override
  String get purchaseNothingToRestore =>
      'aucun achat à restaurer pour ce compte';

  @override
  String get purchaseRestoreFailed =>
      'impossible de restaurer les achats. réessayez.';

  @override
  String get purchaseUnavailable =>
      'les achats sont indisponibles pour le moment.';

  @override
  String get purchaseMonthly => 'mensuel';

  @override
  String get purchaseAnnual => 'annuel';

  @override
  String get purchaseLifetime => 'à vie · achat unique';

  @override
  String get purchaseWebRecurring =>
      'les abonnements se renouvellent automatiquement jusqu’à leur résiliation. gère tes abonnements web dans le portail de facturation.';

  @override
  String get purchaseWebTheme => 'achète un thème une fois et garde-le.';

  @override
  String get purchaseWebMemberTheme =>
      'achète des thèmes au tarif planarity+ et garde-les même sans planarity+.';

  @override
  String purchaseRegularPrice(String price) {
    return 'prix normal : $price';
  }

  @override
  String get purchasePending =>
      'ton achat est en cours de confirmation. reviens dans un instant.';

  @override
  String get purchaseRetry => 'réessayer';

  @override
  String get membershipChecking => 'vérification de l’accès…';

  @override
  String get membershipUnavailable => 'impossible de vérifier l’accès';

  @override
  String get plusWebBillingIssue =>
      'vérifie tes informations de paiement dans le portail de facturation';

  @override
  String get plusWebBillingDetails =>
      'consulte les détails de ton abonnement dans le portail de facturation';

  @override
  String get plusWebPortal => 'portail de facturation web';

  @override
  String get plusWebPortalEmail =>
      'ouvre le lien vers le portail de facturation dans l’e-mail de ton abonnement pour gérer planarity+.';

  @override
  String get blueprintBuy => 'acheter le thème';

  @override
  String get blueprintOwned => 'acheté';

  @override
  String get blueprintIncluded => 'inclus avec planarity+';

  @override
  String get blueprintPurchaseOnIos => 'disponible à l’achat sur iOS';

  @override
  String get themeChristmasTree => 'sapin de Noël';

  @override
  String get themeConstellation => 'constellation';

  @override
  String get themeKnot => 'nœud';

  @override
  String remainingMovesSemantics(int count) {
    return 'coups restants : $count';
  }

  @override
  String get selectedTheme => 'thème sélectionné';

  @override
  String currentTheme(String themeName) {
    return 'thème actuel : $themeName';
  }

  @override
  String get account => 'compte';

  @override
  String get accountSettings => 'paramètres du compte';

  @override
  String get accountDeleted => 'compte supprimé';

  @override
  String get accountExistsSignInInstead => 'le compte existe - connectez-vous';

  @override
  String addedFriend(String friendName) {
    return '$friendName ajouté';
  }

  @override
  String addFriendQuestion(String inviterName) {
    return 'ajouter $inviterName à votre liste d’amis ?';
  }

  @override
  String get addFriend => 'ajouter un ami';

  @override
  String get alreadySignedUp => 'déjà inscrit ?';

  @override
  String get anonymousPlayer => 'joueur anonyme';

  @override
  String get appleSignInUnavailablePlatform =>
      'la connexion Apple n\'est pas disponible sur cette plateforme';

  @override
  String get appleSignInUnavailableRightNow =>
      'la connexion Apple n\'est pas disponible pour le moment';

  @override
  String get authConfigurationInvalid =>
      'la configuration d\'authentification n\'est pas valide pour cette application';

  @override
  String get authConfigurationMissing =>
      'la configuration d\'authentification est manquante';

  @override
  String get back => 'retour';

  @override
  String get cancel => 'annuler';

  @override
  String get continueLabel => 'continuer';

  @override
  String continueWithScore(int totalScore) {
    return 'continuer - $totalScore';
  }

  @override
  String get continueWithApple => 'continuer avec Apple';

  @override
  String get continueWithGoogle => 'continuer avec Google';

  @override
  String get copyInviteLink => 'copier le lien d\'invitation';

  @override
  String get copyrightNateWolfe => '© nate wolfe';

  @override
  String get createAccountSubtitle =>
      'créez un compte avec votre email et votre mot de passe.';

  @override
  String get dailyGraphPuzzle => 'casse-tête graphique quotidien';

  @override
  String levelSubtitleUntangleMoves(int moveCount) {
    return 'démêle le graphe en $moveCount coups';
  }

  @override
  String get levelSubtitleNoCrossings => 'supprime tous les croisements';

  @override
  String get levelSubtitleKeepStreak => 'continue sur ta lancée';

  @override
  String get levelSubtitlePerfectSolve => 'vise une résolution parfaite';

  @override
  String get dailyScore => 'score du jour';

  @override
  String get decline => 'déclin';

  @override
  String get deleteAccount => 'supprimer le compte';

  @override
  String get details => 'détails';

  @override
  String get detailsTooLong =>
      'les détails doivent comporter 1 000 caractères ou moins';

  @override
  String get displayName => 'nom d\'affichage';

  @override
  String get downloadOnAppStore => 'télécharger sur l\'App Store';

  @override
  String get androidTesterBannerTitle => 'planarity arrive sur android';

  @override
  String get androidTesterBannerBody =>
      'aide-nous en testant l’appli en avant-première';

  @override
  String get androidTesterBannerJoin => 'participer';

  @override
  String get email => 'e-mail';

  @override
  String get enterEmailAndPassword => 'entrez l\'email et le mot de passe';

  @override
  String get enterEmailFirst => 'entrez d\'abord votre email';

  @override
  String get enterValidEmail => 'entrez un email valide';

  @override
  String failedNodes(int nodeCount) {
    return 'graphe $nodeCount échoué';
  }

  @override
  String get friendInvite => 'invitation d\'un ami';

  @override
  String get friends => 'amis';

  @override
  String get global => 'mondial';

  @override
  String get globalSnapshot => 'instantané global';

  @override
  String get globalTopScore => 'meilleur score mondial';

  @override
  String get googleSignInUnavailablePlatform =>
      'La connexion Google n\'est pas disponible sur cette plateforme';

  @override
  String get googleSignInNotConfigured =>
      'La connexion Google n\'est pas configurée pour cette application';

  @override
  String get googleSignInNotConfiguredIos =>
      'La connexion Google n\'est pas configurée pour cette application iOS';

  @override
  String get home => 'accueil';

  @override
  String get hideUserName => 'masquer le nom d\'utilisateur';

  @override
  String get ifEmailExistsResetLink =>
      'si cet e-mail existe, nous avons envoyé un lien de réinitialisation';

  @override
  String get invalidEmailOrPassword => 'email ou mot de passe invalide';

  @override
  String get invalidNameTrySomethingElse =>
      'nom invalide - essayez autre chose';

  @override
  String get invite => 'inviter';

  @override
  String get inviteLinkCopied => 'lien d\'invitation copié';

  @override
  String get leaderboard => 'classement';

  @override
  String get lifetimeScore => 'score à vie';

  @override
  String lifetimeScoreValue(int score) {
    return 'score total $score';
  }

  @override
  String get locked => 'fermé';

  @override
  String get macosKeychainNotConfigured =>
      'L\'accès au trousseau Macos n\'est pas configuré';

  @override
  String get moreOptions => 'plus d\'options';

  @override
  String get networkErrorCheckConnection =>
      'erreur réseau - vérifiez votre connexion';

  @override
  String get newHere => 'nouveau ici ?';

  @override
  String get noFriendsYet => 'tu n\'as pas encore ajouté d\'amis';

  @override
  String get noFriendsLeaderboard =>
      'vous n\'avez pas encore ajouté d\'amis - ouvrez votre profil pour inviter quelqu\'un';

  @override
  String get noGlobalScoresYet => 'aucun score mondial pour le moment';

  @override
  String get originalByJohnTantalo => 'original de John Tantalo';

  @override
  String get password => 'mot de passe';

  @override
  String get passwordMinLength =>
      'le mot de passe doit contenir au moins 6 caractères';

  @override
  String get passwordTooWeak => 'le mot de passe est trop faible';

  @override
  String get planarity => 'planarity';

  @override
  String get privacyOptions => 'options de confidentialité';

  @override
  String get rankingUpdate => 'mise à jour du classement';

  @override
  String rankingGlobalResult(int globalRank, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'vous avez terminé #$globalRank au classement mondial le $dateString';
  }

  @override
  String rankingFriendsAndGlobalResult(
    int friendRank,
    int globalRank,
    DateTime date,
  ) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'vous avez terminé #$friendRank parmi vos amis et #$globalRank au classement mondial le $dateString';
  }

  @override
  String get planarGraphWikipedia => 'wikipedia : graphe planaire';

  @override
  String get pressAgainToDelete => 'appuyez à nouveau pour supprimer';

  @override
  String get profileTileOrder => 'friends account plus achievements themes';

  @override
  String get profile => 'profil';

  @override
  String get profileSubtitle =>
      'mettre à jour la façon dont votre nom apparaît dans votre profil';

  @override
  String get reason => 'raison';

  @override
  String get remove => 'supprimer';

  @override
  String removeFriendQuestion(String displayName) {
    return 'retirer $displayName de votre liste d’amis ?';
  }

  @override
  String get removeFriend => 'supprimer un ami';

  @override
  String get reportPlayer => 'rapporter le joueur';

  @override
  String get reportSubmitted => 'rapport soumis';

  @override
  String get reportSubmittedUnableRemoveFriend =>
      'rapport soumis - impossible de supprimer un ami';

  @override
  String get resetPassword => 'réinitialiser le mot de passe';

  @override
  String get share => 'partager';

  @override
  String get shareInvitePrompt =>
      'partagez ce QR code ou ce lien pour inviter un ami';

  @override
  String get shareUnavailableBuild =>
      'le partage n\'est pas disponible sur cette version';

  @override
  String get signIn => 'se connecter';

  @override
  String get signInAgainBeforeDeleting =>
      'reconnectez-vous avant de supprimer votre compte';

  @override
  String get signInMethodNotEnabled =>
      'cette méthode de connexion n\'est pas activée';

  @override
  String get signInSubtitle =>
      'connectez-vous avec votre email et votre mot de passe';

  @override
  String get signOut => 'se déconnecter';

  @override
  String get guestRankTitle => 'découvre ton classement';

  @override
  String get guestRankDescription =>
      'crée un compte gratuit pour te mesurer à des joueurs du monde entier';

  @override
  String get signUp => 's\'inscrire';

  @override
  String get signUpToCompete => ' rivaliser avec tes amis';

  @override
  String solvedNodes(int nodeCount) {
    return 'graphe $nodeCount résolu';
  }

  @override
  String get start => 'commencer';

  @override
  String get submit => 'envoyer';

  @override
  String get thisPlayer => 'ce joueur';

  @override
  String get tooManyAttempts => 'trop de tentatives - réessayez plus tard';

  @override
  String get unableAuthenticateRightNow =>
      'impossible de s\'authentifier pour le moment';

  @override
  String get unableCreateAccountRightNow =>
      'impossible de créer un compte pour le moment';

  @override
  String get unableCreateProfileRightNow =>
      'impossible de créer votre profil pour le moment';

  @override
  String get unableDeleteAccountRightNow =>
      'impossible de supprimer votre compte pour le moment';

  @override
  String get unableDeleteProfileRightNow =>
      'impossible de supprimer votre profil pour le moment';

  @override
  String get unableLoadFriendsLeaderboard =>
      'impossible de charger le classement des amis pour le moment';

  @override
  String get unableLoadGlobalLeaderboard =>
      'impossible de charger le classement mondial pour le moment';

  @override
  String get unableSendResetEmailRightNow =>
      'impossible d\'envoyer un e-mail de réinitialisation pour le moment';

  @override
  String get unableSubmitReportRightNow =>
      'impossible de soumettre le rapport pour le moment';

  @override
  String get unableUpdateHiddenNames =>
      'impossible de mettre à jour les noms cachés';

  @override
  String get unableCreateAccountNoUser =>
      'impossible de créer un compte pour le moment';

  @override
  String get unhideUserName => 'afficher le nom d\'utilisateur';

  @override
  String get you => 'toi';

  @override
  String get youAndYourFriends => 'toi et tes amis';

  @override
  String get youAlreadyReportedPlayer => 'tu as déjà signalé ce joueur';

  @override
  String get youCantAddYourself => 'tu ne peux pas t\'ajouter';

  @override
  String get yourGlobalPosition => 'votre position globale';

  @override
  String get yourNewFriend => 'ton nouvel ami';

  @override
  String get friendAlreadyInList => 'cet ami est déjà dans votre liste';

  @override
  String get friendInviteNoLongerValid =>
      'cette invitation d\'ami n\'est plus valide';

  @override
  String get about => 'à propos';

  @override
  String get aboutPlanarityTitle => 'la planarité';

  @override
  String get aboutDefinitions => 'définitions';

  @override
  String get aboutGraphTerm => 'graphe';

  @override
  String get aboutGraphDefinition =>
      'un ensemble de sommets accompagné d’un ensemble d’arêtes entre eux';

  @override
  String get aboutVertexTerm => 'sommet';

  @override
  String get aboutVertexDefinition =>
      'un des objets que l’on choisit de représenter par un point';

  @override
  String get aboutEdgeTerm => 'arête';

  @override
  String get aboutEdgeDefinition =>
      'une paire non ordonnée de sommets distincts que l’on choisit de représenter par un segment de droite';

  @override
  String get aboutPlanarityTerm => 'planarité';

  @override
  String get aboutPlanarityDefinition =>
      'la possibilité de dessiner un graphe dans le plan avec chaque sommet en un point distinct et des arêtes qui se rencontrent seulement à leurs extrémités communes et ne passent par aucun autre sommet';

  @override
  String get aboutSharedVertex => 'extrémité commune';

  @override
  String get aboutCrossing => 'croisement d’arêtes';

  @override
  String get aboutPlanarTitle => 'un cycle est planaire';

  @override
  String get aboutPlanarDescription =>
      'un cycle suit au moins trois arêtes et revient au premier sommet sans repasser par un autre sommet. place ses sommets dans l’ordre autour d’un polygone et dessine les arêtes sur les côtés. aucune arête ne se croise. le carré l’illustre pour quatre sommets.';

  @override
  String get aboutSquare => 'un dessin sans croisement';

  @override
  String get aboutPractice => 'déplace les sommets pour démêler le même graphe';

  @override
  String get aboutNoCrossings => 'aucun croisement';

  @override
  String get aboutCrossingsRemain => 'il reste des croisements';

  @override
  String get aboutSeparateVertices =>
      'sépare les sommets et les arêtes qui se chevauchent';

  @override
  String aboutVertex(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'sommet $numberString';
  }

  @override
  String get aboutVertexHint =>
      'utilise les touches fléchées pour déplacer ce sommet';

  @override
  String get aboutStartPolygon =>
      'relie les sommets voisins autour d’un polygone';

  @override
  String get aboutKeepEdge =>
      'garde une arête si elle n’en croise aucune autre';

  @override
  String get aboutRejectEdge => 'écarte une arête si elle en croise une autre';

  @override
  String get aboutGenerationTitle =>
      'comment le jeu construit des graphes planaires';

  @override
  String get aboutGenerationStart =>
      'on place les sommets aux coins d’un polygone convexe comme un carré. on relie les voisins le long des côtés pour obtenir un dessin sans croisement.';

  @override
  String get aboutGenerationRule =>
      'on essaie ensuite d’ajouter des diagonales. deux diagonales sans extrémité commune se croisent exactement quand leurs extrémités alternent autour du polygone. avec cette règle le jeu écarte toute diagonale qui croiserait une arête déjà retenue.';

  @override
  String get aboutPuzzleDescription =>
      'chaque arête ajoutée laisse le dessin sans croisement. le graphe final est donc planaire. le jeu disperse ensuite les sommets sans modifier les arêtes. la disposition de départ reste valable.\n\nles trois premiers niveaux commencent par un point, une seule arête et un triangle. tous trois ont déjà un dessin sans croisement.';

  @override
  String get aboutImpossibleTitle => 'certains graphes ne sont pas planaires';

  @override
  String get aboutImpossibleDescription =>
      'sépare six sommets en deux groupes de trois. relie chaque sommet d’un groupe à chacun des sommets de l’autre. on obtient neuf arêtes. ce graphe n’est pas planaire.';

  @override
  String get aboutWhy => 'démonstration';

  @override
  String get aboutImpossibleProof =>
      'supposons qu’on puisse dessiner ce graphe sans croisement. selon la formule d’euler, ce graphe connexe à six sommets et neuf arêtes aurait cinq faces en comptant l’extérieur.\n\nchaque arête appartient à un cycle et les cycles alternent entre les groupes. chaque face exige donc au moins quatre côtés d’arête et cinq faces en exigent au moins vingt. or les neuf arêtes ne fournissent que dix-huit côtés. c’est une contradiction.';

  @override
  String get goal => 'but';

  @override
  String get goalDescription =>
      'résolvez autant de graphiques que possible chaque jour avec le moins de mouvements possible';

  @override
  String get aboutPuzzleTitle => 'pourquoi tout graphe planaire a une solution';

  @override
  String get aboutSolutionDescription =>
      'un dessin planaire peut avoir des arêtes courbes. le jeu utilise des arêtes droites. le théorème de fáry dit que tout graphe planaire simple et fini admet aussi un dessin avec des arêtes droites et sans croisement.\n\nadapte la taille du dessin au plateau et déplace chaque sommet à sa place. les mêmes arêtes ne se croisent plus et le puzzle est résolu.';

  @override
  String get planarGraphDescription =>
      'chaque graphe en planarité peut être résolu car c\'est un graphe planaire. un graphe planaire est un graphe qui peut être dessiné sur une surface plane de manière à ce qu\'aucune arête ne se croise, sauf là où elles se rencontrent aux sommets partagés.';

  @override
  String get reportReasonInappropriateDisplayName => 'nom affiché inapproprié';

  @override
  String get reportReasonAbuse => 'abus ou harcèlement';

  @override
  String get reportReasonImpersonation => 'usurpation d’identité';

  @override
  String get reportReasonSpam => 'spam ou arnaque';

  @override
  String get reportReasonOther => 'autre';

  @override
  String nodesCount(int count) {
    return '$count nœuds';
  }

  @override
  String movesCount(int count) {
    return '$count coups';
  }

  @override
  String scoreValue(int score) {
    return 'score $score';
  }

  @override
  String graphUnsolvedSemantics(int level) {
    return 'graphe $level, non résolu, jouer';
  }

  @override
  String graphSolvedSemantics(int level, int moves, int score) {
    return 'graphe $level, résolu en $moves coups, score $score, rejouer';
  }

  @override
  String graphBlockedSemantics(int level) {
    return 'graphe $level, bloqué';
  }

  @override
  String graphReplayInProgressSemantics(int level) {
    return 'graphe $level, nouvelle tentative en cours, continuer';
  }

  @override
  String get replay => 'rejouer';

  @override
  String replayGraphQuestion(int level) {
    return 'rejouer le graphe $level';
  }

  @override
  String get replayWarning =>
      'jusqu\'à résolution - le score sera remis à 0 et les graphes suivants seront verrouillés';

  @override
  String get resetAndReplay => 'réinitialiser et rejouer';

  @override
  String get unableSaveProgress =>
      'impossible d\'enregistrer la progression pour le moment';

  @override
  String get saveYourProgress => 'enregistre ta progression';

  @override
  String get saveProgressDescription =>
      'inscris-toi gratuitement pour conserver les graphes du jour et tes succès sur tous tes appareils.';

  @override
  String get achievements => 'succès';

  @override
  String get achievementFirstStepTitle => 'premier pas';

  @override
  String get achievementFirstStepDescription => 'résous ton premier graphe';

  @override
  String get achievementPracticeTitle => 'entraînement';

  @override
  String get achievementPracticeDescription => 'résous 8 graphes';

  @override
  String get achievementPersistenceTitle => 'persévérance';

  @override
  String get achievementPersistenceDescription => 'résous 16 graphes';

  @override
  String get achievementDedicationTitle => 'dévouement';

  @override
  String get achievementDedicationDescription => 'résous 32 graphes';

  @override
  String get achievementPlanarityTitle => 'planarité';

  @override
  String get achievementPlanarityDescription => 'résous 64 graphes';

  @override
  String get achievementEfficientTitle => 'efficace';

  @override
  String get achievementEfficientDescription =>
      'résous un graphe avec au moins 2 coups restants';

  @override
  String get achievementPreciseTitle => 'précis';

  @override
  String get achievementPreciseDescription =>
      'résous un graphe avec au moins 4 coups restants';

  @override
  String get achievementOptimalTitle => 'optimal';

  @override
  String get achievementOptimalDescription =>
      'résous un graphe avec le maximum de coups restants possible';

  @override
  String get achievementCloseCallTitle => 'de justesse';

  @override
  String get achievementCloseCallDescription =>
      'résous un graphe sans aucun coup restant';

  @override
  String get achievementSecondAttemptTitle => 'deuxième essai';

  @override
  String get achievementSecondAttemptDescription => 'rejoue un graphe résolu';

  @override
  String get achievementImprovementTitle => 'progression';

  @override
  String get achievementImprovementDescription =>
      'bats ton score précédent en rejouant';

  @override
  String get achievementRedemptionTitle => 'rédemption';

  @override
  String get achievementRedemptionDescription =>
      'obtiens un score supérieur à zéro en rejouant un graphe précédemment noté 0';

  @override
  String get achievementPerfectedTitle => 'perfectionné';

  @override
  String get achievementPerfectedDescription =>
      'améliore un graphe résolu jusqu\'à son score maximal possible en rejouant';

  @override
  String get unableLoadProfile =>
      'impossible de charger ton profil pour le moment';

  @override
  String get unableShareRightNow => 'impossible de partager pour le moment';

  @override
  String get restart => 'recommencer';

  @override
  String get tutorialNodeInstruction =>
      'ceci est un sommet déplace-le où tu veux';

  @override
  String get tutorialEdgesInstruction =>
      'les sommets sont reliés par des arêtes les arêtes restent attachées';

  @override
  String get tutorialSolvedInstruction =>
      'un graphe est résolu quand les arêtes ne se croisent pas celui-ci est déjà résolu';
}
