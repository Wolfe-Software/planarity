// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get themes => 'temi';

  @override
  String get shopThemes => 'negozio dei temi';

  @override
  String get themeDynamic => 'dinamico';

  @override
  String get themeLight => 'chiaro';

  @override
  String get themeDark => 'scuro';

  @override
  String get themeBlueprint => 'disegno tecnico';

  @override
  String get plusUpgrade => 'passa a planarity+';

  @override
  String get plusStatus => 'stato';

  @override
  String get plusActive => 'attivo';

  @override
  String get plusTitle => 'planarity+';

  @override
  String get plusInactive => 'non attivo';

  @override
  String get plusCancel => 'annulla planarity+';

  @override
  String plusRenewsOn(String date) {
    return 'si rinnova il $date';
  }

  @override
  String plusAccessEndsOn(String date) {
    return 'l’accesso termina il $date';
  }

  @override
  String get plusBillingIssue =>
      'controlla i tuoi dati di fatturazione nell’app store';

  @override
  String get plusBillingDetails =>
      'consulta i dati di fatturazione nell’app store';

  @override
  String get plusManage => 'gestisci abbonamento';

  @override
  String get plusAppStore => 'app store';

  @override
  String get plusIncluded => 'incluso con planarity+';

  @override
  String get plusAdFree => 'gioca senza pubblicità';

  @override
  String get plusBrowseThemes => 'esplora tutti i temi inclusi';

  @override
  String get plusAfterCancel => 'se annulli';

  @override
  String get plusAfterCancelDescription =>
      'i vantaggi di solito restano disponibili fino alla fine del periodo di abbonamento in corso. dopo, i temi sbloccati solo con planarity+ non saranno più disponibili. i temi acquistati separatamente restano tuoi.';

  @override
  String get plusStoreUnavailable => 'abbonati a planarity+ nell’app per ios';

  @override
  String get plusManagementUnavailable =>
      'impossibile aprire le impostazioni dell’abbonamento';

  @override
  String get purchaseRestore => 'ripristina gli acquisti';

  @override
  String get purchaseRestored => 'acquisti ripristinati';

  @override
  String get purchaseNothingToRestore =>
      'nessun acquisto da ripristinare per questo account';

  @override
  String get purchaseRestoreFailed =>
      'impossibile ripristinare gli acquisti. riprova.';

  @override
  String get purchaseUnavailable =>
      'gli acquisti non sono disponibili al momento.';

  @override
  String get purchaseMonthly => 'mensile';

  @override
  String get purchaseAnnual => 'annuale';

  @override
  String get purchaseLifetime => 'a vita · acquisto unico';

  @override
  String get purchaseWebRecurring =>
      'gli abbonamenti si rinnovano automaticamente fino alla disdetta. gestisci gli abbonamenti web nel portale di fatturazione.';

  @override
  String get purchaseWebTheme => 'acquista un tema una volta e tienilo.';

  @override
  String get purchaseWebMemberTheme =>
      'acquista i temi al prezzo di planarity+ e tienili anche senza planarity+.';

  @override
  String purchaseRegularPrice(String price) {
    return 'prezzo normale: $price';
  }

  @override
  String get purchasePending =>
      'il tuo acquisto è in fase di conferma. ricontrolla tra poco.';

  @override
  String get purchaseRetry => 'riprova';

  @override
  String get membershipChecking => 'verifica dell’accesso…';

  @override
  String get membershipUnavailable => 'impossibile verificare l’accesso';

  @override
  String get plusWebBillingIssue =>
      'controlla i dati di pagamento nel portale di fatturazione';

  @override
  String get plusWebBillingDetails =>
      'consulta i dettagli dell’abbonamento nel portale di fatturazione';

  @override
  String get plusWebPortal => 'portale di fatturazione web';

  @override
  String get plusWebPortalEmail =>
      'apri il link al portale di fatturazione nell’e-mail di abbonamento per gestire planarity+.';

  @override
  String get blueprintBuy => 'acquista il tema';

  @override
  String get blueprintOwned => 'acquistato';

  @override
  String get blueprintIncluded => 'incluso con planarity+';

  @override
  String get blueprintPurchaseOnIos => 'disponibile per l’acquisto su iOS';

  @override
  String get themeChristmasTree => 'albero di Natale';

  @override
  String get themeConstellation => 'costellazione';

  @override
  String get themeKnot => 'nodo';

  @override
  String remainingMovesSemantics(int count) {
    return 'mosse rimanenti: $count';
  }

  @override
  String get selectedTheme => 'tema selezionato';

  @override
  String currentTheme(String themeName) {
    return 'tema attuale: $themeName';
  }

  @override
  String get account => 'account';

  @override
  String get accountSettings => 'impostazioni account';

  @override
  String get accountDeleted => 'account eliminato';

  @override
  String get accountExistsSignInInstead => 'account esistente - accedi';

  @override
  String addedFriend(String friendName) {
    return '$friendName aggiunto';
  }

  @override
  String addFriendQuestion(String inviterName) {
    return 'aggiungere $inviterName alla tua lista amici?';
  }

  @override
  String get addFriend => 'aggiungi amico';

  @override
  String get alreadySignedUp => 'già registrato?';

  @override
  String get anonymousPlayer => 'giocatore anonimo';

  @override
  String get appleSignInUnavailablePlatform =>
      'l\'accesso Apple non è disponibile su questa piattaforma';

  @override
  String get appleSignInUnavailableRightNow =>
      'l\'accesso ad Apple non è disponibile al momento';

  @override
  String get authConfigurationInvalid =>
      'la configurazione di autenticazione non è valida per questa app';

  @override
  String get authConfigurationMissing =>
      'manca la configurazione di autenticazione';

  @override
  String get back => 'indietro';

  @override
  String get cancel => 'annulla';

  @override
  String get continueLabel => 'continua';

  @override
  String continueWithScore(int totalScore) {
    return 'continua - $totalScore';
  }

  @override
  String get continueWithApple => 'continuare con Apple';

  @override
  String get continueWithGoogle => 'continuare con Google';

  @override
  String get copyInviteLink => 'copiare il collegamento di invito';

  @override
  String get copyrightNateWolfe => '© nate wolfe';

  @override
  String get createAccountSubtitle =>
      'crea un account con la tua email e password.';

  @override
  String get dailyGraphPuzzle => 'rompicapo grafico quotidiano';

  @override
  String levelSubtitleUntangleMoves(int moveCount) {
    return 'districa il grafo in $moveCount mosse';
  }

  @override
  String get levelSubtitleNoCrossings => 'elimina tutti gli incroci';

  @override
  String get levelSubtitleKeepStreak => 'continua la serie';

  @override
  String get levelSubtitlePerfectSolve => 'punta a una soluzione perfetta';

  @override
  String get dailyScore => 'punteggio giornaliero';

  @override
  String get decline => 'declino';

  @override
  String get deleteAccount => 'elimina account';

  @override
  String get details => 'dettagli';

  @override
  String get detailsTooLong =>
      'i dettagli devono contenere 1000 caratteri o meno';

  @override
  String get displayName => 'nome da visualizzare';

  @override
  String get downloadOnAppStore => 'scarica su App Store';

  @override
  String get androidTesterBannerTitle => 'planarity arriva su android';

  @override
  String get androidTesterBannerBody => 'aiutaci provando l’app in anteprima';

  @override
  String get androidTesterBannerJoin => 'partecipa';

  @override
  String get email => 'email';

  @override
  String get enterEmailAndPassword => 'inserisci email e password';

  @override
  String get enterEmailFirst => 'inserisci prima la tua email';

  @override
  String get enterValidEmail => 'inserisci una email valida';

  @override
  String failedNodes(int nodeCount) {
    return 'grafo $nodeCount fallito';
  }

  @override
  String get friendInvite => 'invito ad un amico';

  @override
  String get friends => 'amici';

  @override
  String get global => 'globale';

  @override
  String get globalSnapshot => 'istantanea globale';

  @override
  String get globalTopScore => 'punteggio massimo mondiale';

  @override
  String get googleSignInUnavailablePlatform =>
      'L\'accesso a Google non è disponibile su questa piattaforma';

  @override
  String get googleSignInNotConfigured =>
      'L\'accesso a Google non è configurato per questa app';

  @override
  String get googleSignInNotConfiguredIos =>
      'l\'accesso a Google non è configurato per questa app iOS';

  @override
  String get home => 'home';

  @override
  String get hideUserName => 'nascondere il nome utente';

  @override
  String get ifEmailExistsResetLink =>
      'se l\'e-mail esiste, abbiamo inviato un collegamento di reimpostazione';

  @override
  String get invalidEmailOrPassword => 'email o password non valide';

  @override
  String get invalidNameTrySomethingElse =>
      'nome non valido: prova qualcos\'altro';

  @override
  String get invite => 'invita';

  @override
  String get inviteLinkCopied => 'link di invito copiato';

  @override
  String get leaderboard => 'classifica';

  @override
  String get lifetimeScore => 'punteggio a vita';

  @override
  String lifetimeScoreValue(int score) {
    return 'punteggio totale $score';
  }

  @override
  String get locked => 'bloccato';

  @override
  String get macosKeychainNotConfigured =>
      'L\'accesso al portachiavi macos non è configurato';

  @override
  String get moreOptions => 'più opzioni';

  @override
  String get networkErrorCheckConnection =>
      'errore di rete: controlla la connessione';

  @override
  String get newHere => 'nuovo qui?';

  @override
  String get noFriendsYet => 'non hai ancora aggiunto nessun amico';

  @override
  String get noFriendsLeaderboard =>
      'non hai ancora aggiunto nessun amico: apri il tuo profilo per invitare qualcuno';

  @override
  String get noGlobalScoresYet => 'nessun punteggio globale ancora';

  @override
  String get originalByJohnTantalo => 'originale di John Tantalo';

  @override
  String get password => 'password';

  @override
  String get passwordMinLength =>
      'la password deve contenere almeno 6 caratteri';

  @override
  String get passwordTooWeak => 'la password è troppo debole';

  @override
  String get planarity => 'planarity';

  @override
  String get privacyOptions => 'opzioni privacy';

  @override
  String get rankingUpdate => 'aggiornamento classifica';

  @override
  String rankingGlobalResult(int globalRank, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'ti sei classificato #$globalRank a livello globale il $dateString';
  }

  @override
  String rankingFriendsAndGlobalResult(
    int friendRank,
    int globalRank,
    DateTime date,
  ) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'ti sei classificato #$friendRank tra gli amici e #$globalRank a livello globale il $dateString';
  }

  @override
  String get planarGraphWikipedia => 'wikipedia: grafico planare';

  @override
  String get pressAgainToDelete => 'premere nuovamente per eliminare';

  @override
  String get profileTileOrder => 'account friends plus themes achievements';

  @override
  String get profile => 'profilo';

  @override
  String get profileSubtitle =>
      'aggiorna come appare il tuo nome nel tuo profilo';

  @override
  String get reason => 'motivo';

  @override
  String get remove => 'rimuovi';

  @override
  String removeFriendQuestion(String displayName) {
    return 'rimuovere $displayName dalla tua lista amici?';
  }

  @override
  String get removeFriend => 'rimuovi amico';

  @override
  String get reportPlayer => 'segnala giocatore';

  @override
  String get reportSubmitted => 'relazione presentata';

  @override
  String get reportSubmittedUnableRemoveFriend =>
      'segnalazione inviata: impossibile rimuovere l\'amico';

  @override
  String get resetPassword => 'reimpostare la password';

  @override
  String get share => 'condividi';

  @override
  String get shareInvitePrompt =>
      'condividi questo codice QR o link per invitare un amico';

  @override
  String get shareUnavailableBuild =>
      'la condivisione non è disponibile su questa build';

  @override
  String get signIn => 'accedi';

  @override
  String get signInAgainBeforeDeleting =>
      'accedi nuovamente prima di eliminare il tuo account';

  @override
  String get signInMethodNotEnabled =>
      'questo metodo di accesso non è abilitato';

  @override
  String get signInSubtitle => 'accedi con la tua email e password';

  @override
  String get signOut => 'esci';

  @override
  String get guestRankTitle => 'scopri la tua posizione';

  @override
  String get guestRankDescription =>
      'crea un account gratuito per competere con giocatori di tutto il mondo';

  @override
  String get signUp => 'registrati';

  @override
  String get signUpToCompete => ' per competere con i tuoi amici';

  @override
  String solvedNodes(int nodeCount) {
    return 'grafo $nodeCount risolto';
  }

  @override
  String get start => 'inizia';

  @override
  String get submit => 'invia';

  @override
  String get thisPlayer => 'questo giocatore';

  @override
  String get tooManyAttempts => 'troppi tentativi: riprova più tardi';

  @override
  String get unableAuthenticateRightNow =>
      'impossibile autenticarsi in questo momento';

  @override
  String get unableCreateAccountRightNow =>
      'impossibile creare un account in questo momento';

  @override
  String get unableCreateProfileRightNow =>
      'impossibile creare il tuo profilo in questo momento';

  @override
  String get unableDeleteAccountRightNow =>
      'impossibile eliminare il tuo account in questo momento';

  @override
  String get unableDeleteProfileRightNow =>
      'impossibile eliminare il tuo profilo in questo momento';

  @override
  String get unableLoadFriendsLeaderboard =>
      'impossibile caricare la classifica degli amici in questo momento';

  @override
  String get unableLoadGlobalLeaderboard =>
      'impossibile caricare la classifica globale in questo momento';

  @override
  String get unableSendResetEmailRightNow =>
      'impossibile inviare e-mail di reimpostazione in questo momento';

  @override
  String get unableSubmitReportRightNow =>
      'impossibile inviare la segnalazione in questo momento';

  @override
  String get unableUpdateHiddenNames =>
      'impossibile aggiornare i nomi nascosti';

  @override
  String get unableCreateAccountNoUser =>
      'impossibile creare un account in questo momento';

  @override
  String get unhideUserName => 'mostrare il nome utente';

  @override
  String get you => 'Voi';

  @override
  String get youAndYourFriends => 'tu e i tuoi amici';

  @override
  String get youAlreadyReportedPlayer => 'hai già segnalato questo giocatore';

  @override
  String get youCantAddYourself => 'non puoi aggiungere te stesso';

  @override
  String get yourGlobalPosition => 'la tua posizione globale';

  @override
  String get yourNewFriend => 'il tuo nuovo amico';

  @override
  String get friendAlreadyInList => 'questo amico è già nella tua lista';

  @override
  String get friendInviteNoLongerValid =>
      'quell\'invito di amicizia non è più valido';

  @override
  String get about => 'Di';

  @override
  String get aboutPlanarityTitle => 'che cos’è la planarità';

  @override
  String get aboutDefinitions => 'definizioni';

  @override
  String get aboutGraphTerm => 'grafo';

  @override
  String get aboutGraphDefinition =>
      'un insieme di vertici insieme a un insieme di archi tra di loro';

  @override
  String get aboutVertexTerm => 'vertice';

  @override
  String get aboutVertexDefinition =>
      'uno degli oggetti che scegliamo di rappresentare con un punto';

  @override
  String get aboutEdgeTerm => 'arco';

  @override
  String get aboutEdgeDefinition =>
      'una coppia non ordinata di vertici distinti che scegliamo di rappresentare con un segmento';

  @override
  String get aboutPlanarityTerm => 'planarità';

  @override
  String get aboutPlanarityDefinition =>
      'la possibilità di disegnare un grafo nel piano con ogni vertice in un punto distinto e con archi che si incontrano solo agli estremi comuni e non passano per nessun altro vertice';

  @override
  String get aboutSharedVertex => 'estremo comune';

  @override
  String get aboutCrossing => 'incrocio tra archi';

  @override
  String get aboutPlanarTitle => 'un ciclo è planare';

  @override
  String get aboutPlanarDescription =>
      'un ciclo segue almeno tre archi e torna al primo vertice senza ripeterne altri. disponi i vertici in ordine attorno a un poligono e traccia gli archi sui lati. gli archi non si incrociano. il quadrato lo mostra per quattro vertici.';

  @override
  String get aboutSquare => 'un disegno senza incroci';

  @override
  String get aboutPractice =>
      'trascina i vertici per districare lo stesso grafo';

  @override
  String get aboutNoCrossings => 'nessun incrocio';

  @override
  String get aboutCrossingsRemain => 'ci sono ancora incroci';

  @override
  String get aboutSeparateVertices =>
      'separa i vertici e gli archi sovrapposti';

  @override
  String aboutVertex(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'vertice $numberString';
  }

  @override
  String get aboutVertexHint =>
      'usa i tasti freccia per spostare questo vertice';

  @override
  String get aboutStartPolygon =>
      'collega i vertici vicini attorno a un poligono';

  @override
  String get aboutKeepEdge => 'tieni un arco se non ne incrocia un altro';

  @override
  String get aboutRejectEdge => 'scarta un arco se ne incrocia un altro';

  @override
  String get aboutGenerationTitle => 'come il gioco costruisce grafi planari';

  @override
  String get aboutGenerationStart =>
      'disponiamo i vertici agli angoli di un poligono convesso come un quadrato. uniamo i vicini lungo i lati per ottenere un disegno senza incroci.';

  @override
  String get aboutGenerationRule =>
      'poi proviamo ad aggiungere diagonali. due diagonali senza estremi in comune si incrociano esattamente quando i loro estremi si alternano lungo il perimetro del poligono. con questa regola il gioco scarta ogni diagonale che incrocerebbe un arco già scelto.';

  @override
  String get aboutPuzzleDescription =>
      'ogni arco aggiunto lascia il disegno senza incroci. quindi il grafo finale è planare. poi il gioco sparpaglia i vertici senza cambiare gli archi. la disposizione originale resta valida.\n\ni primi tre livelli partono da un punto, un solo arco e un triangolo. tutti e tre hanno già un disegno senza incroci.';

  @override
  String get aboutImpossibleTitle => 'alcuni grafi non sono planari';

  @override
  String get aboutImpossibleDescription =>
      'dividi sei vertici in due gruppi di tre. unisci ogni vertice di un gruppo a tutti i vertici dell’altro. ottieni nove archi. il grafo non è planare.';

  @override
  String get aboutWhy => 'dimostrazione';

  @override
  String get aboutImpossibleProof =>
      'supponiamo di poter disegnare il grafo senza incroci. per la formula di eulero, questo grafo connesso con sei vertici e nove archi avrebbe cinque facce contando quella esterna.\n\nogni arco appartiene a un ciclo e ogni ciclo alterna i due gruppi. ogni faccia richiede almeno quattro lati di arco e cinque facce ne richiedono almeno venti. ma nove archi forniscono solo diciotto lati. è una contraddizione.';

  @override
  String get goal => 'obiettivo';

  @override
  String get goalDescription =>
      'risolvi quanti più grafici puoi ogni giorno con il minor numero di mosse possibile';

  @override
  String get aboutPuzzleTitle => 'perché ogni grafo planare è risolvibile';

  @override
  String get aboutSolutionDescription =>
      'un disegno planare può avere archi curvi. il gioco usa segmenti retti. il teorema di fáry dice che ogni grafo planare semplice e finito ha anche un disegno con segmenti retti e senza incroci.\n\nadatta la scala del disegno alla tavola e sposta ogni vertice al suo posto. gli stessi archi non si incrociano più e il rompicapo è risolto.';

  @override
  String get planarGraphDescription =>
      'ogni grafo in planarità è risolvibile perché è un grafo planare. un grafo planare è un grafo che può essere disegnato su una superficie piana in modo che nessun bordo si intersechi, tranne dove si incontrano nei vertici condivisi.';

  @override
  String get reportReasonInappropriateDisplayName =>
      'nome visualizzato inappropriato';

  @override
  String get reportReasonAbuse => 'abuso o molestie';

  @override
  String get reportReasonImpersonation => 'impersonificazione';

  @override
  String get reportReasonSpam => 'spam o truffa';

  @override
  String get reportReasonOther => 'altro';

  @override
  String nodesCount(int count) {
    return '$count nodi';
  }

  @override
  String movesCount(int count) {
    return '$count mosse';
  }

  @override
  String scoreValue(int score) {
    return 'punteggio $score';
  }

  @override
  String graphUnsolvedSemantics(int level) {
    return 'grafo $level, irrisolto, gioca';
  }

  @override
  String graphSolvedSemantics(int level, int moves, int score) {
    return 'grafo $level, risolto in $moves mosse, punteggio $score, rigioca';
  }

  @override
  String graphBlockedSemantics(int level) {
    return 'grafo $level, bloccato';
  }

  @override
  String graphReplayInProgressSemantics(int level) {
    return 'grafo $level, nuovo tentativo in corso, continua';
  }

  @override
  String get replay => 'rigioca';

  @override
  String replayGraphQuestion(int level) {
    return 'rigiocare il grafo $level';
  }

  @override
  String get replayWarning =>
      'fino alla risoluzione - il punteggio verrà azzerato e i grafi successivi saranno bloccati';

  @override
  String get resetAndReplay => 'azzera e rigioca';

  @override
  String get unableSaveProgress =>
      'impossibile salvare i progressi in questo momento';

  @override
  String get saveYourProgress => 'salva i tuoi progressi';

  @override
  String get saveProgressDescription =>
      'registrati gratis per conservare i grafi di oggi e i tuoi traguardi su tutti i dispositivi.';

  @override
  String get achievements => 'traguardi';

  @override
  String get achievementFirstStepTitle => 'primo passo';

  @override
  String get achievementFirstStepDescription => 'risolvi il tuo primo grafo';

  @override
  String get achievementPracticeTitle => 'pratica';

  @override
  String get achievementPracticeDescription => 'risolvi 8 grafi';

  @override
  String get achievementPersistenceTitle => 'perseveranza';

  @override
  String get achievementPersistenceDescription => 'risolvi 16 grafi';

  @override
  String get achievementDedicationTitle => 'dedizione';

  @override
  String get achievementDedicationDescription => 'risolvi 32 grafi';

  @override
  String get achievementPlanarityTitle => 'planarità';

  @override
  String get achievementPlanarityDescription => 'risolvi 64 grafi';

  @override
  String get achievementEfficientTitle => 'efficiente';

  @override
  String get achievementEfficientDescription =>
      'risolvi un grafo con almeno 2 mosse rimaste';

  @override
  String get achievementPreciseTitle => 'preciso';

  @override
  String get achievementPreciseDescription =>
      'risolvi un grafo con almeno 4 mosse rimaste';

  @override
  String get achievementOptimalTitle => 'ottimale';

  @override
  String get achievementOptimalDescription =>
      'risolvi un grafo con il massimo numero possibile di mosse rimaste';

  @override
  String get achievementCloseCallTitle => 'per un soffio';

  @override
  String get achievementCloseCallDescription =>
      'risolvi un grafo senza mosse rimaste';

  @override
  String get achievementSecondAttemptTitle => 'secondo tentativo';

  @override
  String get achievementSecondAttemptDescription => 'rigioca un grafo risolto';

  @override
  String get achievementImprovementTitle => 'miglioramento';

  @override
  String get achievementImprovementDescription =>
      'supera il tuo punteggio precedente rigiocando';

  @override
  String get achievementRedemptionTitle => 'riscatto';

  @override
  String get achievementRedemptionDescription =>
      'ottieni un punteggio superiore a zero rigiocando un grafo in cui avevi totalizzato 0';

  @override
  String get achievementPerfectedTitle => 'perfezionato';

  @override
  String get achievementPerfectedDescription =>
      'porta un grafo risolto al suo punteggio massimo possibile rigiocando';

  @override
  String get unableLoadProfile =>
      'impossibile caricare il tuo profilo in questo momento';

  @override
  String get unableShareRightNow => 'impossibile condividere in questo momento';

  @override
  String get restart => 'ricomincia';

  @override
  String get tutorialNodeInstruction => 'questo è un nodo trascinalo dove vuoi';

  @override
  String get tutorialEdgesInstruction =>
      'i nodi sono collegati da archi gli archi rimangono collegati';

  @override
  String get tutorialSolvedInstruction =>
      'un grafo è risolto quando nessun arco si incrocia questo è già risolto';
}
