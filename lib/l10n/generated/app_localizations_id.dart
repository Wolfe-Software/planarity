// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get themes => 'tema';

  @override
  String get shopThemes => 'toko tema';

  @override
  String get themeDynamic => 'dinamis';

  @override
  String get themeLight => 'terang';

  @override
  String get themeDark => 'gelap';

  @override
  String get themeBlueprint => 'cetak biru';

  @override
  String get plusUpgrade => 'tingkatkan ke planarity+';

  @override
  String get plusStatus => 'status';

  @override
  String get plusActive => 'aktif';

  @override
  String get plusTitle => 'planarity+';

  @override
  String get plusInactive => 'tidak aktif';

  @override
  String get plusCancel => 'batalkan planarity+';

  @override
  String plusRenewsOn(String date) {
    return 'diperpanjang pada $date';
  }

  @override
  String plusAccessEndsOn(String date) {
    return 'akses berakhir pada $date';
  }

  @override
  String get plusBillingIssue => 'periksa informasi tagihanmu di app store';

  @override
  String get plusBillingDetails => 'lihat informasi tagihan di app store';

  @override
  String get plusManage => 'kelola langganan';

  @override
  String get plusAppStore => 'app store';

  @override
  String get plusIncluded => 'termasuk dalam planarity+';

  @override
  String get plusAdFree => 'main tanpa iklan';

  @override
  String get plusBrowseThemes => 'jelajahi semua tema yang disertakan';

  @override
  String get plusAfterCancel => 'jika kamu membatalkan';

  @override
  String get plusAfterCancelDescription =>
      'manfaat biasanya tetap berlaku sampai periode langganan saat ini berakhir. setelah itu tema yang hanya terbuka melalui planarity+ tidak lagi tersedia. tema yang kamu beli secara terpisah tetap menjadi milikmu.';

  @override
  String get plusStoreUnavailable =>
      'berlangganan planarity+ lewat aplikasi ios';

  @override
  String get plusManagementUnavailable =>
      'setelan langganan tidak dapat dibuka';

  @override
  String get purchaseRestore => 'pulihkan pembelian';

  @override
  String get purchaseRestored => 'pembelian dipulihkan';

  @override
  String get purchaseNothingToRestore =>
      'tidak ada pembelian yang dapat dipulihkan untuk akun ini';

  @override
  String get purchaseRestoreFailed =>
      'pembelian tidak dapat dipulihkan. coba lagi.';

  @override
  String get purchaseUnavailable => 'pembelian tidak tersedia saat ini.';

  @override
  String get purchaseMonthly => 'bulanan';

  @override
  String get purchaseAnnual => 'tahunan';

  @override
  String get purchaseLifetime => 'seumur hidup · pembelian sekali';

  @override
  String get purchaseWebRecurring =>
      'langganan diperpanjang otomatis sampai dibatalkan. kelola langganan web di portal penagihan.';

  @override
  String get purchaseWebTheme => 'beli tema sekali dan miliki selamanya.';

  @override
  String get purchaseWebMemberTheme =>
      'beli tema dengan harga planarity+ dan tetap miliki temanya meski tanpa planarity+.';

  @override
  String purchaseRegularPrice(String price) {
    return 'harga normal: $price';
  }

  @override
  String get purchasePending =>
      'pembelian sedang dikonfirmasi. periksa kembali sebentar lagi.';

  @override
  String get purchaseRetry => 'coba lagi';

  @override
  String get membershipChecking => 'memeriksa akses…';

  @override
  String get membershipUnavailable => 'akses tidak dapat diperiksa';

  @override
  String get plusWebBillingIssue =>
      'periksa detail pembayaran di portal penagihan';

  @override
  String get plusWebBillingDetails =>
      'lihat detail langganan di portal penagihan';

  @override
  String get plusWebPortal => 'portal penagihan web';

  @override
  String get plusWebPortalEmail =>
      'buka tautan portal penagihan di email langganan untuk mengelola langganan planarity+.';

  @override
  String get blueprintBuy => 'beli tema';

  @override
  String get blueprintOwned => 'sudah dibeli';

  @override
  String get blueprintIncluded => 'termasuk dalam planarity+';

  @override
  String get blueprintPurchaseOnIos => 'tersedia untuk dibeli di iOS';

  @override
  String get themeChristmasTree => 'pohon Natal';

  @override
  String get themeConstellation => 'rasi bintang';

  @override
  String get themeKnot => 'simpul';

  @override
  String remainingMovesSemantics(int count) {
    return 'sisa langkah: $count';
  }

  @override
  String get selectedTheme => 'tema dipilih';

  @override
  String currentTheme(String themeName) {
    return 'tema saat ini: $themeName';
  }

  @override
  String get account => 'akun';

  @override
  String get accountSettings => 'pengaturan akun';

  @override
  String get accountDeleted => 'akun dihapus';

  @override
  String get accountExistsSignInInstead => 'akun sudah ada - masuk saja';

  @override
  String addedFriend(String friendName) {
    return '$friendName ditambahkan';
  }

  @override
  String addFriendQuestion(String inviterName) {
    return 'tambahkan $inviterName ke daftar temanmu?';
  }

  @override
  String get addFriend => 'tambah teman';

  @override
  String get alreadySignedUp => 'sudah daftar?';

  @override
  String get anonymousPlayer => 'pemain anonim';

  @override
  String get appleSignInUnavailablePlatform =>
      'masuk apel tidak tersedia di platform ini';

  @override
  String get appleSignInUnavailableRightNow =>
      'masuk dengan apple tidak tersedia saat ini';

  @override
  String get authConfigurationInvalid =>
      'konfigurasi autentikasi tidak valid untuk aplikasi ini';

  @override
  String get authConfigurationMissing => 'konfigurasi autentikasi tidak ada';

  @override
  String get back => 'kembali';

  @override
  String get cancel => 'batal';

  @override
  String get continueLabel => 'lanjutkan';

  @override
  String continueWithScore(int totalScore) {
    return 'lanjutkan - $totalScore';
  }

  @override
  String get continueWithApple => 'lanjutkan dengan Apple';

  @override
  String get continueWithGoogle => 'lanjutkan dengan Google';

  @override
  String get copyInviteLink => 'salin tautan undangan';

  @override
  String get copyrightNateWolfe => '© nate wolfe';

  @override
  String get createAccountSubtitle =>
      'buat akun dengan email dan kata sandi Anda.';

  @override
  String get dailyGraphPuzzle => 'teka-teki graf harian';

  @override
  String levelSubtitleUntangleMoves(int moveCount) {
    return 'urai graf dalam $moveCount langkah';
  }

  @override
  String get levelSubtitleNoCrossings => 'hilangkan semua persilangan';

  @override
  String get levelSubtitleKeepStreak => 'pertahankan rentetannya';

  @override
  String get levelSubtitlePerfectSolve => 'kejar penyelesaian sempurna';

  @override
  String get dailyScore => 'skor harian';

  @override
  String get decline => 'menolak';

  @override
  String get deleteAccount => 'hapus akun';

  @override
  String get details => 'detail';

  @override
  String get detailsTooLong => 'detailnya harus 1000 karakter atau kurang';

  @override
  String get displayName => 'nama tampilan';

  @override
  String get downloadOnAppStore => 'unduh di App Store';

  @override
  String get androidTesterBannerTitle => 'planarity akan hadir di android';

  @override
  String get androidTesterBannerBody =>
      'bantu kami dengan mencoba aplikasi sebelum rilis';

  @override
  String get androidTesterBannerJoin => 'gabung';

  @override
  String get email => 'email';

  @override
  String get enterEmailAndPassword => 'masukkan email dan kata sandi';

  @override
  String get enterEmailFirst => 'masukkan emailmu terlebih dahulu';

  @override
  String get enterValidEmail => 'masukkan email yang valid';

  @override
  String failedNodes(int nodeCount) {
    return 'graf $nodeCount gagal';
  }

  @override
  String get friendInvite => 'undangan teman';

  @override
  String get friends => 'teman';

  @override
  String get global => 'global';

  @override
  String get globalSnapshot => 'gambaran global';

  @override
  String get globalTopScore => 'skor tertinggi global';

  @override
  String get googleSignInUnavailablePlatform =>
      'masuk dengan Google tidak tersedia di platform ini';

  @override
  String get googleSignInNotConfigured =>
      'login Google tidak dikonfigurasi untuk aplikasi ini';

  @override
  String get googleSignInNotConfiguredIos =>
      'login Google tidak dikonfigurasi untuk aplikasi iOS ini';

  @override
  String get home => 'beranda';

  @override
  String get hideUserName => 'sembunyikan nama pengguna';

  @override
  String get ifEmailExistsResetLink =>
      'jika email itu ada, kami mengirimkan tautan reset';

  @override
  String get invalidEmailOrPassword => 'email atau kata sandi tidak valid';

  @override
  String get invalidNameTrySomethingElse => 'nama tidak valid - coba yang lain';

  @override
  String get invite => 'undang';

  @override
  String get inviteLinkCopied => 'tautan undangan disalin';

  @override
  String get leaderboard => 'papan peringkat';

  @override
  String get lifetimeScore => 'skor seumur hidup';

  @override
  String lifetimeScoreValue(int score) {
    return 'skor total $score';
  }

  @override
  String get locked => 'terkunci';

  @override
  String get macosKeychainNotConfigured =>
      'akses gantungan kunci macos tidak dikonfigurasi';

  @override
  String get moreOptions => 'lebih banyak pilihan';

  @override
  String get networkErrorCheckConnection =>
      'kesalahan jaringan - periksa koneksi Anda';

  @override
  String get newHere => 'baru di sini?';

  @override
  String get noFriendsYet => 'kamu belum menambah teman';

  @override
  String get noFriendsLeaderboard =>
      'Anda belum menambahkan teman - buka profil Anda untuk mengundang seseorang';

  @override
  String get noGlobalScoresYet => 'belum ada skor global';

  @override
  String get originalByJohnTantalo => 'asli oleh john tantalo';

  @override
  String get password => 'kata sandi';

  @override
  String get passwordMinLength => 'kata sandi harus minimal 6 karakter';

  @override
  String get passwordTooWeak => 'kata sandi terlalu lemah';

  @override
  String get planarity => 'planarity';

  @override
  String get privacyOptions => 'opsi privasi';

  @override
  String get rankingUpdate => 'pembaruan peringkat';

  @override
  String rankingGlobalResult(int globalRank, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'kamu mendapat peringkat #$globalRank secara global pada $dateString';
  }

  @override
  String rankingFriendsAndGlobalResult(
    int friendRank,
    int globalRank,
    DateTime date,
  ) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'kamu mendapat peringkat #$friendRank di antara teman dan #$globalRank secara global pada $dateString';
  }

  @override
  String get planarGraphWikipedia => 'wikipedia: grafik planar';

  @override
  String get pressAgainToDelete => 'tekan lagi untuk menghapus';

  @override
  String get profileTileOrder => 'account achievements plus themes friends';

  @override
  String get profile => 'profil';

  @override
  String get profileSubtitle => 'perbarui tampilan nama Anda di profil Anda';

  @override
  String get reason => 'alasan';

  @override
  String get remove => 'hapus';

  @override
  String removeFriendQuestion(String displayName) {
    return 'hapus $displayName dari daftar temanmu?';
  }

  @override
  String get removeFriend => 'hapus teman';

  @override
  String get reportPlayer => 'pemutar laporan';

  @override
  String get reportSubmitted => 'laporan diserahkan';

  @override
  String get reportSubmittedUnableRemoveFriend =>
      'laporan terkirim - tidak dapat menghapus teman';

  @override
  String get resetPassword => 'mengatur ulang kata sandi';

  @override
  String get share => 'bagikan';

  @override
  String get shareInvitePrompt =>
      'bagikan kode QR atau tautan ini untuk mengundang teman';

  @override
  String get shareUnavailableBuild => 'share tidak tersedia pada build ini';

  @override
  String get signIn => 'masuk';

  @override
  String get signInAgainBeforeDeleting =>
      'masuk lagi sebelum menghapus akun Anda';

  @override
  String get signInMethodNotEnabled => 'metode masuk ini tidak diaktifkan';

  @override
  String get signInSubtitle => 'masuk dengan email dan kata sandi Anda';

  @override
  String get signOut => 'keluar';

  @override
  String get guestRankTitle => 'lihat peringkatmu';

  @override
  String get guestRankDescription =>
      'buat akun gratis untuk bersaing dengan pemain dari seluruh dunia';

  @override
  String get signUp => 'daftar';

  @override
  String get signUpToCompete => ' untuk bersaing dengan teman-temanmu';

  @override
  String solvedNodes(int nodeCount) {
    return 'graf $nodeCount selesai';
  }

  @override
  String get start => 'mulai';

  @override
  String get submit => 'kirim';

  @override
  String get thisPlayer => 'pemain ini';

  @override
  String get tooManyAttempts => 'terlalu banyak upaya - coba lagi nanti';

  @override
  String get unableAuthenticateRightNow =>
      'tidak dapat mengautentikasi saat ini';

  @override
  String get unableCreateAccountRightNow => 'tidak dapat membuat akun saat ini';

  @override
  String get unableCreateProfileRightNow =>
      'tidak dapat membuat profil Anda sekarang';

  @override
  String get unableDeleteAccountRightNow =>
      'tidak dapat menghapus akun Anda saat ini';

  @override
  String get unableDeleteProfileRightNow =>
      'tidak dapat menghapus profil Anda saat ini';

  @override
  String get unableLoadFriendsLeaderboard =>
      'tidak dapat memuat papan peringkat teman saat ini';

  @override
  String get unableLoadGlobalLeaderboard =>
      'tidak dapat memuat papan peringkat global saat ini';

  @override
  String get unableSendResetEmailRightNow =>
      'tidak dapat mengirim email pengaturan ulang saat ini';

  @override
  String get unableSubmitReportRightNow =>
      'tidak dapat mengirimkan laporan saat ini';

  @override
  String get unableUpdateHiddenNames =>
      'tidak dapat memperbarui nama yang tersembunyi';

  @override
  String get unableCreateAccountNoUser => 'tidak dapat membuat akun saat ini';

  @override
  String get unhideUserName => 'sembunyikan nama pengguna';

  @override
  String get you => 'Anda';

  @override
  String get youAndYourFriends => 'kamu dan temanmu';

  @override
  String get youAlreadyReportedPlayer => 'Anda sudah melaporkan pemain ini';

  @override
  String get youCantAddYourself =>
      'Anda tidak dapat menambahkan diri Anda sendiri';

  @override
  String get yourGlobalPosition => 'posisi global Anda';

  @override
  String get yourNewFriend => 'teman barumu';

  @override
  String get friendAlreadyInList => 'teman ini sudah ada dalam daftar Anda';

  @override
  String get friendInviteNoLongerValid =>
      'undangan pertemanan itu tidak berlaku lagi';

  @override
  String get about => 'tentang';

  @override
  String get aboutPlanarityTitle => 'apa itu planaritas';

  @override
  String get aboutDefinitions => 'definisi';

  @override
  String get aboutGraphTerm => 'graf';

  @override
  String get aboutGraphDefinition =>
      'himpunan simpul beserta himpunan sisi di antara simpul tersebut';

  @override
  String get aboutVertexTerm => 'simpul';

  @override
  String get aboutVertexDefinition =>
      'salah satu objek yang kita pilih untuk diwakili oleh sebuah titik';

  @override
  String get aboutEdgeTerm => 'sisi';

  @override
  String get aboutEdgeDefinition =>
      'pasangan tak berurutan dari dua simpul yang berbeda, yang kita pilih untuk digambarkan sebagai ruas garis';

  @override
  String get aboutPlanarityTerm => 'planaritas';

  @override
  String get aboutPlanarityDefinition =>
      'kemungkinan menggambar graf pada bidang dengan setiap simpul di titik yang berbeda dan sisi yang hanya bertemu di ujung bersama serta tidak melewati simpul lain';

  @override
  String get aboutSharedVertex => 'ujung bersama';

  @override
  String get aboutCrossing => 'persilangan sisi';

  @override
  String get aboutPlanarTitle => 'siklus bersifat planar';

  @override
  String get aboutPlanarDescription =>
      'siklus mengikuti minimal tiga sisi hingga kembali ke simpul pertama tanpa mengulangi simpul lain. susun simpul secara berurutan mengelilingi poligon dan gambar sisi graf sepanjang sisi poligon. tidak ada yang bersilangan. persegi menunjukkan ini untuk empat simpul.';

  @override
  String get aboutSquare => 'gambar tanpa persilangan';

  @override
  String get aboutPractice => 'seret simpul untuk mengurai graf yang sama';

  @override
  String get aboutNoCrossings => 'tanpa persilangan';

  @override
  String get aboutCrossingsRemain => 'masih ada persilangan';

  @override
  String get aboutSeparateVertices =>
      'pisahkan simpul dan sisi yang bertumpang tindih';

  @override
  String aboutVertex(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'simpul $numberString';
  }

  @override
  String get aboutVertexHint =>
      'gunakan tombol panah untuk memindahkan simpul ini';

  @override
  String get aboutStartPolygon =>
      'hubungkan simpul yang bersebelahan di sekeliling poligon';

  @override
  String get aboutKeepEdge => 'pertahankan sisi yang tidak memotong sisi lain';

  @override
  String get aboutRejectEdge => 'abaikan sisi yang memotong sisi lain';

  @override
  String get aboutGenerationTitle => 'cara permainan membuat graf planar';

  @override
  String get aboutGenerationStart =>
      'letakkan simpul di sudut poligon cembung seperti persegi. hubungkan simpul yang bertetangga di sepanjang sisi poligon agar gambarnya tidak memiliki persilangan.';

  @override
  String get aboutGenerationRule =>
      'lalu coba tambahkan diagonal. dua diagonal tanpa ujung bersama bersilangan tepat ketika ujungnya berselang-seling mengelilingi poligon. permainan memakai aturan ini untuk melewati diagonal yang akan bersilangan dengan sisi yang sudah dipilih.';

  @override
  String get aboutPuzzleDescription =>
      'setiap sisi yang ditambahkan mempertahankan gambar tanpa persilangan sehingga graf akhirnya planar. lalu permainan menyebar simpul tanpa mengubah sisi. susunan awal masih berlaku.\n\ntiga level pertama dimulai dengan satu titik, satu sisi, dan sebuah segitiga. ketiganya sudah punya gambar tanpa persilangan.';

  @override
  String get aboutImpossibleTitle => 'ada graf yang tidak planar';

  @override
  String get aboutImpossibleDescription =>
      'bagi enam simpul menjadi dua kelompok berisi tiga simpul. hubungkan setiap simpul di satu kelompok ke setiap simpul di kelompok lain. hasilnya sembilan sisi. graf ini tidak planar.';

  @override
  String get aboutWhy => 'bukti';

  @override
  String get aboutImpossibleProof =>
      'andaikan graf dapat digambar tanpa persilangan. menurut rumus euler, graf terhubung dengan enam simpul dan sembilan sisi ini akan memiliki lima wilayah termasuk wilayah luar.\n\nsetiap sisi berada dalam suatu siklus dan setiap siklus melewati kedua kelompok secara bergantian. setiap wilayah memerlukan minimal empat sisi batas dan lima wilayah memerlukan minimal dua puluh. tetapi sembilan sisi graf hanya menyediakan delapan belas sisi batas. ini kontradiksi.';

  @override
  String get goal => 'sasaran';

  @override
  String get goalDescription =>
      'selesaikan grafik sebanyak yang Anda bisa setiap hari dengan gerakan sesedikit mungkin';

  @override
  String get aboutPuzzleTitle => 'mengapa setiap graf planar punya solusi';

  @override
  String get aboutSolutionDescription =>
      'gambar planar boleh memakai sisi melengkung. permainan memakai sisi lurus. teorema fáry menyatakan setiap graf planar sederhana berhingga juga dapat digambar dengan sisi lurus tanpa persilangan.\n\nsesuaikan ukuran gambar agar muat di papan dan pindahkan setiap simpul ke tempatnya. sisi yang sama kini tidak bersilangan dan teka-teki selesai.';

  @override
  String get planarGraphDescription =>
      'setiap grafik dalam planar dapat dipecahkan karena merupakan grafik planar. graf planar adalah graf yang dapat digambar pada bidang datar sehingga tidak ada sisi yang berpotongan, kecuali sisi-sisi tersebut bertemu pada simpul-simpul yang sama.';

  @override
  String get reportReasonInappropriateDisplayName =>
      'nama tampilan tidak pantas';

  @override
  String get reportReasonAbuse => 'pelecehan atau perundungan';

  @override
  String get reportReasonImpersonation => 'peniruan identitas';

  @override
  String get reportReasonSpam => 'spam atau penipuan';

  @override
  String get reportReasonOther => 'lainnya';

  @override
  String nodesCount(int count) {
    return '$count simpul';
  }

  @override
  String movesCount(int count) {
    return '$count langkah';
  }

  @override
  String scoreValue(int score) {
    return 'skor $score';
  }

  @override
  String graphUnsolvedSemantics(int level) {
    return 'graf $level, belum diselesaikan, mainkan';
  }

  @override
  String graphSolvedSemantics(int level, int moves, int score) {
    return 'graf $level, diselesaikan dalam $moves langkah, skor $score, mainkan ulang';
  }

  @override
  String graphBlockedSemantics(int level) {
    return 'graf $level, terkunci';
  }

  @override
  String graphReplayInProgressSemantics(int level) {
    return 'graf $level, permainan ulang sedang berlangsung, lanjutkan';
  }

  @override
  String get replay => 'mainkan ulang';

  @override
  String replayGraphQuestion(int level) {
    return 'mainkan ulang graf $level';
  }

  @override
  String get replayWarning =>
      'sampai diselesaikan - skor akan diatur ulang ke 0 dan graf yang lebih tinggi akan dikunci';

  @override
  String get resetAndReplay => 'atur ulang dan mainkan lagi';

  @override
  String get unableSaveProgress => 'tidak dapat menyimpan progres saat ini';

  @override
  String get saveYourProgress => 'simpan progres Anda';

  @override
  String get saveProgressDescription =>
      'daftar gratis untuk menyimpan graf hari ini dan pencapaian Anda di semua perangkat.';

  @override
  String get achievements => 'pencapaian';

  @override
  String get achievementFirstStepTitle => 'langkah pertama';

  @override
  String get achievementFirstStepDescription => 'selesaikan graf pertama Anda';

  @override
  String get achievementPracticeTitle => 'latihan';

  @override
  String get achievementPracticeDescription => 'selesaikan 8 graf';

  @override
  String get achievementPersistenceTitle => 'kegigihan';

  @override
  String get achievementPersistenceDescription => 'selesaikan 16 graf';

  @override
  String get achievementDedicationTitle => 'dedikasi';

  @override
  String get achievementDedicationDescription => 'selesaikan 32 graf';

  @override
  String get achievementPlanarityTitle => 'planaritas';

  @override
  String get achievementPlanarityDescription => 'selesaikan 64 graf';

  @override
  String get achievementEfficientTitle => 'efisien';

  @override
  String get achievementEfficientDescription =>
      'selesaikan graf dengan setidaknya 2 langkah tersisa';

  @override
  String get achievementPreciseTitle => 'presisi';

  @override
  String get achievementPreciseDescription =>
      'selesaikan graf dengan setidaknya 4 langkah tersisa';

  @override
  String get achievementOptimalTitle => 'optimal';

  @override
  String get achievementOptimalDescription =>
      'selesaikan graf dengan jumlah langkah tersisa sebanyak mungkin';

  @override
  String get achievementCloseCallTitle => 'nyaris';

  @override
  String get achievementCloseCallDescription =>
      'selesaikan graf tanpa langkah tersisa';

  @override
  String get achievementSecondAttemptTitle => 'percobaan kedua';

  @override
  String get achievementSecondAttemptDescription =>
      'mainkan ulang graf yang sudah selesai';

  @override
  String get achievementImprovementTitle => 'peningkatan';

  @override
  String get achievementImprovementDescription =>
      'lampaui skor Anda sebelumnya saat bermain ulang';

  @override
  String get achievementRedemptionTitle => 'penebusan';

  @override
  String get achievementRedemptionDescription =>
      'dapatkan skor di atas nol saat memainkan ulang graf yang sebelumnya mendapat skor 0';

  @override
  String get achievementPerfectedTitle => 'disempurnakan';

  @override
  String get achievementPerfectedDescription =>
      'tingkatkan graf yang telah selesai hingga skor maksimalnya saat bermain ulang';

  @override
  String get unableLoadProfile => 'tidak dapat memuat profil Anda saat ini';

  @override
  String get unableShareRightNow => 'tidak dapat membagikan saat ini';

  @override
  String get restart => 'mulai ulang';

  @override
  String get tutorialNodeInstruction => 'ini adalah simpul seret ke mana saja';

  @override
  String get tutorialEdgesInstruction =>
      'simpul terhubung oleh sisi sisi tetap terhubung';

  @override
  String get tutorialSolvedInstruction =>
      'graf selesai ketika tidak ada sisi yang berpotongan graf ini sudah selesai';
}
