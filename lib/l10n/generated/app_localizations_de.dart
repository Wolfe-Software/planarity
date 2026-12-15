// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get themes => 'Designs';

  @override
  String get shopThemes => 'Design-Shop';

  @override
  String get themeDynamic => 'dynamisch';

  @override
  String get themeLight => 'hell';

  @override
  String get themeDark => 'dunkel';

  @override
  String get themeBlueprint => 'blaupause';

  @override
  String get plusUpgrade => 'auf planarity+ upgraden';

  @override
  String get plusStatus => 'status';

  @override
  String get plusActive => 'aktiv';

  @override
  String get plusTitle => 'planarity+';

  @override
  String get plusInactive => 'inaktiv';

  @override
  String get plusCancel => 'planarity+ kündigen';

  @override
  String plusRenewsOn(String date) {
    return 'verlängert sich am $date';
  }

  @override
  String plusAccessEndsOn(String date) {
    return 'zugang endet am $date';
  }

  @override
  String get plusBillingIssue => 'prüfe deine zahlungsdaten im app store';

  @override
  String get plusBillingDetails => 'zahlungsdetails findest du im app store';

  @override
  String get plusManage => 'abo verwalten';

  @override
  String get plusAppStore => 'app store';

  @override
  String get plusIncluded => 'in planarity+ enthalten';

  @override
  String get plusAdFree => 'spielen ohne werbung';

  @override
  String get plusBrowseThemes => 'alle enthaltenen themes ansehen';

  @override
  String get plusAfterCancel => 'wenn du kündigst';

  @override
  String get plusAfterCancelDescription =>
      'die vorteile bleiben normalerweise bis zum ende des aktuellen abozeitraums verfügbar. danach kannst du themes, die du nur über planarity+ freigeschaltet hast, nicht mehr verwenden. separat gekaufte themes gehören dir weiterhin.';

  @override
  String get plusStoreUnavailable => 'abonniere planarity+ in der ios-app';

  @override
  String get plusManagementUnavailable =>
      'abo-einstellungen konnten nicht geöffnet werden';

  @override
  String get purchaseRestore => 'Käufe wiederherstellen';

  @override
  String get purchaseRestored => 'Käufe wiederhergestellt';

  @override
  String get purchaseNothingToRestore =>
      'keine Käufe für dieses Konto zum Wiederherstellen';

  @override
  String get purchaseRestoreFailed =>
      'Käufe konnten nicht wiederhergestellt werden. versuche es erneut.';

  @override
  String get purchaseUnavailable => 'Käufe sind momentan nicht verfügbar.';

  @override
  String get purchaseMonthly => 'monatlich';

  @override
  String get purchaseAnnual => 'jährlich';

  @override
  String get purchaseLifetime => 'lebenslang · einmaliger Kauf';

  @override
  String get purchaseWebRecurring =>
      'Abos verlängern sich automatisch, bis du sie kündigst. Verwalte Web-Abos im Abrechnungsportal.';

  @override
  String get purchaseWebTheme => 'Kaufe ein Design einmal und behalte es.';

  @override
  String get purchaseWebMemberTheme =>
      'Kaufe Designs zum planarity+-Preis und behalte sie auch ohne planarity+.';

  @override
  String purchaseRegularPrice(String price) {
    return 'regulärer Preis: $price';
  }

  @override
  String get purchasePending =>
      'Dein Kauf wird bestätigt. Schau gleich noch einmal nach.';

  @override
  String get purchaseRetry => 'erneut versuchen';

  @override
  String get membershipChecking => 'Zugriff wird geprüft …';

  @override
  String get membershipUnavailable => 'Zugriff konnte nicht geprüft werden';

  @override
  String get plusWebBillingIssue =>
      'Prüfe deine Zahlungsdaten im Abrechnungsportal';

  @override
  String get plusWebBillingDetails =>
      'Details zu deinem Abo findest du im Abrechnungsportal';

  @override
  String get plusWebPortal => 'Web-Abrechnungsportal';

  @override
  String get plusWebPortalEmail =>
      'Öffne das Abrechnungsportal über den Link in deiner Abo-E-Mail, um dein planarity+-Abo zu verwalten.';

  @override
  String get blueprintBuy => 'Design kaufen';

  @override
  String get blueprintOwned => 'gekauft';

  @override
  String get blueprintIncluded => 'in planarity+ enthalten';

  @override
  String get blueprintPurchaseOnIos => 'auf iOS erhältlich';

  @override
  String get themeChristmasTree => 'weihnachtsbaum';

  @override
  String get themeConstellation => 'sternbild';

  @override
  String get themeKnot => 'knoten';

  @override
  String remainingMovesSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count züge übrig',
      one: '1 zug übrig',
    );
    return '$_temp0';
  }

  @override
  String get selectedTheme => 'ausgewähltes Design';

  @override
  String currentTheme(String themeName) {
    return 'aktuelles Design: $themeName';
  }

  @override
  String get account => 'konto';

  @override
  String get accountSettings => 'kontoeinstellungen';

  @override
  String get accountDeleted => 'konto gelöscht';

  @override
  String get accountExistsSignInInstead => 'konto existiert - bitte anmelden';

  @override
  String addedFriend(String friendName) {
    return '$friendName hinzugefügt';
  }

  @override
  String addFriendQuestion(String inviterName) {
    return '$inviterName zur freundesliste hinzufügen?';
  }

  @override
  String get addFriend => 'freund hinzufügen';

  @override
  String get alreadySignedUp => 'schon registriert?';

  @override
  String get anonymousPlayer => 'anonymer spieler';

  @override
  String get appleSignInUnavailablePlatform =>
      'Die Apple-Anmeldung ist auf dieser Plattform nicht verfügbar';

  @override
  String get appleSignInUnavailableRightNow =>
      'Die Apple-Anmeldung ist derzeit nicht verfügbar';

  @override
  String get authConfigurationInvalid =>
      'Die Authentifizierungskonfiguration ist für diese App ungültig';

  @override
  String get authConfigurationMissing =>
      'Authentifizierungskonfiguration fehlt';

  @override
  String get back => 'zurück';

  @override
  String get cancel => 'abbrechen';

  @override
  String get continueLabel => 'weiter';

  @override
  String continueWithScore(int totalScore) {
    return 'weiter - $totalScore';
  }

  @override
  String get continueWithApple => 'weiter mit Apple';

  @override
  String get continueWithGoogle => 'weiter mit Google';

  @override
  String get copyInviteLink => 'Einladungslink kopieren';

  @override
  String get copyrightNateWolfe => '© nate wolfe';

  @override
  String get createAccountSubtitle =>
      'Erstellen Sie ein Konto mit Ihrer E-Mail-Adresse und Ihrem Passwort.';

  @override
  String get dailyGraphPuzzle => 'tägliches graphenrätsel';

  @override
  String levelSubtitleUntangleMoves(int moveCount) {
    return 'entwirre den graphen in $moveCount zügen';
  }

  @override
  String get levelSubtitleNoCrossings => 'entferne alle kreuzungen';

  @override
  String get levelSubtitleKeepStreak => 'halte die serie am laufen';

  @override
  String get levelSubtitlePerfectSolve => 'jage eine perfekte lösung';

  @override
  String get dailyScore => 'tagesscore';

  @override
  String get decline => 'Abfall';

  @override
  String get deleteAccount => 'konto löschen';

  @override
  String get details => 'Details';

  @override
  String get detailsTooLong => 'Details dürfen maximal 1000 Zeichen lang sein';

  @override
  String get displayName => 'Anzeigename';

  @override
  String get downloadOnAppStore => 'im App Store laden';

  @override
  String get androidTesterBannerTitle => 'planarity kommt für android';

  @override
  String get androidTesterBannerBody =>
      'hilf uns, indem du die App vorab testest';

  @override
  String get androidTesterBannerJoin => 'mitmachen';

  @override
  String get email => 'e-mail';

  @override
  String get enterEmailAndPassword => 'Geben Sie E-Mail und Passwort ein';

  @override
  String get enterEmailFirst => 'Geben Sie zuerst Ihre E-Mail-Adresse ein';

  @override
  String get enterValidEmail => 'Geben Sie eine gültige E-Mail-Adresse ein';

  @override
  String failedNodes(int nodeCount) {
    return 'graph $nodeCount fehlgeschlagen';
  }

  @override
  String get friendInvite => 'Freund einladen';

  @override
  String get friends => 'freunde';

  @override
  String get global => 'global';

  @override
  String get globalSnapshot => 'globale Momentaufnahme';

  @override
  String get globalTopScore => 'weltweite Bestnote';

  @override
  String get googleSignInUnavailablePlatform =>
      'Die Google-Anmeldung ist auf dieser Plattform nicht verfügbar';

  @override
  String get googleSignInNotConfigured =>
      'Die Google-Anmeldung ist für diese App nicht konfiguriert';

  @override
  String get googleSignInNotConfiguredIos =>
      'Die Google-Anmeldung ist für diese iOS-App nicht konfiguriert';

  @override
  String get home => 'startseite';

  @override
  String get hideUserName => 'Benutzernamen ausblenden';

  @override
  String get ifEmailExistsResetLink =>
      'Wenn diese E-Mail existiert, haben wir einen Link zum Zurücksetzen gesendet';

  @override
  String get invalidEmailOrPassword =>
      'Ungültige E-Mail-Adresse oder ungültiges Passwort';

  @override
  String get invalidNameTrySomethingElse =>
      'Ungültiger Name – versuchen Sie es mit etwas anderem';

  @override
  String get invite => 'einladen';

  @override
  String get inviteLinkCopied => 'Einladungslink kopiert';

  @override
  String get leaderboard => 'rangliste';

  @override
  String get lifetimeScore => 'Lifetime-Score';

  @override
  String lifetimeScoreValue(int score) {
    return 'gesamtpunktzahl $score';
  }

  @override
  String get locked => 'gesperrt';

  @override
  String get macosKeychainNotConfigured =>
      'Der Zugriff auf den macOS-Schlüsselbund ist nicht konfiguriert';

  @override
  String get moreOptions => 'mehr Optionen';

  @override
  String get networkErrorCheckConnection =>
      'Netzwerkfehler – überprüfen Sie Ihre Verbindung';

  @override
  String get newHere => 'Neu hier?';

  @override
  String get noFriendsYet => 'Du hast noch keine Freunde hinzugefügt';

  @override
  String get noFriendsLeaderboard =>
      'Sie haben noch keine Freunde hinzugefügt – öffnen Sie Ihr Profil, um jemanden einzuladen';

  @override
  String get noGlobalScoresYet => 'noch keine globalen scores';

  @override
  String get originalByJohnTantalo => 'Original von John Tantalo';

  @override
  String get password => 'passwort';

  @override
  String get passwordMinLength =>
      'Das Passwort muss mindestens 6 Zeichen lang sein';

  @override
  String get passwordTooWeak => 'Passwort ist zu schwach';

  @override
  String get planarity => 'planarity';

  @override
  String get privacyOptions => 'Datenschutzoptionen';

  @override
  String get rankingUpdate => 'ranglisten-update';

  @override
  String rankingGlobalResult(int globalRank, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'du hast am $dateString weltweit platz #$globalRank erreicht';
  }

  @override
  String rankingFriendsAndGlobalResult(
    int friendRank,
    int globalRank,
    DateTime date,
  ) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'du hast am $dateString unter freunden platz #$friendRank und weltweit platz #$globalRank erreicht';
  }

  @override
  String get planarGraphWikipedia => 'Wikipedia: Planarer Graph';

  @override
  String get pressAgainToDelete => 'Zum Löschen erneut drücken';

  @override
  String get profileTileOrder => 'themes achievements friends account plus';

  @override
  String get profile => 'profil';

  @override
  String get profileSubtitle =>
      'Aktualisieren Sie die Darstellung Ihres Namens in Ihrem Profil';

  @override
  String get reason => 'Grund';

  @override
  String get remove => 'entfernen';

  @override
  String removeFriendQuestion(String displayName) {
    return '$displayName aus deiner freundesliste entfernen?';
  }

  @override
  String get removeFriend => 'Freund entfernen';

  @override
  String get reportPlayer => 'Spieler melden';

  @override
  String get reportSubmitted => 'Bericht vorgelegt';

  @override
  String get reportSubmittedUnableRemoveFriend =>
      'Bericht eingereicht – Freund konnte nicht entfernt werden';

  @override
  String get resetPassword => 'Passwort zurücksetzen';

  @override
  String get share => 'teilen';

  @override
  String get shareInvitePrompt =>
      'Teilen Sie diesen QR-Code oder Link, um einen Freund einzuladen';

  @override
  String get shareUnavailableBuild =>
      'Die Freigabe ist für diesen Build nicht verfügbar';

  @override
  String get signIn => 'anmelden';

  @override
  String get signInAgainBeforeDeleting =>
      'Melden Sie sich erneut an, bevor Sie Ihr Konto löschen';

  @override
  String get signInMethodNotEnabled =>
      'Diese Anmeldemethode ist nicht aktiviert';

  @override
  String get signInSubtitle =>
      'Melden Sie sich mit Ihrer E-Mail-Adresse und Ihrem Passwort an';

  @override
  String get signOut => 'abmelden';

  @override
  String get guestRankTitle => 'sieh deinen rang';

  @override
  String get guestRankDescription =>
      'erstelle ein kostenloses konto und tritt gegen spieler aus aller welt an';

  @override
  String get signUp => 'registrieren';

  @override
  String get signUpToCompete => ' um mit deinen Freunden zu konkurrieren';

  @override
  String solvedNodes(int nodeCount) {
    return 'graph $nodeCount gelöst';
  }

  @override
  String get start => 'starten';

  @override
  String get submit => 'senden';

  @override
  String get thisPlayer => 'dieser Spieler';

  @override
  String get tooManyAttempts =>
      'Zu viele Versuche – versuchen Sie es später noch einmal';

  @override
  String get unableAuthenticateRightNow =>
      'Die Authentifizierung ist derzeit nicht möglich';

  @override
  String get unableCreateAccountRightNow =>
      'Ich kann derzeit kein Konto erstellen';

  @override
  String get unableCreateProfileRightNow =>
      'Ihr Profil kann derzeit nicht erstellt werden';

  @override
  String get unableDeleteAccountRightNow =>
      'Ihr Konto kann derzeit nicht gelöscht werden';

  @override
  String get unableDeleteProfileRightNow =>
      'Ihr Profil kann derzeit nicht gelöscht werden';

  @override
  String get unableLoadFriendsLeaderboard =>
      'Die Bestenliste der Freunde kann derzeit nicht geladen werden';

  @override
  String get unableLoadGlobalLeaderboard =>
      'Die globale Bestenliste kann derzeit nicht geladen werden';

  @override
  String get unableSendResetEmailRightNow =>
      'Es ist momentan nicht möglich, eine E-Mail zum Zurücksetzen zu senden';

  @override
  String get unableSubmitReportRightNow =>
      'Der Bericht kann derzeit nicht eingereicht werden';

  @override
  String get unableUpdateHiddenNames =>
      'Ausgeblendete Namen können nicht aktualisiert werden';

  @override
  String get unableCreateAccountNoUser =>
      'Ich kann derzeit kein Konto erstellen';

  @override
  String get unhideUserName => 'Benutzernamen einblenden';

  @override
  String get you => 'Du';

  @override
  String get youAndYourFriends => 'Du und deine Freunde';

  @override
  String get youAlreadyReportedPlayer =>
      'Du hast diesen Spieler bereits gemeldet';

  @override
  String get youCantAddYourself => 'Du kannst dich nicht selbst hinzufügen';

  @override
  String get yourGlobalPosition => 'Ihre globale Position';

  @override
  String get yourNewFriend => 'Dein neuer Freund';

  @override
  String get friendAlreadyInList => 'Dieser Freund ist bereits in Ihrer Liste';

  @override
  String get friendInviteNoLongerValid =>
      'Diese Freundschaftseinladung ist nicht mehr gültig';

  @override
  String get about => 'um';

  @override
  String get aboutPlanarityTitle => 'was ist planarität';

  @override
  String get aboutDefinitions => 'definitionen';

  @override
  String get aboutGraphTerm => 'graph';

  @override
  String get aboutGraphDefinition =>
      'eine menge von knoten zusammen mit einer menge von kanten zwischen ihnen';

  @override
  String get aboutVertexTerm => 'knoten';

  @override
  String get aboutVertexDefinition =>
      'eines der objekte die wir als punkt darstellen';

  @override
  String get aboutEdgeTerm => 'kante';

  @override
  String get aboutEdgeDefinition =>
      'ein ungeordnetes Paar aus zwei verschiedenen Knoten, das wir als Strecke darstellen';

  @override
  String get aboutPlanarityTerm => 'planarität';

  @override
  String get aboutPlanarityDefinition =>
      'die möglichkeit, einen graphen in der ebene zu zeichnen, sodass jeder knoten einen eigenen punkt hat und sich kanten nur an gemeinsamen endpunkten treffen und durch keinen anderen knoten laufen';

  @override
  String get aboutSharedVertex => 'gemeinsamer endpunkt';

  @override
  String get aboutCrossing => 'kantenkreuzung';

  @override
  String get aboutPlanarTitle => 'ein kreis ist planar';

  @override
  String get aboutPlanarDescription =>
      'ein kreis führt über mindestens drei kanten zurück zum ersten knoten, ohne einen anderen knoten zu wiederholen. ordne seine knoten der reihe nach um ein vieleck an und zeichne die kanten entlang der seiten. keine kante kreuzt eine andere. das quadrat zeigt das für vier knoten.';

  @override
  String get aboutSquare => 'eine zeichnung ohne kreuzungen';

  @override
  String get aboutPractice =>
      'ziehe die knoten, um denselben graphen zu entwirren';

  @override
  String get aboutNoCrossings => 'keine kreuzungen';

  @override
  String get aboutCrossingsRemain => 'es gibt noch kreuzungen';

  @override
  String get aboutSeparateVertices => 'trenne überlappende knoten und kanten';

  @override
  String aboutVertex(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'knoten $numberString';
  }

  @override
  String get aboutVertexHint => 'verschiebe diesen knoten mit den pfeiltasten';

  @override
  String get aboutStartPolygon =>
      'verbinde benachbarte knoten entlang eines vielecks';

  @override
  String get aboutKeepEdge => 'behalte eine kante ohne kreuzung';

  @override
  String get aboutRejectEdge =>
      'lass eine kante weg, wenn sie eine andere kreuzt';

  @override
  String get aboutGenerationTitle => 'wie das spiel planare graphen erzeugt';

  @override
  String get aboutGenerationStart =>
      'die knoten liegen zunächst auf den ecken eines konvexen vielecks wie eines quadrats. die seiten verbinden benachbarte knoten ohne kreuzungen.';

  @override
  String get aboutGenerationRule =>
      'dann prüft das spiel mögliche diagonalen. zwei diagonalen ohne gemeinsamen endpunkt kreuzen sich genau dann, wenn ihre endpunkte rund um das vieleck abwechseln. so lässt das spiel jede diagonale weg, die eine bereits gewählte kante kreuzen würde.';

  @override
  String get aboutPuzzleDescription =>
      'jede hinzugefügte kante lässt die zeichnung kreuzungsfrei und deshalb ist der fertige graph planar. dann verteilt das spiel die knoten, ohne die kanten zu ändern. die ursprüngliche anordnung funktioniert weiterhin.\n\ndie ersten drei stufen beginnen mit einem punkt, einer einzelnen kante und einem dreieck. alle drei haben schon eine zeichnung ohne kreuzungen.';

  @override
  String get aboutImpossibleTitle => 'manche graphen sind nicht planar';

  @override
  String get aboutImpossibleDescription =>
      'teile sechs knoten in zwei dreiergruppen. verbinde jeden knoten der einen gruppe mit jedem knoten der anderen. so entstehen neun kanten. der graph ist nicht planar.';

  @override
  String get aboutWhy => 'beweis';

  @override
  String get aboutImpossibleProof =>
      'angenommen, der graph lässt sich ohne kreuzungen zeichnen. nach der eulerschen formel hätte dieser zusammenhängende graph mit sechs knoten und neun kanten fünf gebiete einschließlich des außengebiets.\n\njede kante liegt auf einem kreis und in jedem kreis wechseln sich die gruppen ab. jedes gebiet braucht also mindestens vier kantenseiten und fünf gebiete brauchen mindestens zwanzig. die neun kanten liefern aber nur achtzehn seiten. das ist ein widerspruch.';

  @override
  String get goal => 'Ziel';

  @override
  String get goalDescription =>
      'Lösen Sie jeden Tag so viele Diagramme wie möglich mit möglichst wenigen Zügen';

  @override
  String get aboutPuzzleTitle => 'warum jeder planare graph lösbar ist';

  @override
  String get aboutSolutionDescription =>
      'eine planare zeichnung darf gekrümmte kanten haben. im spiel sind die kanten gerade. nach dem satz von fáry hat jeder endliche einfache planare graph auch eine zeichnung mit geraden kanten ohne kreuzungen.\n\npasse die zeichnung an das spielfeld an und verschiebe jeden knoten an seinen platz darin. dieselben kanten sind jetzt kreuzungsfrei und das rätsel ist gelöst.';

  @override
  String get planarGraphDescription =>
      'Jeder planare Graph ist lösbar, weil es ein planarer Graph ist. Ein planarer Graph ist ein Graph, der auf einer flachen Oberfläche gezeichnet werden kann, sodass sich keine Kanten kreuzen, außer dort, wo sie sich an gemeinsamen Eckpunkten treffen.';

  @override
  String get reportReasonInappropriateDisplayName =>
      'unangemessener anzeigename';

  @override
  String get reportReasonAbuse => 'missbrauch oder belästigung';

  @override
  String get reportReasonImpersonation => 'identitätsmissbrauch';

  @override
  String get reportReasonSpam => 'spam oder betrug';

  @override
  String get reportReasonOther => 'anderes';

  @override
  String nodesCount(int count) {
    return '$count Knoten';
  }

  @override
  String movesCount(int count) {
    return '$count Züge';
  }

  @override
  String scoreValue(int score) {
    return 'Punktzahl $score';
  }

  @override
  String graphUnsolvedSemantics(int level) {
    return 'Graph $level, ungelöst, spielen';
  }

  @override
  String graphSolvedSemantics(int level, int moves, int score) {
    return 'Graph $level, in $moves Zügen gelöst, Punktzahl $score, erneut spielen';
  }

  @override
  String graphBlockedSemantics(int level) {
    return 'Graph $level, gesperrt';
  }

  @override
  String graphReplayInProgressSemantics(int level) {
    return 'Graph $level, Wiederholung läuft, fortsetzen';
  }

  @override
  String get replay => 'erneut spielen';

  @override
  String replayGraphQuestion(int level) {
    return 'Graph $level erneut spielen';
  }

  @override
  String get replayWarning =>
      'bis zur Lösung - Punktzahl wird auf 0 zurückgesetzt und höhere Graphen werden gesperrt';

  @override
  String get resetAndReplay => 'zurücksetzen und erneut spielen';

  @override
  String get unableSaveProgress =>
      'Fortschritt kann derzeit nicht gespeichert werden';

  @override
  String get saveYourProgress => 'Fortschritt speichern';

  @override
  String get saveProgressDescription =>
      'registriere dich kostenlos, um die heutigen Graphen und Erfolge auf all deinen Geräten zu behalten.';

  @override
  String get achievements => 'Erfolge';

  @override
  String get achievementFirstStepTitle => 'erster Schritt';

  @override
  String get achievementFirstStepDescription => 'löse deinen ersten Graphen';

  @override
  String get achievementPracticeTitle => 'Übung';

  @override
  String get achievementPracticeDescription => 'löse 8 Graphen';

  @override
  String get achievementPersistenceTitle => 'Ausdauer';

  @override
  String get achievementPersistenceDescription => 'löse 16 Graphen';

  @override
  String get achievementDedicationTitle => 'Hingabe';

  @override
  String get achievementDedicationDescription => 'löse 32 Graphen';

  @override
  String get achievementPlanarityTitle => 'Planarität';

  @override
  String get achievementPlanarityDescription => 'löse 64 Graphen';

  @override
  String get achievementEfficientTitle => 'effizient';

  @override
  String get achievementEfficientDescription =>
      'löse einen Graphen mit mindestens 2 verbleibenden Zügen';

  @override
  String get achievementPreciseTitle => 'präzise';

  @override
  String get achievementPreciseDescription =>
      'löse einen Graphen mit mindestens 4 verbleibenden Zügen';

  @override
  String get achievementOptimalTitle => 'optimal';

  @override
  String get achievementOptimalDescription =>
      'löse einen Graphen mit der maximal möglichen Zahl verbleibender Züge';

  @override
  String get achievementCloseCallTitle => 'knapp geschafft';

  @override
  String get achievementCloseCallDescription =>
      'löse einen Graphen ohne verbleibende Züge';

  @override
  String get achievementSecondAttemptTitle => 'zweiter Versuch';

  @override
  String get achievementSecondAttemptDescription =>
      'spiele einen gelösten Graphen erneut';

  @override
  String get achievementImprovementTitle => 'Verbesserung';

  @override
  String get achievementImprovementDescription =>
      'übertriff beim erneuten Spielen deine bisherige Punktzahl';

  @override
  String get achievementRedemptionTitle => 'Wiedergutmachung';

  @override
  String get achievementRedemptionDescription =>
      'erziele beim erneuten Spielen eines zuvor mit 0 bewerteten Graphen mehr als 0 Punkte';

  @override
  String get achievementPerfectedTitle => 'perfektioniert';

  @override
  String get achievementPerfectedDescription =>
      'verbessere einen gelösten Graphen beim erneuten Spielen auf die maximal mögliche Punktzahl';

  @override
  String get unableLoadProfile =>
      'dein Profil kann derzeit nicht geladen werden';

  @override
  String get unableShareRightNow => 'Teilen ist derzeit nicht möglich';

  @override
  String get restart => 'neu starten';

  @override
  String get tutorialNodeInstruction =>
      'dies ist ein Knoten ziehe ihn an eine beliebige Stelle';

  @override
  String get tutorialEdgesInstruction =>
      'Knoten sind durch Kanten verbunden Kanten bleiben mit ihnen verbunden';

  @override
  String get tutorialSolvedInstruction =>
      'ein Graph ist gelöst wenn sich keine Kanten kreuzen dieser ist bereits gelöst';
}
