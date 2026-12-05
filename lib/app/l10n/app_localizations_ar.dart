// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get onlineHostExitTitle => 'هتخرج من الأوضة؟';

  @override
  String get onlineHostExitBody =>
      'لو خرجت الماتش هيكمل، والهوست هيروح للي بعدك. ولو قفلتها هتتقفل على الكل من غير نتيجة.';

  @override
  String get onlineHostLeaveOnly => 'اخرج وسيبهم يكملوا';

  @override
  String get voiceEnablePlayback => 'تشغيل الصوت';

  @override
  String get onlineHistoryLabel => 'ماتش أونلاين';

  @override
  String onlineMatchMeta(int players, int day) {
    return '$players لاعبين · اليوم $day';
  }

  @override
  String get profileTitle => 'بروفايلك';

  @override
  String get profileHint => 'اختار اسمك وشخصيتك. هنحفظهم عشان ترجع تلعب بسرعة.';

  @override
  String get profileSaveFailed =>
      'مقدرناش نحفظ البروفايل. اسمح بالتخزين في المتصفح وجرب تاني.';

  @override
  String get profileEdit => 'عدّل البروفايل';

  @override
  String get videoPlay => 'شغّل الشرح';

  @override
  String get videoFailed => 'الشرح مش راضي يشتغل هنا.';

  @override
  String get videoRetry => 'جرّب تاني';

  @override
  String get voiceRetry => 'شغّل الصوت';

  @override
  String get onlineNightPrivacyHint =>
      'الصوت مقفول وقت كشف الأدوار والليل لحماية سرية اللعب.';

  @override
  String get appTitle => 'سيد المافيا';

  @override
  String get actionNotSaved => 'اختيارك متسجلش جرب تاني';

  @override
  String get actionTooLate => 'الوقت خلص قبل ما اختيارك يوصل';

  @override
  String get actionAlreadyChosen => 'اختيارك اتسجّل خلاص قبل كده';

  @override
  String get actionSameProtect => 'مينفعش تحمي نفس الشخص ليلتين ورا بعض';

  @override
  String get toolLimitMatch => 'وصلت للحد: 4 أدوات في الماتش الواحد';

  @override
  String get toolLimitHeavy => 'وصلت للحد: أداتين تقيلة في الماتش الواحد';

  @override
  String get toolLimitTool => 'الأداة دي خلصت مرّاتها في الماتش ده';

  @override
  String get toolLimitPhase => 'استخدمت الأداة دي خلاص في المرحلة دي';

  @override
  String get toolNoCharges => 'مفيش مرّات باقية معاك من الأداة دي';

  @override
  String get toolWrongPhase => 'الأداة دي مش وقتها دلوقتي';

  @override
  String get toolBadTargets => 'الاختيار ده مينفعش، اختار حد تاني';

  @override
  String get toolDeadOnly => 'الأداة دي للي خرجوا من اللعب بس';

  @override
  String get toolMatchOver => 'الماتش مش شغال دلوقتي';

  @override
  String get toolBadNote => 'اكتب الرسالة الأول، لحد 140 حرف';

  @override
  String get floorSilenced => 'ممنوع عليك الكلام النهارده';

  @override
  String get floorMuted => 'المايك مقفول في المرحلة دي';

  @override
  String get floorNotYourTurn => 'الدور على حد تاني دلوقتي';

  @override
  String get floorTaken => 'حد تاني ماسك الكلمة دلوقتي';

  @override
  String get lobbyNotReady => 'لسه في ناس مش جاهزين';

  @override
  String get lobbyChanged => 'الأوضة اتغيّرت، دوس تاني';

  @override
  String get errRulesNotAllowedHere => 'الطريقة دي للأوض الخاصة بس.';

  @override
  String get featureOff => 'الحاجة دي مقفولة دلوقتي';

  @override
  String get privacyReadFull => 'اقرأ السياسة كاملة';

  @override
  String get back => 'رجوع';

  @override
  String get cancel => 'الغاء';

  @override
  String get deleteAction => 'امسح';

  @override
  String get continueAction => 'كمل';

  @override
  String get listSeparator => '، ';

  @override
  String get newMatch => 'مباراة جديدة';

  @override
  String get history => 'السجل';

  @override
  String get settings => 'الإعدادات';

  @override
  String get addPlayersTitle => 'مين بيلعب؟';

  @override
  String get seatingOrderSubtitle => 'اسحب الاسم عشان تغير ترتيبه';

  @override
  String get playerNameHint => 'اسم اللاعب';

  @override
  String get addPlayer => 'ضيف';

  @override
  String playerCountLine(int count) {
    return 'عدد اللاعبين: $count';
  }

  @override
  String get noPlayersYet => 'ضيف أول لاعب';

  @override
  String get minPlayersHint => 'لازم 5 لاعبين على الأقل عشان تكمل';

  @override
  String get next => 'كمل';

  @override
  String seatNumber(int seat) {
    return 'الكرسي #$seat';
  }

  @override
  String get rolesTitle => 'توزيع الأدوار';

  @override
  String playerCountShort(int count) {
    return '$count لاعب';
  }

  @override
  String get roleGroupMafia => 'المافيا';

  @override
  String get roleGroupDetective => 'المحقق';

  @override
  String get roleGroupDoctor => 'الدكتور';

  @override
  String get roleGroupCitizen => 'المواطن';

  @override
  String get balanceValid => 'التوزيع جاهز';

  @override
  String get balancePlayerCountTooLow => 'محتاجين 5 لاعبين على الأقل';

  @override
  String get balancePlayerCountTooHigh => 'الحد الأقصى 20 لاعب';

  @override
  String get balanceNegativeRoleCount => 'عدد الأدوار مينفعش يبقى بالسالب';

  @override
  String get balanceRoleCountMismatch =>
      'مجموع الأدوار لازم يساوي عدد اللاعبين';

  @override
  String get balanceNoMafia => 'لازم يكون في مافيا واحد على الأقل';

  @override
  String get balanceMafiaTooMany => 'عدد المافيا لازم يكون أقل من نص اللاعبين';

  @override
  String balanceRecommendMafiaCount(int count) {
    return 'الأنسب لعددكم $count مافيا';
  }

  @override
  String get balanceOneDetectiveOnly => 'المحقق واحد بس في اللعبة';

  @override
  String get balanceOneSilencerOnly => 'مافيا التسكيت واحد بس';

  @override
  String get balanceSilencerNeedsTwoMafia =>
      'مافيا التسكيت محتاج مافيا اتنين على الأقل';

  @override
  String get balanceOneElderOnly => 'شيخ الصالحين واحد بس';

  @override
  String get balanceOneSniperOnly => 'القناص واحد بس';

  @override
  String get balanceElderMinPlayers => 'شيخ الصالحين محتاج 6 لاعبين على الأقل';

  @override
  String get balanceSniperMinPlayers => 'القناص محتاج 7 لاعبين على الأقل';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get speechSecondsLabel => 'وقت كل لاعب';

  @override
  String secondsSuffix(int seconds) {
    return '$seconds ث';
  }

  @override
  String get discussionModeLabel => 'طريقة النقاش';

  @override
  String get discussionStructured => 'بالدور';

  @override
  String get discussionFree => 'حر';

  @override
  String get dayTieRuleLabel => 'قاعدة التعادل في النهار';

  @override
  String get tieRevote => 'تصويت تاني';

  @override
  String get tieNoElimination => 'محدش يخرج';

  @override
  String get narrationEnabledLabel => 'صوت الراوي';

  @override
  String get abstainAllowedLabel => 'السماح بعدم التصويت';

  @override
  String get save => 'حفظ';

  @override
  String get nightApproaching => 'الليل يقترب';

  @override
  String get nightLabel => 'الليلة';

  @override
  String get aliveCountLabel => 'لاعبين لسه في اللعبة';

  @override
  String get placePhoneOnTable => 'ضع الهاتف على الطاولة وانتظر الإشارة';

  @override
  String get beginNight => 'ابدأ الليل';

  @override
  String get distributionSubtitle => 'توزيع الأدوار';

  @override
  String get roleMafia => 'مافيا';

  @override
  String get roleSilencer => 'مافيا التسكيت';

  @override
  String get roleDoctor => 'دكتور';

  @override
  String get roleDetective => 'محقق';

  @override
  String get roleElder => 'شيخ الصالحين';

  @override
  String get roleSniper => 'القناص';

  @override
  String get roleJester => 'المهرج';

  @override
  String get roleGodfather => 'العرّاب';

  @override
  String get roleGuard => 'الحارس';

  @override
  String get roleUndertaker => 'التُّربي';

  @override
  String get roleCitizen => 'مواطن';

  @override
  String get roleMafiaDescription =>
      'كل ليلة بتتفقوا على واحد يتقتل، ومينفعش تختاروا حد منكم';

  @override
  String get roleSilencerDescription =>
      'كل ليلة بتسكّت لاعب لبكرة. لو مافيا القتل خرجوا كلهم، بتورث القتل من الليلة الجاية';

  @override
  String get roleDoctorDescription =>
      'كل ليلة بتحمي لاعب، بس مش نفس اللاعب ليلتين ورا بعض. تقدر تحمي نفسك مرة واحدة في الماتش، ولو انتوا أكتر من دكتور بتحموا واحد بس';

  @override
  String get roleDetectiveDescription =>
      'المحقق واحد بس في اللعبة. كل ليلة بتكشف شخصية لاعب واحد';

  @override
  String get roleElderDescription =>
      'بالليل تقدر تختار تكشف نفسك، والصبح الكل يعرف إنك الشيخ وصوتك يبقى بـ 3.';

  @override
  String get roleSniperDescription =>
      'معاك طلقة واحدة. لو ضربت مافيا يموت، ولو أخطأت تموتوا إنتوا الاتنين';

  @override
  String get roleJesterDescription =>
      'إنت مع المافيا وهما عارفينك. مبتقتلش، ولو البلد طلّعتك بالتصويت المافيا تكسب على طول.';

  @override
  String get roleGodfatherDescription =>
      'إنت كبير المافيا. بتقتل معاهم، ولو اتعادلوا كلمتك هي اللي تمشي. أول مرة المحقق يفحصك هيشوفك مواطن.';

  @override
  String get roleGuardDescription =>
      'كل ليلة بتحرس لاعب. لو المافيا جت تقتله، بتموت إنت بداله.';

  @override
  String get roleUndertakerDescription =>
      'كل ليلة بتختار واحد من اللي ماتوا وتعرف دوره الحقيقي.';

  @override
  String get roleCitizenDescription =>
      'ملكش ميزة خاصة، سلاحك عينك وكلامك. في الأونلاين بتستنى بالليل';

  @override
  String get gotIt => 'فهمت';

  @override
  String get holdToRevealRole => 'دوس ثانيتين عشان تشوف كارتك';

  @override
  String teammatesLine(String names) {
    return 'معاك في المافيا: $names';
  }

  @override
  String get passPhoneTo => 'سلم الموبايل لـ';

  @override
  String iAmHoldInstruction(String name) {
    return 'أنا $name — دوس ثانيتين';
  }

  @override
  String notYouNamed(String name) {
    return 'مش $name؟';
  }

  @override
  String get yourTurn => 'دورك';

  @override
  String get holdToConfirm => 'دوس ثانيتين عشان تكمل';

  @override
  String get notYou => 'مش انت؟';

  @override
  String get choosePlayer => 'اختار لاعب';

  @override
  String get confirmAction => 'أكد';

  @override
  String get choiceRecorded => 'اختيارك اتسجل';

  @override
  String get passPhone => 'سلم الموبايل';

  @override
  String get waitEllipsis => 'استنى';

  @override
  String get nightPromptMafia => 'مين عايز تقتله الليلة؟';

  @override
  String get nightPromptDoctor => 'مين عايز تحميه الليلة؟';

  @override
  String get nightPromptDetective => 'مين عايز تفحصه الليلة؟';

  @override
  String get nightPromptSilencer => 'مين عايز تسكته الليلة؟';

  @override
  String get nightPromptElder => 'مين مش مصدقه الليلة دي؟';

  @override
  String get nightPromptSniper => 'مين بيكدب عليك الليلة؟';

  @override
  String get errNewRolesClientRequired =>
      'لازم كل اللاعبين يحدّثوا اللعبة عشان تستخدموا الأدوار دي.';

  @override
  String get nightSpecialGuard => 'مش هحرس الليلة';

  @override
  String get nightSpecialUndertaker => 'مش هكشف الليلة';

  @override
  String get nightPromptGuard => 'مين عايز تحرسه الليلة؟';

  @override
  String get nightPromptUndertaker => 'مين عايز تكشفه الليلة؟';

  @override
  String get nightPromptCitizen => 'مين شاكك فيه الليلة دي؟';

  @override
  String get notEveryoneSurvived => 'فيه لاعبين خرجوا';

  @override
  String lostPlayerLastNight(String name) {
    return '$name اتقتل بالليل';
  }

  @override
  String get quietNight => 'محدش مات';

  @override
  String get someoneSavedBody => 'حد نجا من محاولة قتل';

  @override
  String get noLossesBody => 'محدش مات الليلة دي';

  @override
  String morningOfDay(int day) {
    return 'صباح اليوم $day';
  }

  @override
  String get startDiscussion => 'ابدأ النقاش';

  @override
  String get discussionTitle => 'النقاش';

  @override
  String get discussionFreeTitle => 'النقاش الحر';

  @override
  String get currentSpeaker => 'الدور على';

  @override
  String speakersRemaining(int count) {
    return 'فاضل $count يتكلموا';
  }

  @override
  String get decreaseRole => 'قلّل';

  @override
  String get increaseRole => 'زوّد';

  @override
  String get citizenAutoHint => 'الباقي بيتحسب مواطنين تلقائيًا';

  @override
  String get skip => 'تخطي';

  @override
  String get endDiscussion => 'خلص النقاش';

  @override
  String get resume => 'متابعة';

  @override
  String get pause => 'وقف';

  @override
  String get votingSubtitle => 'التصويت';

  @override
  String get whoDoYouVoteOut => 'مين يخرج؟';

  @override
  String get abstain => 'امتناع';

  @override
  String get confirmVote => 'أكد صوتك';

  @override
  String eliminatedHeadline(String name) {
    return 'خرج $name';
  }

  @override
  String get tieRevoteHeadline => 'تعادل، هنصوّت تاني';

  @override
  String get tieNoEliminationHeadline => 'تعادل ومحدش خرج';

  @override
  String get nobodyEliminated => 'محدش خرج';

  @override
  String wasRole(String role) {
    return 'كان $role';
  }

  @override
  String get revote => 'صوتوا تاني';

  @override
  String get gameOver => 'المباراة خلصت';

  @override
  String get mafiaWins => 'المافيا كسبت';

  @override
  String get townWins => 'الشعب كسب';

  @override
  String get analytics => 'التحليلات';

  @override
  String get homeAction => 'الرئيسية';

  @override
  String get endMatchTitle => 'تنهي المباراة؟';

  @override
  String get endMatchBody => 'المباراة مش هتتحفظ في السجل';

  @override
  String get keepPlaying => 'كمل اللعب';

  @override
  String get endAction => 'خلص';

  @override
  String get endMatchTooltip => 'انهي المباراة';

  @override
  String get unfinishedMatchTitle => 'فيه مباراة لسه مخلصتش';

  @override
  String unfinishedMatchBody(int count, String where) {
    return '$count لاعبين. $where';
  }

  @override
  String resumeFromPassTo(String name) {
    return 'هنكمل من دور $name';
  }

  @override
  String resumeFromDay(int day) {
    return 'هنكمل من اليوم $day';
  }

  @override
  String get endMatch => 'انهي المباراة';

  @override
  String get resumeAction => 'كمل';

  @override
  String nightNumbered(int number) {
    return 'الليلة $number';
  }

  @override
  String dayNumbered(int number) {
    return 'اليوم $number';
  }

  @override
  String get analyticsTitle => 'التحليلات';

  @override
  String get analyticsLoadFailed => 'مش قادرين نفتح التحليلات دلوقتي';

  @override
  String seatFallback(int seat) {
    return 'مقعد $seat';
  }

  @override
  String get tabEvents => 'الأحداث';

  @override
  String get tabPlayers => 'اللاعبين';

  @override
  String get tabSuspicions => 'الشكوك';

  @override
  String get tabAchievements => 'الإنجازات';

  @override
  String timelineMafiaVote(String actor, String target) {
    return '$actor صوت على $target';
  }

  @override
  String timelineProtect(String actor, String target) {
    return '$actor حمى $target';
  }

  @override
  String timelineInvestigate(String actor, String target) {
    return '$actor كشف $target';
  }

  @override
  String timelineSuspect(String actor, String target) {
    return '$actor شك في $target';
  }

  @override
  String timelineNightKill(String target) {
    return '$target اتقتل بالليل';
  }

  @override
  String timelineSaved(String target) {
    return '$target نجا من القتل';
  }

  @override
  String timelineDayElimination(String target) {
    return 'الشعب صوّت على طرد $target';
  }

  @override
  String get noEventsRecorded => 'مفيش أحداث متسجلة';

  @override
  String get noPlayerData => 'مفيش بيانات للاعبين';

  @override
  String get noSuspicionsByPlayer => 'مسجلش شكوك';

  @override
  String suspicionAccuracyLine(int correct, int total) {
    return 'شكوك صح: $correct/$total';
  }

  @override
  String get noSuspicionsRecorded => 'مفيش شكوك متسجلة';

  @override
  String get noAchievements => 'مفيش انجازات';

  @override
  String get achievementSharpestEye => 'العين الثاقبة';

  @override
  String get achievementSharpestEyeDescription => 'أعلى دقة في الشكوك';

  @override
  String get achievementUntouchable => 'الناجي';

  @override
  String get achievementUntouchableDescription => 'كمل للآخر';

  @override
  String get achievementGuardian => 'الحامي';

  @override
  String get achievementGuardianDescription => 'منع هجوم المافيا بالحماية';

  @override
  String get achievementFirstBlood => 'أول ضحية';

  @override
  String get achievementFirstBloodDescription =>
      'أول لاعب مات في الليلة الأولى';

  @override
  String get achievementSurvivors => 'اللي كملوا للآخر';

  @override
  String get achievementSurvivorsDescription => 'فضلوا في اللعبة لحد النهاية';

  @override
  String get historyTitle => 'السجل';

  @override
  String get deleteMatchTitle => 'تمسح المباراة؟';

  @override
  String get deleteMatchBody => 'التحليلات هتتمسح نهائي';

  @override
  String get noPastMatches => 'لسه مفيش مباريات';

  @override
  String get mafiaWon => 'المافيا كسبت';

  @override
  String get townWon => 'الشعب كسب';

  @override
  String get endedWithoutResult => 'خلصت من غير نتيجة';

  @override
  String matchMeta(int players, int nights) {
    return '$players لاعبين · $nights ليالي';
  }

  @override
  String get holdToConfirmIdentity => 'دوس ثانيتين عشان تشوف كارتك';

  @override
  String get swipeToReveal => 'اسحب الكارت في أي اتجاه عشان يتقلب';

  @override
  String get passThePhone => 'سلّم الموبايل';

  @override
  String get phaseNightFalls => 'الضلمة نزلت على البلد… كله يغمّض';

  @override
  String get phaseMorningSomeoneDied => 'نتيجة الليل';

  @override
  String get phaseMorningNobodyDied => 'محدش مات الليلة دي';

  @override
  String get phaseVoting => 'وقت التصويت';

  @override
  String get phaseMafiaWins => 'المافيا خلصت على البلد';

  @override
  String get phaseTownWins => 'الشعب انتصر';

  @override
  String get identityHoldLabel => 'مدة الضغط قبل الكارت';

  @override
  String identityHoldSuffix(int seconds) {
    return '$seconds ثانية';
  }

  @override
  String get startGame => 'ابدأ اللعبة';

  @override
  String get howToPlay => 'إزاي نلعب';

  @override
  String get tapCardHint => 'دوس على أي كارت تعرف بيعمل إيه';

  @override
  String get howToPlayTitle => 'إزاي نلعب';

  @override
  String get rulesTitle => 'قوانين اللعبة';

  @override
  String get rulesGoalTitle => 'هدف اللعبة';

  @override
  String get rulesGoalBody =>
      'المواطنين بيحاولوا يخرجوا المافيا بالتصويت والمافيا بتحاول تقلل عدد المواطنين';

  @override
  String get rulesRolesTitle => 'الأدوار';

  @override
  String get rulesDayTitle => 'مرحلة النهار';

  @override
  String get rulesDayBody =>
      'الصبح بتظهر نتيجة الليل وبعد النقاش كل لاعب بيصوت على مين يخرج';

  @override
  String get rulesNightTitle => 'مرحلة الليل';

  @override
  String get rulesNightBody =>
      'بالليل كل لاعب بيسجل اختياره: المافيا بتختار ضحية والدكتور بيحمي والمحقق بيكشف والمواطن بيسجل شكه';

  @override
  String get rulesWinTitle => 'شروط الفوز';

  @override
  String get rulesWinBody =>
      'المواطنين بيكسبوا لما كل المافيا يخرجوا والمافيا بتكسب لما عددهم يساوي باقي اللاعبين';

  @override
  String get rulesTipsTitle => 'نصايح';

  @override
  String get rulesTipsBody =>
      '— راقب ردود فعل الناس وهما بيتكلموا.\n— متكشفش دورك بسرعة لو إنت محقق أو دكتور.\n— لو إنت مافيا، حاول توجّه الشك لغيرك.\n— الدكتور مينفعش يحمي نفس الشخص مرتين ورا بعض.\n— متبصّش في موبايل حد تاني، ومتسلّمش الموبايل وهو مفتوح على كارت.';

  @override
  String get audioSettingsLabel => 'الصوت';

  @override
  String get muteAllAudio => 'اقفل كل الأصوات';

  @override
  String get scoreEnabledLabel => 'الموسيقى';

  @override
  String get muteNarrator => 'كتم الراوي';

  @override
  String get narratorPlaceholder => 'صوت الراوي هيتسجّل بعدين';

  @override
  String get groupsTitle => 'مين بيلعب؟';

  @override
  String get newGroupAction => 'مجموعة جديدة';

  @override
  String groupMeta(int members, int plays) {
    return '$members لاعبين · لعبتوا $plays مرة';
  }

  @override
  String groupMetaNeverPlayed(int members) {
    return '$members لاعبين · لسه ملعبوش';
  }

  @override
  String get saveGroupPrompt => 'احفظ دول كمجموعة؟';

  @override
  String get saveAction => 'احفظ';

  @override
  String get notNowAction => 'مش دلوقتي';

  @override
  String get groupNameHint => 'اسم المجموعة';

  @override
  String groupNameDefault(int number) {
    return 'مجموعة $number';
  }

  @override
  String get saveGroupTitle => 'اسم المجموعة';

  @override
  String get renameAction => 'غير الاسم';

  @override
  String get renameGroupTitle => 'غير اسم المجموعة';

  @override
  String get deleteGroupTitle => 'حذف المجموعة؟';

  @override
  String get deleteGroupBody => 'هتتشال خالص. المباريات القديمة مش هتتأثر.';

  @override
  String get quickStartAction => 'ابدأ';

  @override
  String get presentAction => 'موجود';

  @override
  String get absentAction => 'مش موجود';

  @override
  String get attendanceHint =>
      'دوس على أي اسم لو مش موجود النهارده. هيفضل في المجموعة.';

  @override
  String playersStillNeeded(int count) {
    return 'لسه $count';
  }

  @override
  String get seatingDragHint => 'دوس مطوّل على الكارت واسحبه عشان تغيّر مكانه';

  @override
  String playingTonight(int count) {
    return 'بيلعبوا النهارده: $count';
  }

  @override
  String get addGuestsToGroupTitle => 'تضيفهم للمجموعة؟';

  @override
  String addGuestsToGroupBody(String names, String group) {
    return '$names لعبوا النهارده ومش في $group.';
  }

  @override
  String get saveGroupOrderTitle => 'تحفظ ترتيب اللاعبين؟';

  @override
  String saveGroupOrderBody(String group) {
    return 'ترتيب اللاعبين في $group اتغير';
  }

  @override
  String get addAction => 'ضيف';

  @override
  String get onboardingTitle => 'أول جولة';

  @override
  String get onboardingNext => 'كمل';

  @override
  String get onboardingStart => 'ابدأ أول مباراة';

  @override
  String get onboardingReadRules => 'القواعد بالتفصيل';

  @override
  String onboardingProgress(int current, int total) {
    return 'كارت $current من $total';
  }

  @override
  String get onboardingStoryTitle => 'الحكاية';

  @override
  String get onboardingStoryBody =>
      'لعبة أدوار سرية فريق المواطنين ضد فريق المافيا';

  @override
  String get onboardingRolesTitle => 'الأدوار';

  @override
  String get onboardingRolesBody =>
      'كل لاعب ليه كارت واحد دوس على الكارت عشان تعرف دوره';

  @override
  String get onboardingNightTitle => 'الليل';

  @override
  String get onboardingNightBody =>
      'المافيا بتختار ضحية والدكتور بيحمي والمحقق بيكشف والمواطن بيسجل شكه';

  @override
  String get onboardingDayTitle => 'النهار';

  @override
  String get onboardingDayBody =>
      'الصبح بتظهر نتيجة الليل وبعد النقاش بيبدأ التصويت';

  @override
  String get onboardingPassTitle => 'الموبايل';

  @override
  String get onboardingPassBody =>
      'دوس ثانيتين على اسمك واسحب الكارت عشان تشوفه الكارت بيتقفل لوحده قبل ما تسلم الموبايل';

  @override
  String get onboardingSecrecyTitle => 'السرّ محفوظ';

  @override
  String get onboardingSecrecyBody =>
      'لو قفلت التطبيق وقت دورك هترجع لشاشة اسمك النتيجة الخاصة مش بتظهر تاني';

  @override
  String get onboardingWinTitle => 'الفوز';

  @override
  String get onboardingWinBody =>
      'المواطنين بيكسبوا لما كل المافيا يخرجوا والمافيا بتكسب لما عددهم يساوي باقي اللاعبين';

  @override
  String get traceLabel => 'الأثر';

  @override
  String get traceNone => 'الليلة دي ماسابتش أي أثر';

  @override
  String traceLastSuspicion(String victim, String target) {
    return 'آخر حاجة سجّلها $victim: كان شاكك في «$target»';
  }

  @override
  String get traceSomeoneSurvived => 'حد اتحمى الليلة دي… ونجا';

  @override
  String traceAgreement(int count) {
    return '$count لاعبين شكّوا في نفس الشخص الليلة دي';
  }

  @override
  String traceShift(int count) {
    return '$count غيّر شكّه الليلة دي';
  }

  @override
  String get traceShadow => 'فيه لاعب لسه محدش شك فيه ولا مرة';

  @override
  String get traceSilence => 'فيه لاعب رفض يسجّل شكّه الليلة دي';

  @override
  String get traceCircle => 'اتنين شاكّين في بعض';

  @override
  String get traceConsensus => 'أغلب الطاولة شكّت في نفس الشخص';

  @override
  String get openingRoundTitle => 'اسم واحد';

  @override
  String get openingRoundBody => 'اختار اسم قبل ما الوقت يخلص';

  @override
  String openingRoundPrompt(String name) {
    return 'مين شاكك فيه، يا $name؟';
  }

  @override
  String get confrontationLabel => 'المواجهة';

  @override
  String get confrontationExplain => 'ردك';

  @override
  String get confrontationDone => 'خلصت';

  @override
  String confrontationC1(String x, String y) {
    return 'قلت إنك شاكك في $x، وصوّت لـ$y';
  }

  @override
  String get confrontationC4 => 'محدش شك فيك لحد دلوقتي';

  @override
  String confrontationC5(String x, int count) {
    return 'انت و$x صوتوا نفس التصويت $count مرات';
  }

  @override
  String get confrontationC6 => 'انت أقل واحد اتكلم في الماتش. ردك؟';

  @override
  String get confrontationC7 => 'آخر واحد مات كان شاكك فيك. ردك؟';

  @override
  String confrontationC8(String x) {
    return 'بتهمس لـ$x كل يوم ليه؟';
  }

  @override
  String get confrontationC11 => 'حد حاول يوصلك وماعرفش';

  @override
  String get whisperLabel => 'الهمس';

  @override
  String whisperFrom(String name) {
    return 'من $name';
  }

  @override
  String get whisperCompose => 'ابعت همسة';

  @override
  String get whisperPickRecipient => 'لمين؟';

  @override
  String get whisperBodyHint => 'لغاية 120 حرف';

  @override
  String get whisperSend => 'ابعت';

  @override
  String get whisperSent => 'اتبعتت';

  @override
  String get whisperAlreadySentToday => 'بعت همستك النهارده';

  @override
  String get whisperSilencedToday => 'المتسكّت مايهمسش النهارده';

  @override
  String get whisperUndelivered => 'الهمسة ماوصلتش';

  @override
  String whisperGraphTitle(int day) {
    return 'همسات النهار $day';
  }

  @override
  String get whisperGraphEmpty => 'محدش همس النهارده';

  @override
  String whisperNobodySent(String names) {
    return '($names مابعتوش)';
  }

  @override
  String get whisperArrow => '‹';

  @override
  String whisperTooLong(int count) {
    return 'زايد $count حرف';
  }

  @override
  String get whisperLanguageWarning => 'الرسالة فيها لفظ مسيء تبعتها؟';

  @override
  String get whisperReport => 'امنع همسات اللاعب';

  @override
  String get whisperReported => 'مش هتوصلك همسات من اللاعب ده';

  @override
  String get informationEngineSection => 'معلومات المباراة';

  @override
  String get settingTrace => 'الأثر';

  @override
  String get settingTraceHint => 'معلومة من أحداث المباراة لو فيه أثر متاح';

  @override
  String get settingConfrontation => 'المواجهة';

  @override
  String get settingConfrontationHint => 'سؤال مبني على اللي حصل في المباراة';

  @override
  String get settingOpeningRound => 'اختيار اسم في أول يوم';

  @override
  String get settingOpeningRoundHint => '10 ثواني لكل لاعب';

  @override
  String get settingWhisper => 'الهمس';

  @override
  String get settingWhisperHint => 'رسالة خاصة واحدة في اليوم';

  @override
  String get settingRevealWhispers => 'اكشف محتوى الهمسات بعد المباراة';

  @override
  String get settingRevealWhispersHint =>
      'بعد ما الماتش يخلص، كل اللي في الأوضة يقروا الهمسات ونصها. اللاعبين بيشوفوا ده في اللوبي وقبل ما يهمسوا.';

  @override
  String get onlineMatch => 'العب أونلاين';

  @override
  String get onlineCreateRoom => 'اعمل أوضة';

  @override
  String get onlineQuickMatch => 'العب مع ناس دلوقتي';

  @override
  String get onlineQuickMatchHint =>
      'هندخلك أوضة عامة فيها ناس مستنية، أو نحطك في الطابور لحد ما يكمل العدد';

  @override
  String get onlineJoinRoom => 'ادخل أوضة';

  @override
  String get onlineCreateRoomHint => 'هتاخد كود وتبعته للباقي';

  @override
  String get onlineJoinRoomHint => 'معاك كود من حد؟';

  @override
  String get onlineRoomCode => 'كود الأوضة';

  @override
  String get onlineRoomCodeHint => 'ست خانات';

  @override
  String get onlineShareCode => 'ابعت الكود';

  @override
  String get onlineWaitingForPlayers => 'مستني اللاعبين';

  @override
  String get onlineStartMatch => 'يلا نبدأ';

  @override
  String get onlineConnecting => 'بنرجع الاتصال';

  @override
  String get onlineDisconnected => 'مفيش اتصال';

  @override
  String get onlineNotConnected => 'غير متصل';

  @override
  String onlineHostLeft(String name) {
    return 'صاحب الأوضة خرج. $name بقى هو المسؤول دلوقتي.';
  }

  @override
  String get onlineRoomFull => 'الأوضة مليانة';

  @override
  String get onlineRoomFinished => 'المباراة دي خلصت';

  @override
  String get onlineAlreadySeated => 'إنت لسه في ماتش شغال';

  @override
  String get onlineLeaveTableTitle => 'تسيب ماتشك؟';

  @override
  String get onlineLeaveTableBody =>
      'إنت لسه في ماتش شغال. لو دخلت الأوضة دي، هتخرج منه والشلة هتكمل من غيرك.';

  @override
  String get onlineLeaveTableConfirm => 'اخرج وادخل';

  @override
  String get onlineRoomNotFound => 'مفيش أوضة بالكود ده';

  @override
  String get onlineUnreachable => 'مش قادرين نتصل جرب تاني';

  @override
  String get onlineProjectPaused => 'الأونلاين مش متاح دلوقتي جرب كمان دقيقة';

  @override
  String get onlinePlayOffline => 'العب أوفلاين';

  @override
  String get onlineHeadphonesWarning =>
      'لو قاعدين في نفس الأوضة، استخدموا سماعات';

  @override
  String get voiceMicOff => 'المايك مقفول';

  @override
  String get voiceMuteMe => 'اقفل المايك';

  @override
  String get voiceUnmuteMe => 'افتح المايك';

  @override
  String get voiceSelfMuted => 'قافل مايكك';

  @override
  String get voiceMicOn => 'المايك شغال';

  @override
  String get voiceTextMode => 'الصوت مش متاح';

  @override
  String get voiceMicDenied => 'اسمح بالمايك عشان تتكلم';

  @override
  String get whoAreYou => 'مين فيكم؟';

  @override
  String get onlineYourName => 'اسمك في اللعبة';

  @override
  String get onlineHostBadge => 'المسؤول';

  @override
  String get onlineYou => 'أنت';

  @override
  String get onlineNeedFivePlayers => 'محتاجين 5 لاعبين على الأقل';

  @override
  String get onlineLeave => 'اخرج من الأوضة';

  @override
  String get onlineCodeCopied => 'الكود اتنسخ';

  @override
  String get onlinePublicRooms => 'أوض عامة';

  @override
  String get onlinePublicRoomsHint => 'ادخل أوضة مفتوحة من غير كود';

  @override
  String get onlineNoPublicRooms => 'مفيش أوض عامة مفتوحة دلوقتي';

  @override
  String publicRoomSeats(int players, int capacity) {
    return '$players/$capacity لاعب';
  }

  @override
  String publicRoomMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ناقص $count لاعب عشان المضيف يقدر يبدأ',
      few: 'ناقص $count لاعبين عشان المضيف يقدر يبدأ',
      two: 'ناقص لاعبين عشان المضيف يقدر يبدأ',
      one: 'ناقص لاعب واحد عشان المضيف يقدر يبدأ',
    );
    return '$_temp0';
  }

  @override
  String get publicRoomReady => 'العدد كفاية — البداية بقرار المضيف';

  @override
  String get publicRoomFullStatus => 'مليانة';

  @override
  String get publicRoomsStale =>
      'مش قادرين نحدّث القايمة دلوقتي. اللي قدامك آخر نسخة وصلتنا وممكن تكون قديمة.';

  @override
  String get publicRoomsUnavailable =>
      'مش قادرين نوصل للسيرفر عشان نجيب الأوض. هنحاول تاني لوحدنا.';

  @override
  String get onlineRoomStarted =>
      'الأوضة دي بدأت خلاص. اختار أوضة تانية من القايمة.';

  @override
  String onlinePublicRoomPlayers(int count) {
    return '$count لاعب';
  }

  @override
  String get onlineUntitledRoom => 'أوضة من غير اسم';

  @override
  String get onlineRoomSettings => 'إعدادات الأوضة';

  @override
  String get onlineSettingsRoom => 'الأوضة';

  @override
  String get onlineSettingsVoice => 'الصوت';

  @override
  String get onlineSettingsPlay => 'اللعب';

  @override
  String get onlineSettingsInfo => 'المعلومات';

  @override
  String get onlineRoomVisibility => 'نوع الأوضة';

  @override
  String get onlineRoomVisibilityHint =>
      'الخاصة بالكود بس. العامة بتظهر في القايمة لأي حد.';

  @override
  String get onlineRoomPrivate => 'خاصة';

  @override
  String get onlineRoomPublic => 'عامة';

  @override
  String get onlineRoomTitle => 'اسم الأوضة';

  @override
  String get onlineRoomTitleHint => 'الاسم اللي هيشوفه الناس في القايمة.';

  @override
  String get onlineMaxPlayers => 'أقصى عدد لاعبين';

  @override
  String get onlineMaxPlayersHint => 'الأوضة بتتقفل لما العدد ده يكتمل.';

  @override
  String get onlineVoiceEnabled => 'الصوت';

  @override
  String get onlineVoiceEnabledHint => 'من غيره المباراة شغالة عادي بالكتابة.';

  @override
  String get onlineMuteAtNight => 'كتم الكل عند الليل';

  @override
  String get onlineMuteAtNightHint => 'الصوت في الليل بيقول مين صاحي.';

  @override
  String get onlineSpeakDuration => 'مدة الكلام';

  @override
  String get onlineSpeakDurationHint => 'الوقت اللي كل واحد بيتكلم فيه لوحده.';

  @override
  String get onlineDiscussDuration => 'مدة النقاش';

  @override
  String get onlineDiscussDurationHint => 'الوقت المفتوح قبل التصويت.';

  @override
  String get onlineOpenVoting => 'تصويت مكشوف';

  @override
  String get onlineOpenVotingHint =>
      'الكل بيشوف صوت مين راح لمين قبل ما القفل ينزل.';

  @override
  String get onlineTrace => 'الأثر';

  @override
  String get onlineTraceHint => 'الصبح بيقول أثر واحد عن حركة الليل.';

  @override
  String get onlineConfrontation => 'المواجهة';

  @override
  String get onlineConfrontationHint =>
      'اتنين بيتواجهوا قدام الأوضة قبل التصويت.';

  @override
  String get onlineWhispers => 'الهمسات';

  @override
  String get onlineWhispersHint =>
      'رسالة خاصة لواحد بس، والأوضة بتعرف إنها اتبعتت.';

  @override
  String get onlineSeconds => 'ثانية';

  @override
  String get onlineMinutes => 'دقايق';

  @override
  String get onlineLinkCopied => 'لينك الأوضة اتنسخ';

  @override
  String get onlineWaitingForHost => 'مستني المسؤول';

  @override
  String onlineRoleSkipped(String role) {
    return '$role مش هيدخل الماتش ده: العدد لسه قليل.';
  }

  @override
  String get voiceTakeFloor => 'اتكلم';

  @override
  String get voiceYieldFloor => 'خلصت';

  @override
  String get voiceFloorTaken => 'فيه لاعب بيتكلم دلوقتي';

  @override
  String get onlineWeatherConnecting => 'بنتصل';

  @override
  String get onlineWeatherReconnecting => 'بنرجع الاتصال';

  @override
  String get onlineWeatherUnreachable => 'مفيش اتصال هنكمل لما يرجع';

  @override
  String get onlineCopy => 'نسخ';

  @override
  String get onlineShare => 'مشاركة';

  @override
  String onlinePlayersOfMax(int count, int max) {
    return '$count / $max لاعبين';
  }

  @override
  String get onlineVoiceConnecting => 'الصوت: بيتصل…';

  @override
  String get onlineVoiceConnected => 'الصوت: متصل';

  @override
  String get onlineVoiceUnavailable => 'الصوت مش متاح والمباراة شغالة';

  @override
  String onlineShareInvite(String code) {
    return 'العب معانا مافيا. كود الأوضة: $code';
  }

  @override
  String get onlineReferralOffer =>
      'ادعي صاحب جديد: انت +100 وهو +50 لما يخلّص أول ماتش';

  @override
  String get onlineGhostRule => 'اللي بيخرج ما يتكلمش مع اللي لسه لاعب';

  @override
  String onlineChosen(String name) {
    return 'اخترت: $name';
  }

  @override
  String onlineUpNext(String names) {
    return 'بعدها: $names';
  }

  @override
  String get onlineLeftRoom => 'خرج';

  @override
  String onlineNewHost(String name) {
    return '$name بقى الهوست';
  }

  @override
  String get onlineCloseRoom => 'اقفل الأوضة';

  @override
  String get onlineCloseRoomBody => 'الأوضة هتقفل لكل اللي فيها. أكيد؟';

  @override
  String get onlineCloseRoomConfirm => 'اقفلها على الكل';

  @override
  String get onlineRoomClosed => 'الهوست قفل الأوضة';

  @override
  String get onlineKick => 'اطرد';

  @override
  String get onlineMute => 'اكتم';

  @override
  String get onlineUnmute => 'شيل الكتم';

  @override
  String get onlineKickedByHost => 'الهوست طردك من الأوضة';

  @override
  String onlineWaitingForCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لسه $count بيشوفوا كروتهم',
      two: 'لسه اتنين بيشوفوا كروتهم',
      one: 'لسه واحد بيشوف كارته',
    );
    return '$_temp0';
  }

  @override
  String get onlineFloorOpen => 'الكلام مفتوح، اطلب الدور';

  @override
  String onlineRaisedHands(String names) {
    return 'رافعين إيدهم: $names';
  }

  @override
  String get onlineRaiseHand => 'دوري';

  @override
  String get onlineHandRaised => 'إيدك مرفوعة';

  @override
  String get onlineSeeRoles => 'شوف الأدوار';

  @override
  String onlineRosterOf(int index, int total) {
    return '$index من $total';
  }

  @override
  String get onlinePickFromTable => 'اختار لاعب';

  @override
  String get onlineWaitingForTheRest => 'مستني باقي اللاعبين';

  @override
  String get onlineConfirmHold => 'دوس ثانيتين عشان تأكد';

  @override
  String get confrontationSilent => 'مفيش رد';

  @override
  String get confrontationAudience => 'بتسمع';

  @override
  String get settingVoteVisibility => 'التصويت';

  @override
  String get settingOpenVoting => 'تصويت مكشوف';

  @override
  String get settingSecretVoting => 'تصويت سري';

  @override
  String get settingOpenVotingHint => 'الأصوات بتظهر للكل أول بأول';

  @override
  String get witnessTitle => 'الشاهد';

  @override
  String get witnessEliminated => 'خرجت من الماتش';

  @override
  String get witnessSpectating => 'بتتفرج';

  @override
  String get witnessTabTable => 'الترابيزة';

  @override
  String get witnessTabChat => 'الخارجين';

  @override
  String get witnessTabPrediction => 'توقعك';

  @override
  String get witnessTabRecord => 'اختياراتك';

  @override
  String get witnessChatHint => 'اكتب للخارجين…';

  @override
  String get witnessChatEmpty => 'مفيش كلام لسه';

  @override
  String get witnessChatWalled => 'اللي لسه لاعب مش هيشوف الكلام ده';

  @override
  String get witnessChatSend => 'ابعت';

  @override
  String get witnessPredictionWinner => 'مين هيكسب؟';

  @override
  String get witnessPredictionMafia => 'ومين المافيا؟';

  @override
  String get witnessPredictionLock => 'أكد توقعك';

  @override
  String get witnessPredictionLocked => 'توقعك اتسجل';

  @override
  String witnessPredictionScore(int correct, int total) {
    return 'توقعاتك الصح: $correct من $total';
  }

  @override
  String get witnessRecordEmpty => 'مفيش اختيارات متسجلة';

  @override
  String get onlineIntroPhoneTitle => 'دورك على شاشتك';

  @override
  String get onlineIntroPhoneBody =>
      'كارتك واختياراتك بيظهروا ليك بس كل واحد بيلعب من جهازه بكود الغرفة؛ الأوفلاين جهاز واحد بيتنقل بينكم ومن غير إنترنت.';

  @override
  String get onlineIntroNightTitle => 'الليل للكل في نفس الوقت';

  @override
  String get onlineIntroNightBody =>
      'اختار قبل ما العداد يخلص بالنهار تناقشوا وصوّتوا؛ المافيا تكسب لما عددها يبقى قد باقي الأحياء، والمواطنين يكسبوا بخروج كل المافيا. الصوت اختياري، واللعبة بتكمل من غيره.';

  @override
  String get onlineIntroWhisperTitle => 'رسالة خاصة';

  @override
  String get onlineIntroWhisperBody =>
      'الكل بيشوف مين بعت لمين والمستلم بس بيقرا الرسالة الرسائل الخاصة للأونلاين بس، ومش موجودة في الأوفلاين.';

  @override
  String get onlineIntroWitnessTitle => 'بعد الخروج';

  @override
  String get onlineIntroWitnessBody =>
      'تقدر تتابع المباراة وتكتب للاعبين اللي خرجوا ده متاح أونلاين؛ في الأوفلاين اللاعب اللي خرج مش بيمسك الجهاز تاني أثناء اللعب.';

  @override
  String get onlineIntroSkip => 'تخطي';

  @override
  String get onlineIntroStart => 'يلا';

  @override
  String get modeTitle => 'هتلعب إيه؟';

  @override
  String get modeSubtitle => 'تقدروا تغيّروها المرة الجاية.';

  @override
  String get modeOnePhoneTitle => 'مع صحابك';

  @override
  String get modeOnePhoneBody => 'موبايل واحد، من 5 لـ15 لاعب';

  @override
  String get modeOnlineTitle => 'أونلاين';

  @override
  String get modeOnlineBody => 'كل واحد من موبايله، من 5 لـ10';

  @override
  String get modeNoServer => 'الأونلاين مش متاح في النسخة دي';

  @override
  String get bulletMafia => 'الليلة الهادية';

  @override
  String get bulletDoctor => 'حماية النفس مرة';

  @override
  String testimonyGiven(String name, String suspect) {
    return 'شهادة $name: شكه كان على $suspect الليلة اللي فاتت.';
  }

  @override
  String testimonyNobody(String name) {
    return 'شهادة $name: ماشكش في حد الليلة اللي فاتت.';
  }

  @override
  String fileOpenedTitle(String name) {
    return '$name فتح الملف.';
  }

  @override
  String fileOpenedEntry(String name, String role) {
    return '$name — $role';
  }

  @override
  String get fileOpenedEmpty => 'الملف كان فاضي.';

  @override
  String get hintTalkers => 'اللي بيتكلم كتير مش دايمًا اللي بيخبّي.';

  @override
  String get hintQuickAgreement =>
      'خلي بالك مين بيوافق على طول من غير ما يفكر.';

  @override
  String get hintSilence => 'الصمت مش دليل. بس هو معلومة.';

  @override
  String get hintChangesMind => 'مين بيغيّر رأيه بسرعة لما يتضغط؟';

  @override
  String get hintEarlyAccuser => 'المافيا الشاطرة بتتهم بدري عشان تبان بريئة.';

  @override
  String get hintMajorityComfort =>
      'التصويت مع الأغلبية مريح. وده بالظبط اللي بيعتمدوا عليه.';

  @override
  String get hintWhoBenefited => 'مين استفاد من اللي مات امبارح؟';

  @override
  String get hintMafiaSuspicionSpreads =>
      'متقتلش اللي بيشك فيك على طول — شكه هيتنشر';

  @override
  String get hintMafiaQuietNight =>
      'الليلة الهادية بتجوّع الطاولة من المعلومات';

  @override
  String get hintMafiaSpeak => 'اتكلم. المافيا الساكتة بتموت';

  @override
  String get hintDoctorNoRepeat => 'متحميش نفس الشخص مرتين ورا بعض';

  @override
  String get hintDoctorSelf => 'حماية النفس معاك مرة واحدة — استناها';

  @override
  String get hintDoctorSaveReveals =>
      'لو نجحت في الحماية، المافيا هتعرف إن فيه دكتور';

  @override
  String get hintDetectiveInvestigateLoud =>
      'حقق في اللي بيتكلم كتير، مش في اللي ساكت';

  @override
  String get hintCitizenSuspicionCounts => 'شكك مش رايح على فاضي — بيتسجّل';

  @override
  String coachStuckOnInnocent(String name, int count) {
    return 'شكيت في $name $count ليالي وهو مواطن. جرب تغيّر رأيك أسرع لما الدليل ما يجيش.';
  }

  @override
  String coachConformity(int count, int total) {
    return 'صوّت مع الأغلبية $count من $total. جرب تكوّن رأيك قبل ما تسمع الباقي.';
  }

  @override
  String coachUnusedBullet(String bullet) {
    return 'ماستخدمتش «$bullet». كانت معاك من أول ليلة.';
  }

  @override
  String get coachNeverWhispered => 'ماهمستش ولا مرة. الهمسة بتبني تحالفات.';

  @override
  String coachAbandonedRead(String name) {
    return 'كنت شاكك في $name من أول الليالي وهو كان مافيا — وبعدين سبته. ثق في قراءتك الأولى.';
  }

  @override
  String coachQuiet(int seconds) {
    return 'اتكلمت $seconds ثانية في المباراة كلها — من أقل اللي اتكلموا. الصمت بيخلي الطاولة تشك فيك.';
  }

  @override
  String get coachSurvivedAsMafia => 'عشت للآخر من غير ما الطاولة تمسكك.';

  @override
  String get coachingTitle => 'كان ممكن';

  @override
  String get coachingEmpty => 'مفيش حاجة تتقال. لعبتها زي ما جت.';

  @override
  String get presetFast => 'سريعة';

  @override
  String get presetClassic => 'كلاسيكية';

  @override
  String get presetBrutal => 'قاسية';

  @override
  String get presetCustom => 'مخصصة';

  @override
  String get presetFastHint => 'وقت أقل وقواعد أبسط';

  @override
  String get presetClassicHint => 'كل القواعد شغالة ووقت نقاش كامل';

  @override
  String get presetBrutalHint => 'من غير دكتور ولا همس، ووقت أقصر';

  @override
  String get presetLabel => 'نمط اللعب';

  @override
  String get settingPressureCurve => 'وقت أقل مع خروج اللاعبين';

  @override
  String get settingPressureCurveHint =>
      'مدة الكلام والنقاش بتقل مع عدد اللاعبين';

  @override
  String get settingTabletopPresentation => 'الموبايل في النص';

  @override
  String get settingTabletopPresentationHint =>
      'يكبّر الكلام والوقت في الشاشات العامة عشان الكل يشوفهم من بعيد';

  @override
  String get settingDiscussionSeconds => 'مدة النقاش';

  @override
  String get settingPlayHints => 'تلميحات اللعب';

  @override
  String get settingCoaching => '«كان ممكن» بعد المباراة';

  @override
  String get settingRevealVictimRole => 'دور ضحية الليل';

  @override
  String get settingRevealVictimRoleHint => 'اظهار دور اللاعب اللي مات بالليل';

  @override
  String victimWasRole(String name, String role) {
    return '$name كان $role.';
  }

  @override
  String get nightSpecialMafia => 'مش هقتل الليلة';

  @override
  String get nightSpecialSilencer => 'سكّت نفسك بكرة';

  @override
  String get nightSpecialDoctor => 'احمي نفسك حالا';

  @override
  String get nightSpecialDetective => 'مش هحقق الليلة';

  @override
  String get nightSpecialElder => 'مش شاكك الليلة';

  @override
  String get nightSpecialSniper => 'مش هضرب الليلة';

  @override
  String get nightSpecialCitizen => 'مش شاكك الليلة';

  @override
  String get nightElderRevealTile => 'اكشف نفسي الصبح';

  @override
  String get nightElderRevealNote => 'الصبح الكل هيعرف إنك الشيخ';

  @override
  String get nightElderRevealUndo => 'إلغاء';

  @override
  String morningElderRevealed(String name) {
    return '$name كشف نفسه: شيخ الصالحين';
  }

  @override
  String get morningElderWeight => 'صوته بـ 3 أصوات لحد آخر الماتش';

  @override
  String get bulletSniper => 'طلقة القناص';

  @override
  String get silencedCannotVote => 'إنت متسكّت النهارده — مينفعش تصوّت';

  @override
  String get continueLabel => 'كمّل';

  @override
  String silencedAnnouncement(String name) {
    return '$name متسكّت النهارده';
  }

  @override
  String get elderRevealAction => 'اكشف للترابيزة';

  @override
  String get elderRevealedMark => 'شيخ مكشوف · صوته ×3';

  @override
  String get myCard => 'كارتي';

  @override
  String get settingSilencer => 'مافيا التسكيت';

  @override
  String get settingSilencerHint =>
      'واحد من المافيا بيسكّت بدل ما يقتل، ومحتاج مافيا اتنين على الأقل.';

  @override
  String get settingElder => 'شيخ الصالحين';

  @override
  String get settingElderHint =>
      'مواطن يقدر يكشف نفسه بالليل من 6 لاعبين، والصبح صوته يبقى بـ 3.';

  @override
  String get settingSniper => 'القناص';

  @override
  String get settingSniperHint =>
      'مواطن معاه طلقة واحدة من 7 لاعبين، ولو أخطأ الاتنين بيخرجوا.';

  @override
  String get settingsSectionPace => 'وقت اللعب';

  @override
  String get settingsSectionInformation => 'قواعد ومعلومات';

  @override
  String get settingsSectionReveal => 'اظهار الأدوار والرسائل';

  @override
  String get settingsSectionVoting => 'التصويت';

  @override
  String get settingsSectionAudio => 'الصوت';

  @override
  String get settingsOnlineOnly => 'في الأونلاين بس';

  @override
  String get settingSpeechSecondsHint => 'في النقاش بالدور';

  @override
  String get settingDiscussionSecondsHint => 'في النقاش الحر';

  @override
  String get settingIdentityHoldHint =>
      'نفس المدة لكل لاعب، عشان طول الدور ميقولش على الدور.';

  @override
  String get settingDiscussionModeHint => 'بالدور لكل لاعب وقت محدد';

  @override
  String get settingAbstainHint => 'تقدر تعدي من غير ما تصوت لحد';

  @override
  String get settingPlayHintsHint =>
      'سطر قصير في اللوبي والإعدادات بس. ولا حاجة جوه المباراة.';

  @override
  String get settingCoachingHint =>
      'بعد ما تخلصوا، التطبيق بيقول لكل واحد كان ممكن يعمل إيه.';

  @override
  String get settingMuteAllHint => 'الموسيقى والمؤثرات';

  @override
  String minutesSuffix(int minutes) {
    return '$minutes د';
  }

  @override
  String whisperFromTitle(String name) {
    return 'همسة من «$name»';
  }

  @override
  String get whisperDismiss => 'تمام';

  @override
  String get playerMale => 'ولد';

  @override
  String get playerFemale => 'بنت';

  @override
  String timelineMafiaVoteFemale(String actor, String target) {
    return '$actor صوتت على $target';
  }

  @override
  String timelineProtectFemale(String actor, String target) {
    return '$actor حمت $target';
  }

  @override
  String timelineInvestigateFemale(String actor, String target) {
    return '$actor كشفت $target';
  }

  @override
  String timelineSuspectFemale(String actor, String target) {
    return '$actor شكت في $target';
  }

  @override
  String get onlineDiscardResume => 'انسى الأوضة';

  @override
  String get onlineStorageWarning =>
      'الجهاز مش قادر يحفظ. اللعبة شغالة عادي، بس ممكن ما يرجّعكش للأوضة لوحده ولا يحتفظ بالنتيجة.';

  @override
  String get safetyTitle => 'الخصوصية وحذف البيانات';

  @override
  String get safetyPolicy =>
      'المطوّر: Eyad Syam\nالدعم: eyadsyam124@gmail.com\n\nاللعب المحلي بيفضل على جهازك. الأونلاين يستخدم معرّفًا عشوائيًا والبروفايل وأفعال الماتش والرسائل. العملات والمكافآت والمحتوى المفتوح بيتحفظوا مع الهوية دي لحد الحذف. الصوت اختياري ومشفّر أثناء النقل واللعبة مبتسجلوش. خدمات التشغيل بتعالج بيانات الاتصال اللازمة للأونلاين. الإيميل بيتجمع بس لو اخترت تسجّل دخول بالإيميل.\n\nالإعلانات (أندرويد): Google AdMob ممكن يعرض إعلان عند فتح اللعبة أو لما ترجعلها بعد غياب طويل، وإعلان بملء الشاشة بين الماتشات — قبل ما تدخل أوضة، ولما تسيب ماتش خلص، وقبل توزيع الأدوار وبعد النتيجة في اللعب على موبايل واحد، أو أحيانًا وإنت بتتنقل بين القوايم بعد كام دقيقة من غير إعلان (أبدًا في نص الماتش ولا والموبايل بيتلف، بحد أقصى 40 في اليوم وبينهم 90 ثانية على الأقل)، وبانر صغير عليه علامة إعلان في شاشات الانتظار زي لوبي الأونلاين وسجل الماتشات والبروفايل (أبدًا أثناء اللعب)، وإعلانات مكافأة اختيارية بس لما تختار تتفرج عليها، بعد ماتش أونلاين مكتمل (عشان تضاعف عملاته أو تخليها 3 أضعاف) وفي الخزنة. عشان يعرض الإعلانات ويمنع الاحتيال، مكتبة إعلانات Google بتجمع عنوان الإنترنت والتفاعل مع الإعلانات والتطبيق وبيانات الأعطال ومعرّفات الجهاز زي Advertising ID. تقدر تغيّر موافقة الإعلانات من الإعدادات، من «اختيارات خصوصية الإعلانات». الشراء في نسخة Play بيتم عن طريق Google Play Billing، وبنستلم رقم الطلب والمنتج ورمز الشراء عشان نتحقق منه، أو بتحويل إنستا باي / فودافون كاش، وفيه بترفع صورة التحويل واسم المحوِّل للمراجعة اليدوية (بيتخزنوا بشكل خاص، والصورة بتتمسح بعد 90 يوم من المراجعة).\n\nالغرف المنتهية مؤهلة للحذف بعد 24 ساعة، والهويات القديمة من غير غرف بتتحذف مع دورة التنظيف. تقدر تطلب حذف بيانات الأونلاين هنا؛ إرسال الطلب مش معناه إن الحذف اكتمل. من خارج التطبيق استخدم saidalmafia.com/delete-data مع معرّفك أو رقم الطلب. متبعتش كلمة سر أو مفتاح وصول.\n\nممنوع التحرش والتهديد والكراهية والمحتوى الجنسي واستغلال الأطفال ومشاركة المعلومات الخاصة. بلّغ عن اللاعب أو اسم الغرفة أو الرسالة المسيئة. الحظر يخفي رسائله الخاصة ويكتم صوته عندك؛ أفعال اللعبة العامة تفضل ظاهرة. المطوّر بيراجع البلاغات وهي مش بتظهر للاعبين.';

  @override
  String get safetyAgree => 'أوافق على قواعد الاستخدام';

  @override
  String get safetyConsentTitle => 'قبل اللعب أونلاين';

  @override
  String get safetyConsentBody =>
      'ممنوع الإساءة والتحرّش والكراهية والمحتوى الجنسي ومشاركة البيانات الخاصة. تقدر تبلغ وتحظر من زر الأمان. الصوت اختياري؛ راجع الخصوصية في الإعدادات لمعرفة البيانات المستخدمة.';

  @override
  String get safetyReport => 'إرسال بلاغ';

  @override
  String get safetyBlock => 'حظر رسائل وصوت اللاعب';

  @override
  String get safetyRoom => 'اسم الغرفة أو محتواها';

  @override
  String get safetyDetails => 'وصف الإساءة أو الرسالة (بدون أسرار الدور)';

  @override
  String get safetyReceipt => 'تم استلام الطلب. احتفظ بالرقم:';

  @override
  String get safetyFailed => 'الطلب لم يُرسل. حاول مرة أخرى أو راسل الدعم.';

  @override
  String get safetyDelete => 'طلب حذف بيانات الأونلاين';

  @override
  String get safetyDeleteConfirm =>
      'سيتم إرسال طلب لحذف هويتك المجهولة وبيانات الأونلاين المرتبطة بها. سيُراجع المطوّر الطلب خلال 30 يومًا. نسخ اللاعبين على أجهزتهم منفصلة؛ البلاغات اللازمة لمنع الإساءة قد تُحتفظ بها لفترة محدودة. ملفاتك المحلية لا تُحذف بهذا الطلب.';

  @override
  String get safetyIdentity => 'عرض معرّف بياناتي';

  @override
  String get safetyBlocked => 'تم الحظر عندك.';

  @override
  String get safetyNoRoom => 'الإبلاغ والحظر متاحان داخل الغرفة.';

  @override
  String get safetyTools => 'الإبلاغ والحظر';

  @override
  String get onlineWelcome => 'الكراسي جاهزة. ناقصكم أنتم.';

  @override
  String get languageLabel => 'اللغة';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get onlineNewRoomsPaused =>
      'إنشاء الغرف متوقف مؤقتًا. ما زال بإمكانك الانضمام لغرفة موجودة أو اللعب بدون إنترنت.';

  @override
  String get helpTitle => 'المساعدة والأسئلة الشائعة';

  @override
  String get helpIntro =>
      'إجابات سريعة عن اللعب والغرف الأونلاين والأمان وبياناتك.';

  @override
  String get helpPlayQuestion => 'الماتش بيمشي إزاي؟';

  @override
  String get helpPlayAnswer =>
      'اللعبة بتوزع الأدوار السرية وبتدير مراحل الليل والنهار وبتحسب التصويت. أهل البلد يحاولوا يكتشفوا المافيا، والمافيا تحاول تفضل لحد ما عددها يساوي أو يزيد عن أهل البلد. الهوست يقدر يراجع القواعد قبل البداية.';

  @override
  String get helpOnlineQuestion => 'الغرف الأونلاين بتشتغل إزاي؟';

  @override
  String get helpOnlineAnswer =>
      'اعمل غرفة وابعت الكود لصحابك، ادخل بكود، أو اختار غرفة عامة. السيرفر بيدير الماتش، ولو الهوست خرج التحكم بينتقل للاعب متصل تاني.';

  @override
  String get helpVoiceQuestion => 'الصوت إجباري؟';

  @override
  String get helpVoiceAnswer =>
      'لا. الصوت اختياري واللعبة مبتسجلوش. لو إذن الميكروفون أو نقل الصوت فشل، الماتش يكمل بأزرار اللعبة والنص المنظم.';

  @override
  String get helpReconnectQuestion => 'أعمل إيه لو الاتصال قطع؟';

  @override
  String get helpReconnectAnswer =>
      'افتح اللعبة تاني على نفس الجهاز واستخدم «كمّل الغرفة» لما تظهر. كرسيك بيرجع لو الغرفة لسه موجودة. متعملش بروفايل تاني عشان تسترجع كرسي في ماتش شغال.';

  @override
  String get helpSafetyQuestion => 'البلاغ والحظر بيعملوا إيه؟';

  @override
  String get helpSafetyAnswer =>
      'جوا الغرفة استخدم علامة البلاغ للإبلاغ عن لاعب أو محتوى الغرفة. الحظر بيخفي رسائله الخاصة ويكتم صوته عندك فورًا. البلاغ دليل للمراجعة، مش حكم آلي إن اللاعب مذنب.';

  @override
  String get helpCoinsQuestion => 'إيه هي العملات؟';

  @override
  String get helpCoinsAnswer =>
      'بتكسب العملات من ماتشات أونلاين مكتملة ومتحقق منها، وبتفتح محتوى عادل. مينفعش تسحبها أو تحولها أو تشتري بيها صوت أو معلومة سرية أو فرصة أكبر للفوز. العملات مرتبطة بهوية الأونلاين المجهولة على الجهاز ده.';

  @override
  String get helpPrivacyQuestion => 'الخصوصية وحذف البيانات فين؟';

  @override
  String get helpPrivacyAnswer =>
      'موجودين في شاشة الإعدادات تحت «الخصوصية وحذف البيانات». تقدر تشوف معرّف بياناتك المجهول وتطلب الحذف من هناك.';

  @override
  String get helpAgeQuestion => 'اللعب الأونلاين مناسب لمين؟';

  @override
  String get helpAgeAnswer =>
      'الصوت والغرف العامة الأونلاين موجهين لسن 16 سنة فأكتر. متشاركش عنوانك أو رقم تليفونك أو كلمات السر أو أي معلومات خاصة في الصوت أو الاسم أو الرسائل أو اسم الغرفة.';

  @override
  String get helpSupportQuestion => 'أتواصل مع الدعم إزاي؟';

  @override
  String get helpSupportAnswer =>
      'ابعت على eyadsyam124@gmail.com. ضيف رقم إيصال البلاغ أو معرّف بياناتك المجهول لو له علاقة بالمشكلة، ومتبعتش كلمة سر أو مفتاح وصول.';

  @override
  String get coinsTitle => 'العملات والمكافآت';

  @override
  String coinsBalance(int count) {
    return '$count عملة';
  }

  @override
  String get coinsEarnHint =>
      'كمّل ماتش أونلاين مؤهل واكسب 100 عملة، وكل لاعب في الفريق الفائز يكسب 25 زيادة. السيرفر هو اللي بيتأكد من المكافأة، ومبتغيرش التصويت أو الدور أو فرصة الفوز.';

  @override
  String get coinsEarnHintV3 =>
      'كمّل ماتش أونلاين مؤهل (5 لاعبين أو أكتر) واكسب 25 عملة، و10 زيادة لو فريقك كسب، و25 زيادة على أول ماتش مؤهل في اليوم. بعد الماتش، كل جايزة تكسبها بتديك 5 عملات، أو 15 لجايزة أفضل لاعب، لما الجوايز تكون شغالة. السيرفر بيتأكد من المكافآت، ومبتغيرش التصويت أو الدور أو فرصة الفوز.';

  @override
  String get coinsLoadFailed =>
      'مقدرناش نحمّل عملاتك. مفيش حاجة اتخصمت؛ جرّب تاني.';

  @override
  String get coinsGuideTitle => 'مذكرة العقل المدبر';

  @override
  String get coinsGuideHint =>
      'دليل استراتيجي دائم لقراءة الترابيزة والدفاع عن قصتك، من غير ما يكشف أي معلومة سرية في ماتش شغال.';

  @override
  String coinsGuidePrice(int count) {
    return 'افتحها مقابل $count عملة';
  }

  @override
  String get coinsBuyGuide => 'تفتح المذكرة؟';

  @override
  String get coinsBuyConfirm =>
      'العملات المكتسبة هتتخصم نهائيًا من هوية الأونلاين المجهولة على الجهاز ده. المذكرة مبتغيرش الماتش ولا تزود فرصتك.';

  @override
  String get coinsUnlock => 'افتح';

  @override
  String get coinsGuideOpen => 'افتح المذكرة';

  @override
  String get coinsGuideContent =>
      'المواطن — تابع مين بيغير كلامه بعد التصويت، مش مين صوته أعلى. اطلب سبب واحد واضح وقارنه بالتصويت اللي بعده.\n\nالمافيا — خليك على موقف بسيط من بدري؛ الكذبة المعقدة بتعمل تفاصيل لازم تفتكرها. دافع عن مواطن أحيانًا، لأن الهجوم المستمر بيعمل نمط سهل.\n\nالدكتور — النجاة مش الهدف الوحيد. فكر أي حماية هتطلع معلومة مفيدة وواضحة لبكرة.\n\nالمحقق — معلومتك ملهاش قيمة لو الترابيزة مش هتعرف تستخدمها. سيب أثر منطقي قبل اتهام خطر، من غير ما تعلن دورك بدري.\n\nكل الأدوار — افصل بين اللي اللعبة أكدته واللي لاعب ادعاه. أقوى حجة هي اللي تفضل صحيحة بعد ظهور المعلومة اللي بعدها.';

  @override
  String adRewardAction(int count) {
    return 'شاهد إعلان وخد +$count عملة';
  }

  @override
  String get adRewardHint =>
      'اختياري بعد النتيجة فقط. مكافأتك الأصلية محفوظة حتى لو رفضت أو الإعلان فشل.';

  @override
  String get adRewardPending =>
      'الإعلان اكتمل. المكافأة الإضافية قيد تأكيد آمن وهتظهر تلقائيًا.';

  @override
  String adRewardGranted(int count) {
    return 'اتضافت $count عملة إضافية.';
  }

  @override
  String get adRewardUnavailable =>
      'مفيش إعلان متاح دلوقتي. مكافأتك الأصلية زي ما هي.';

  @override
  String get adRewardUsed => 'خدت مكافأة الإعلان للماتش ده.';

  @override
  String get privacyChoices => 'اختيارات خصوصية الإعلانات';

  @override
  String get privacyChoicesHint =>
      'راجع أو غيّر اختيارات الخصوصية اللي بيطلبها مزود الإعلانات.';

  @override
  String get premiumScenarioTitle => 'سيناريو مجلس الظلال';

  @override
  String get premiumScenarioHint =>
      'حزمة دائمة للمضيف: قواعد متوازنة، همسات ومواجهة وتصويت سري. لما المضيف يختارها كل الموجودين بيلعبوا السيناريو من غير ما يشتروا.';

  @override
  String get premiumScenarioBuy => 'اشترِ الحزمة';

  @override
  String get premiumScenarioOwned => 'الحزمة عندك';

  @override
  String get premiumScenarioRestore => 'استرجع مشترياتك';

  @override
  String get premiumScenarioPending => 'الشراء لسه قيد المعالجة في المتجر.';

  @override
  String get premiumScenarioFailed =>
      'مقدرناش نتحقق من الشراء. مفيش مبلغ هيتخصم من داخل اللعبة.';

  @override
  String get premiumScenarioUse => 'مجلس الظلال';

  @override
  String get premiumScenarioUseHint =>
      'إعدادات سيناريو متوازنة يفتحها المضيف لكل الغرفة.';

  @override
  String get shareResult => 'شارك النتيجة';

  @override
  String shareResultText(String winner, int days) {
    return 'ماتش سيد المافيا انتهى بفوز $winner بعد $days يوم. افتح رومك على https://saidalmafia.com';
  }

  @override
  String get playAgainWithGroup => 'روم جديدة للشلة';

  @override
  String get setupWelcomeTitle => 'أهلاً بيك في سيد المافيا';

  @override
  String get setupWelcomeHint =>
      'اختار لغتك واسمك وتفضيلاتك مرة واحدة، وبعدها تلعب على طول.';

  @override
  String get setupPreferencesTitle => 'التفضيلات';

  @override
  String get setupPreferencesHint => 'تقدر تغيّرها بعدين من الإعدادات.';

  @override
  String get prefSound => 'أصوات اللعبة';

  @override
  String get prefMusic => 'الموسيقى';

  @override
  String get prefReduceMotion => 'تقليل الحركة';

  @override
  String get setupAdultConfirm => 'عمري 16 سنة أو أكتر';

  @override
  String get setupAdultHint =>
      'الأونلاين والصوت والأوض العامة لسن 16 سنة فأكتر.';

  @override
  String get termsAcceptPrefix => 'قرأت ';

  @override
  String get termsAcceptLink => 'الشروط والأحكام';

  @override
  String get termsAcceptSuffix => ' وأوافق عليها';

  @override
  String get privacyLinkLabel => 'سياسة الخصوصية';

  @override
  String get termsTitle => 'الشروط والأحكام';

  @override
  String termsVersion(String version) {
    return 'إصدار $version';
  }

  @override
  String get termsBody =>
      '1. سيد المافيا لعبة جماعية للتسلية. الأدوار والنتائج جزء من اللعبة وبس.\n\n2. اللعب الأونلاين والصوت والأوض العامة لمن عمرهم 16 سنة أو أكتر.\n\n3. ممنوع الإساءة والتحرش والتهديد وخطاب الكراهية والمحتوى الجنسي ونشر معلومات خاصة بأي حد. تقدر تبلّغ عن لاعب أو تحظره من أدوات الأمان.\n\n4. الصوت اختياري، واللعبة ما بتسجّلش الصوت. اللي بتقوله بيسمعه اللاعبين معاك، وما نقدرش نمنع حد من التسجيل بجهاز تاني.\n\n5. عملات المافيا عملة داخل اللعبة لفتح محتوى شكلي بس، زي الإطارات والثيمات وأسلوب الراوي. ملهاش قيمة نقدية، وما بتتحوّلش لفلوس، وما بتدّيش أي ميزة في اللعب أو التصويت أو الأدوار.\n\n6. تقدر تشتري العملات وممر الهدوء وحزمة البداية بالفلوس: في تطبيق أندرويد عن طريق Google Play Billing، وفي تطبيق أندرويد والموقع بتحويل إنستا باي أو فودافون كاش بنفس السعر. التحويل بيتراجع يدويًا خلال 72 ساعة؛ بترفع صورة التحويل واسم المحوِّل، والشراء بيتضاف بعد التأكد من وصول الفلوس بس. الصورة الواحدة تنفع لطلب واحد بس. الطلب المرفوض بيظهر سببه، والطلب اللي ما يتراجعش خلال 72 ساعة بينتهي.\n\n7. ممكن نوقف أوضة أو لاعب بيخالف الشروط. تقدر تطلب مسح بياناتك من الإعدادات.\n\n8. لو الشروط اتغيّرت تغيير مهم، هنطلب موافقتك تاني قبل ما تكمل.';

  @override
  String get privacySummaryBody =>
      '• اللعبة بتستخدم معرّف مجهول للأونلاين، ومش محتاجة رقم تليفون ولا تاريخ ميلاد عشان تلعب.\n\n• اسمك في اللعبة ونوع الصورة بيظهروا للاعبين معاك في الأوضة.\n\n• الصوت اختياري ومشفّر أثناء النقل، واللعبة ما بتسجّلهوش.\n\n• لو سجّلت دخول بإيميل، الإيميل بيستخدم لاستعادة الحساب بس.\n\n• نسخة أندرويد فيها إعلانات Google AdMob: إعلانات مكافأة اختيارية؛ وإعلانات تلقائية بملء الشاشة بين الماتشات بس — قبل ما تدخل أوضة (إنشاء، انضمام، أو روم جديدة للشلة)، ولما تسيب ماتش خلص، وقبل توزيع الأدوار وبعد النتيجة في اللعب على موبايل واحد، وأحيانًا وإنت بتتنقل بين القوايم بعد كام دقيقة من غير إعلان، وإعلان فتح على شاشة البداية — أبدًا أثناء الماتش، بحد أقصى 40 في اليوم وبينهم 90 ثانية على الأقل، ومفيش ولا واحد حوالين أول ماتش ليك؛ وبانرات صغيرة في شاشات الانتظار (اللوبي، قايمة الأوض، السجل، الخزنة، البروفايل) — أبدًا مش أثناء اللعب. ممر الهدوء بيشيل كل الإعلانات التلقائية. مكتبة إعلانات Google بتجمع عنوان الإنترنت والتفاعل وبيانات الأعطال ومعرّفات الجهاز زي Advertising ID.\n\n• الشراء في نسخة Play بيتم عن طريق Google Play Billing، وبنحتفظ برقم الطلب والمنتج ورمز الشراء عشان نتحقق منه. طلبات تحويل إنستا باي وفودافون كاش (في تطبيق أندرويد والموقع) بتتسجل بالمنتج والمبلغ والوسيلة وصورة التحويل اللي بترفعها واسم المحوِّل، للتحقق من الدفع بس؛ الصورة بتتخزن بشكل خاص وبتتمسح بعد 90 يوم من مراجعة الطلب، وسجل الطلب نفسه بيتحفظ للحسابات.\n\n• الأوض المنتهية بتتمسح بشكل دوري، وتقدر تطلب مسح بياناتك من الإعدادات.\n\n• رتبة المجلس وترتيب الأسبوع: مستواك بيظهر على كرسيك، واسمك في اللعبة ونوع الصورة والإطار ومستواك ونقط خبرة الأسبوع ممكن يظهروا في ترتيب الأسبوع العام. تقدر تخفي نفسك من الترتيب من صفحة البروفايل. سجل الماتشات اللي وراهم بيتحفظ 21 يوم.\n\nالسياسة الكاملة: saidalmafia.com/privacy';

  @override
  String get termsUpdatedTitle => 'قبل ما تكمل';

  @override
  String get termsUpdatedHint =>
      'راجع الشروط ووافق عليها مرة واحدة. بياناتك وتقدمك محفوظين.';

  @override
  String get settingsLegalTitle => 'الشروط والخصوصية';

  @override
  String get launcherLabelPending => 'اسم الأيقونة هيتغير بعد ما تقفل اللعبة.';

  @override
  String get documentClose => 'رجوع';

  @override
  String get publicRoomWaitingTitle => 'أوضة انتظار جاهزة';

  @override
  String get publicRoomWaitingStatus => 'فاضية، وأول واحد يدخل هيبقى المضيف';

  @override
  String get onlineShareFailed =>
      'ماقدرناش نفتح المشاركة ولا ننسخ اللينك. قول كود الأوضة للاعبين.';

  @override
  String get shareTextCopied => 'الرسالة اتنسخت. الصقها وابعتها لأي حد.';

  @override
  String get shareUnavailable => 'ماقدرناش نفتح المشاركة. جرب تاني.';

  @override
  String get coinsName => 'عملات المجلس';

  @override
  String get storeTitle => 'المحل';

  @override
  String get storeTabShop => 'المتجر';

  @override
  String get storeTabCollection => 'مجموعتي';

  @override
  String get storeTabHistory => 'السجل';

  @override
  String get storeTabCoins => 'شراء عملات';

  @override
  String storeEarnTime(int count, int matches) {
    return '$count عملة = حوالي $matches ماتش أونلاين';
  }

  @override
  String get storeSectionIdentity => 'الهوية';

  @override
  String get storeSectionPacks => 'أجواء الأوضة';

  @override
  String get storeSectionNarrator => 'أساليب الحكاية';

  @override
  String get storeSectionBundles => 'الباقات';

  @override
  String get storePermanent => 'دائم';

  @override
  String get storeOwned => 'عندك';

  @override
  String get storeEquipped => 'مستخدم';

  @override
  String get storeEquip => 'استخدم';

  @override
  String get storeUnequip => 'شيل';

  @override
  String get storePreview => 'معاينة';

  @override
  String storeBuyFor(int count) {
    return 'اشتري بـ $count';
  }

  @override
  String storeBuyConfirmTitle(String item) {
    return 'تشتري $item؟';
  }

  @override
  String storeBuyConfirmBody(int count) {
    return 'هيتخصم $count عملة. المحتوى شكلي ودائم، وما بيغيّرش أي حاجة في اللعب.';
  }

  @override
  String storeNotEnough(int count) {
    return 'ناقصك $count عملة';
  }

  @override
  String storeBundleSaves(int count) {
    return 'بتوفّر $count عملة';
  }

  @override
  String get storeBundleOwnedAll => 'كل اللي فيها عندك';

  @override
  String storeBundleContents(String items) {
    return 'فيها: $items';
  }

  @override
  String get storeBought => 'اتضاف لمجموعتك';

  @override
  String get storeFailed => 'ماتمّش. شوف رصيدك وجرّب تاني.';

  @override
  String get storeBusy => 'فيه عملية شغّالة. استنى ثانية.';

  @override
  String get storeHostPackNote =>
      'لما المضيف يختار الأجواء، بتظهر لكل اللي في الأوضة من غير ما حد تاني يشتريها.';

  @override
  String get storePresentationNote =>
      'شكل وصوت بس. ما بيغيّرش القواعد ولا التصويت ولا الأدوار.';

  @override
  String get storeEmptyCollection => 'لسه ما اشتريتش حاجة.';

  @override
  String get storeEmptyHistory => 'لسه مفيش حركة.';

  @override
  String get historyMatchCompletion => 'ماتش أونلاين خلص';

  @override
  String get historyMatchWin => 'فوز';

  @override
  String historyCatalogSpend(String item) {
    return 'شراء: $item';
  }

  @override
  String historyCatalogRefund(String item) {
    return 'استرجاع: $item';
  }

  @override
  String historyToolSpend(String item) {
    return 'استخدام أداة: $item';
  }

  @override
  String get historyBotWin => 'فوز على الكمبيوتر';

  @override
  String get historyStoryFirstSolve => 'حل قضية لأول مرة';

  @override
  String get historyAdReward => 'مكافأة فيديو';

  @override
  String get historyCoinPurchase => 'شراء عملات';

  @override
  String get historyCoinPurchaseReversal => 'إلغاء شراء عملات';

  @override
  String get historyAdjustment => 'تعديل من الإدارة';

  @override
  String get cosmeticClassic => 'الكلاسيكي';

  @override
  String get cosmeticFrameGilded => 'إطار مذهّب';

  @override
  String get cosmeticFrameGildedDesc =>
      'إطار دهب منقوش بقناع صغير تحت صورتك، يشوفه كل اللاعبين.';

  @override
  String get cosmeticFrameCrimson => 'إطار قرمزي';

  @override
  String get cosmeticFrameCrimsonDesc =>
      'إطار فضي غامق بمينا قرمزي ودرع صغير تحت الصورة.';

  @override
  String get cosmeticFrameMoonlit => 'إطار ضوء القمر';

  @override
  String get cosmeticFrameMoonlitDesc => 'إطار فضي بارد بهلال صغير تحت الصورة.';

  @override
  String get cosmeticPlateNoir => 'لافتة نوار';

  @override
  String get cosmeticPlateNoirDesc =>
      'اسمك على لافتة فحمي بإطار فضي منقوش وطرفين دايريين.';

  @override
  String get cosmeticPlateGilded => 'لافتة مذهّبة';

  @override
  String get cosmeticPlateGildedDesc =>
      'اسمك على لافتة فحمي بحافة دهب وطرفين زي المروحة.';

  @override
  String get cosmeticPlateEmber => 'لافتة الجمر';

  @override
  String get cosmeticPlateEmberDesc =>
      'اسمك على لافتة فحمي بحافة قرمزي ودهب وطرفين مدببين.';

  @override
  String get cosmeticPackManor => 'القصر الليلي';

  @override
  String get cosmeticPackManorDesc =>
      'قاعة القصر بالشموع خلف الترابيزة مع ضباب خفيف، وانتقال ضوء شمعة بين المراحل العامة، وجملة افتتاح وختام مع صوت. بيظهر لكل اللي في الأوضة.';

  @override
  String get cosmeticPackOldTown => 'المدينة القديمة';

  @override
  String get cosmeticPackOldTownDesc =>
      'قاعة المدينة القديمة بلون حجر دافي خلف الترابيزة مع ضوء متطاير، وانتقال شعاع بيعدّي على الترابيزة، وجملة افتتاح وختام مع صوت. بيظهر لكل اللي في الأوضة.';

  @override
  String get cosmeticNarratorStoryteller => 'الحكّاء';

  @override
  String get cosmeticNarratorStorytellerDesc =>
      'راوي بصوت حكّاء مسجّل بيعلّق على كل مرحلة عامة، بنفس الجملة لكل اللاعبين. لو الصوت مقفول بتفضل الجمل مكتوبة.';

  @override
  String get cosmeticBundleCouncil => 'باقة المجلس';

  @override
  String get cosmeticBundleCouncilDesc =>
      'القصر الليلي والمدينة القديمة والحكّاء مع بعض.';

  @override
  String get cosmeticBundleIdentity => 'باقة الهوية';

  @override
  String get cosmeticBundleIdentityDesc =>
      'الإطارات التلاتة واللافتات التلاتة.';

  @override
  String get packManorIntro =>
      'أبواب القصر اتقفلت. محدش هيخرج قبل ما الحقيقة تبان.';

  @override
  String get packManorOutro => 'الشموع طفت، والقصر احتفظ بأسراره.';

  @override
  String get packOldTownIntro => 'المدينة القديمة صحيت على سر جديد.';

  @override
  String get packOldTownOutro => 'الشوارع هديت، والحكاية خلصت.';

  @override
  String get narratorNight => 'الليل نزل، وكل واحد في مكانه.';

  @override
  String get narratorMorning => 'النهار طلع، وفيه حاجات اتغيّرت.';

  @override
  String get narratorDiscussion => 'دلوقتي الكلام. مين عنده حجة؟';

  @override
  String get narratorVoting => 'القرار في إيد الجماعة.';

  @override
  String get narratorResult => 'الحكاية خلصت، والأسرار بانت.';

  @override
  String get roomPackLabel => 'أجواء الأوضة';

  @override
  String get roomNarratorLabel => 'الراوي';

  @override
  String get previewTransition => 'شوف الانتقال';

  @override
  String get previewSound => 'اسمع الصوت';

  @override
  String get previewIntro => 'الافتتاح';

  @override
  String get previewOutro => 'الختام';

  @override
  String get previewSampleName => 'سامي';

  @override
  String get onlineRoomRefreshHint =>
      'الأوض بتتحدّث تلقائيًا. اختار الأوضة اللي تناسبك.';

  @override
  String get onlineRoomsAll => 'كل الأوض';

  @override
  String get onlineRoomsNearlyReady => 'ناقص لاعب أو اتنين';

  @override
  String get onlineRoomsNoFilterMatches =>
      'مفيش أوض ناقصها لاعب أو اتنين دلوقتي. شوف كل الأوض أو اعزم صحابك.';

  @override
  String get onlineRoomVoiceOn => 'الصوت متاح';

  @override
  String get onlineRoomVoiceOff => 'الصوت مقفول';

  @override
  String get onlineLobbyInviteHint =>
      'شارك دعوة الأوضة مع صحابك عشان ينضمّوا لنفس الطاولة.';

  @override
  String get onlineLobbyHostReadyHint =>
      'العدد كافي. ابدأ لما الكل يبقى مستعد.';

  @override
  String get onlineLobbyGuestReadyHint =>
      'العدد كافي. مستنيين المضيف يبدأ الماتش.';

  @override
  String get onlineVoteSending => 'جاري إرسال صوتك…';

  @override
  String get onlineVoteReceived => 'صوتك اتسجّل. مستنيين التصويت يقفل.';

  @override
  String get onlineVoteResolving => 'التصويت اتقفل. مستنيين النتيجة.';

  @override
  String get onlineVoteSelectHint => 'اختار لاعب من الطاولة، وبعدها أكّد صوتك.';

  @override
  String get onlineConfirmSuspicion => 'تأكيد الاتهام';

  @override
  String get onlineBeginVoting => 'ابدأ التصويت';

  @override
  String get accountTitle => 'سجّل دخول';

  @override
  String get accountAnonymousHint =>
      'مشترياتك وتقدّمك يفضلوا معاك على أي موبايل.';

  @override
  String accountProtected(String email) {
    return 'مسجّل دخول بـ $email';
  }

  @override
  String get accountLink => 'سجّل دخول';

  @override
  String get accountRecover => 'عندي حساب بالفعل';

  @override
  String get accountEmail => 'الإيميل';

  @override
  String get accountSendCode => 'ابعت الكود';

  @override
  String get accountCode => 'الكود اللي وصلك على الإيميل';

  @override
  String get accountConfirm => 'تأكيد';

  @override
  String accountCodeSent(String email) {
    return 'بعتنا إيميل لـ $email. فيه يا كود من 6 أرقام (اكتبه تحت) يا لينك (افتحه وبعدين دوس «فتحت اللينك من الإيميل»). ممكن ياخد دقيقة، وبص في السبام لو ما لقيتوش.';
  }

  @override
  String get accountRecoverWarning =>
      'هتدخل على حسابك. العملات اللي على الجهاز ده من غير تسجيل مش هتتنقل له.';

  @override
  String get accountErrorEmail => 'الإيميل ده مش مكتوب صح.';

  @override
  String get accountErrorTaken =>
      'الإيميل ده مربوط بحساب تاني. استخدم «عندي حساب بالفعل».';

  @override
  String get accountErrorCode => 'الكود مش صح أو خلص وقته. اطلب كود جديد.';

  @override
  String get accountErrorRate => 'طلبات كتير. استنى شوية وجرّب تاني.';

  @override
  String get accountErrorUnavailable => 'الخدمة مش متاحة دلوقتي. جرّب بعدين.';

  @override
  String get accountLinkOpened => 'فتحت اللينك من الإيميل';

  @override
  String get accountErrorLinkPending =>
      'الإيميل لسه ما اتأكدش. افتح اللينك اللي في الإيميل وبعدين دوس تاني.';

  @override
  String get accountErrorLinkElsewhere =>
      'اللينك بيدخّل المتصفح اللي فتحه، مش التطبيق ده. استخدم الكود اللي في الإيميل.';

  @override
  String get accountRecoverLinkNote =>
      'على جهاز جديد، الكود اللي من 6 أرقام بس هو اللي يدخّل التطبيق، واللينك مش هيدخّله. لو الإيميل مفيهوش كود، الاسترجاع بالكود هيشتغل أول ما نحدّث إيميلاتنا.';

  @override
  String get coinPacksUnavailable =>
      'شراء العملات مش متاح دلوقتي. العملات بتتكسب من الماتشات الأونلاين زي ما هي.';

  @override
  String get coinPacksNeedAccount =>
      'سجّل دخول قبل الدفع عشان مشترياتك وعملاتك يفضلوا معاك على أي موبايل.';

  @override
  String coinPackCoins(int count) {
    return '$count عملة';
  }

  @override
  String coinPackPrice(String amount) {
    return '$amount جنيه';
  }

  @override
  String get coinPayMethod => 'طريقة الدفع';

  @override
  String get coinPayInstapay => 'إنستا باي';

  @override
  String get coinPayVodafone => 'فودافون كاش';

  @override
  String get coinPayMethodOff => 'مش متاحة دلوقتي';

  @override
  String get coinManualNotice =>
      'التحويل بيتراجع يدويًا، والعملات بتضاف بعد التأكد من وصوله';

  @override
  String get coinManualDetail =>
      'هتفتح صفحة الدفع برّه اللعبة، وممكن يفتح تطبيق البنك أو المحفظة. حوّل المبلغ المكتوب بالظبط، وارجع هنا اكتب رقم العملية. فتح الرابط أو الرجوع منه مش بيضيف عملات.';

  @override
  String coinCreateOrder(String amount) {
    return 'أكّد الطلب بـ $amount جنيه';
  }

  @override
  String coinOrderTitle(String reference) {
    return 'طلب $reference';
  }

  @override
  String coinOrderSummary(int coins, String amount, String method) {
    return '$coins عملة مقابل $amount جنيه عن طريق $method';
  }

  @override
  String coinOpenPayment(String method) {
    return 'افتح $method';
  }

  @override
  String get coinOpenFailed =>
      'المتصفح ما فتحش الصفحة. اسمح بالنوافذ الجديدة للموقع وجرّب تاني.';

  @override
  String get coinDesktopHint =>
      'لو على كمبيوتر وتطبيق المحفظة على موبايلك، افتح الموقع من الموبايل عشان تكمل التحويل.';

  @override
  String get coinSentTransfer => 'أرسلت التحويل';

  @override
  String get coinTransferReference => 'رقم العملية';

  @override
  String get coinPayerHint => 'اسم المحوِّل (اختياري)';

  @override
  String get coinClaimNote =>
      'ده بلاغ بإنك حوّلت، مش تأكيد. محدش هيطلب منك رقم سري أو كود.';

  @override
  String get coinCancelOrder => 'إلغاء الطلب';

  @override
  String get coinStatusAwaiting => 'مستني التحويل';

  @override
  String get coinStatusClaimed =>
      'تحت المراجعة. العملات هتتضاف بعد التأكد من وصول المبلغ.';

  @override
  String coinStatusNeedsInfo(String note) {
    return 'محتاجين توضيح: $note';
  }

  @override
  String coinStatusPaid(int coins) {
    return 'اتضافت $coins عملة';
  }

  @override
  String coinStatusRejected(String note) {
    return 'الطلب اترفض: $note';
  }

  @override
  String get coinStatusCancelled => 'الطلب اتلغى';

  @override
  String get coinStatusExpired =>
      'الطلب خلص وقته. لو كنت حوّلت بالفعل، اكتب رقم العملية وهيتراجع.';

  @override
  String coinStatusRefunded(String note) {
    return 'المبلغ اترجع: $note';
  }

  @override
  String get coinOrderFailed => 'الطلب ما اتسجلش. مفيش حاجة اتخصمت؛ جرّب تاني.';

  @override
  String get adminCoinsTitle => 'مراجعة التحويلات';

  @override
  String get adminNotAdmin => 'الحساب ده مش من حسابات الإدارة.';

  @override
  String get adminEmpty => 'مفيش طلبات مستنية مراجعة.';

  @override
  String get adminProviderTxn => 'رقم العملية في كشف الحساب';

  @override
  String get adminReceived => 'المبلغ اللي وصل (جنيه)';

  @override
  String get adminNote => 'ملاحظة للاعب';

  @override
  String get adminApprove => 'وصل، ضيف العملات';

  @override
  String get adminNeedsInfo => 'اطلب توضيح';

  @override
  String get adminReject => 'ارفض';

  @override
  String get adminRefund => 'رجّعت الفلوس';

  @override
  String get adminCheckFirst =>
      'راجع كشف البنك أو المحفظة بنفسك وطابق المبلغ والطريقة ورقم العملية قبل الموافقة. لو مش متأكد سيبه تحت المراجعة.';

  @override
  String get adminErrorAmount => 'المبلغ مش مطابق. اطلب توضيح أو ارفض.';

  @override
  String get adminErrorUsed => 'رقم العملية ده اتستخدم في طلب تاني.';

  @override
  String get adminErrorGeneric => 'ما اتنفذش. راجع الحقول وجرّب تاني.';

  @override
  String adminOrderLine(
    String reference,
    String account,
    String amount,
    String method,
    String claim,
  ) {
    return '$reference · $account · $amount جنيه · $method · مرجع اللاعب: $claim';
  }

  @override
  String get adminFilterOpen => 'للمراجعة';

  @override
  String get adminFilterPaid => 'المدفوعة';

  @override
  String get arrivalIdentityTitle => 'كرسيك وسط الحكاية';

  @override
  String get arrivalIdentityHint =>
      'اختار الاسم والشكل اللي أصحابك هيعرفوك بيهم.';

  @override
  String get arrivalWelcomeHint =>
      'دور سرّي. وشكوك حوالين الترابيزة. حكايتك بتبدأ هنا.';

  @override
  String get arrivalPactTitle => 'قبل أول ليلة';

  @override
  String arrivalStep(int step, int total) {
    return 'الخطوة $step من $total';
  }

  @override
  String get arrivalSaving => 'بنجهّز كرسيك…';

  @override
  String get councilInvitation => 'كل واحد عنده حكاية. هتصدّق مين؟';

  @override
  String get witnessTableLoading => 'بنفتحلك الترابيزة…';

  @override
  String get witnessTableNoActions => 'لسه محدش اختار حاجة بالليل';

  @override
  String witnessActionKill(String actor, String target) {
    return '$actor اختار يقتل $target';
  }

  @override
  String witnessActionProtect(String actor, String target) {
    return '$actor بيحمي $target';
  }

  @override
  String witnessActionInvestigate(String actor, String target) {
    return '$actor كشف على $target';
  }

  @override
  String witnessActionSuspect(String actor, String target) {
    return '$actor شاكك في $target';
  }

  @override
  String get onlineDiscussionLive => 'النقاش شغّال';

  @override
  String get witnessEventNight => 'الليل: كل واحد بيختار في السر';

  @override
  String witnessEventOpening(String name) {
    return '$name بيقول هو شاكك في مين';
  }

  @override
  String get witnessEventDiscussion => 'اللي لسه لاعبين بيتناقشوا';

  @override
  String get witnessEventVoting => 'التصويت شغّال';

  @override
  String get onlineAbandonedTitle => 'كل اللاعبين خرجوا';

  @override
  String get onlineAbandonedBody =>
      'مفيش حد فاضل على الترابيزة غيرك، فالماتش ده خلص. ارجع للرئيسية وابدأ أوضة جديدة.';

  @override
  String get nightCitizenRest => 'إنت مواطن ومفيش ليك دور';

  @override
  String get nightCitizenRestSupport =>
      'مفيش عليك حاجة بالليل. استنى لحد ما الباقي يخلصوا، والنهار هيطلع.';

  @override
  String readyToVote(int ready, int living) {
    return 'جاهز للتصويت ($ready من $living)';
  }

  @override
  String readyToVoteWaiting(int ready, int living) {
    return 'مستني الباقي ($ready من $living)';
  }

  @override
  String get settingsSectionGeneral => 'عام';

  @override
  String get settingsRulesTitle => 'قواعد اللعب';

  @override
  String get settingsRulesHint =>
      'كل ماتش جديد بيبدأ بيها، وتقدر تغيّرها قبل أي ماتش.';

  @override
  String get settingsSectionMore => 'المساعدة والخصوصية';

  @override
  String get onlineRoomSettingsHint =>
      'أي تغيير بيوصل لكل اللي في الأوضة على طول.';

  @override
  String get vaultTitle => 'السوق السودة';

  @override
  String get vaultSubtitle => 'بصمتك في المجلس. أجواء على ذوقك.';

  @override
  String get storeFrames => 'إطارات الهوية';

  @override
  String get storeNameplates => 'لوحات الأسماء';

  @override
  String get storeBrowseNext => 'المزيد من المنتجات';

  @override
  String get storeBrowsePrevious => 'المنتجات السابقة';

  @override
  String get cosmeticPackArchive => 'أرشيف القمر';

  @override
  String get cosmeticPackArchiveDesc =>
      'أرشيف تحت ضوء القمر خلف الترابيزة بلون فضي هادي، وانتقال ضوء قمر بين المراحل العامة، وجملة افتتاح وختام مع صوت. بيظهر لكل اللي في الأوضة.';

  @override
  String get cosmeticNarratorKeeper => 'حارس الأسرار';

  @override
  String get cosmeticNarratorKeeperDesc =>
      'راوي رزين بصوت مسجّل ولغة الأرشيف في كل مرحلة عامة، بنفس الجملة لكل اللاعبين.';

  @override
  String get cosmeticNarratorNoir => 'راوي الظلال';

  @override
  String get cosmeticNarratorNoirDesc =>
      'راوي نوار مختصر بصوت مسجّل في كل مرحلة عامة، بنفس الجملة لكل اللاعبين.';

  @override
  String get cosmeticBundleNocturne => 'مجموعة الليل';

  @override
  String get cosmeticBundleNocturneDesc =>
      'أرشيف القمر وإطار ضوء القمر ولافتة نوار وحارس الأسرار مع بعض.';

  @override
  String get packArchiveIntro => 'الأرشيف فتح أبوابه تحت ضوء القمر.';

  @override
  String get packArchiveOutro => 'ضوء القمر انسحب، والملفات رجعت لرفوفها.';

  @override
  String get narratorKeeperNight => 'الدفتر اتقفل على صفحة الليل.';

  @override
  String get narratorKeeperMorning => 'صفحة النهار اتفتحت.';

  @override
  String get narratorKeeperDiscussion => 'كل كلمة ليها وزن. اتكلموا بحساب.';

  @override
  String get narratorKeeperVoting => 'المجلس هيسجّل قراره.';

  @override
  String get narratorKeeperResult => 'الدفتر اتقفل، والحكاية دخلت الأرشيف.';

  @override
  String get narratorNoirNight => 'المدينة نامت. الشوارع فاضية.';

  @override
  String get narratorNoirMorning => 'الصبح طلع. وكل واحد بيدوّر على الحقيقة.';

  @override
  String get narratorNoirDiscussion =>
      'كل واحد عنده حكاية. مين اللي بيقول الحق؟';

  @override
  String get narratorNoirVoting => 'لحظة القرار. كل صوت له تمن.';

  @override
  String get narratorNoirResult => 'القضية اتقفلت.';

  @override
  String get storeAboutCoins => 'عن العملات';

  @override
  String get storeInside => 'اللي جوّه';

  @override
  String storeBalance(int count) {
    return 'رصيدك $count عملة';
  }

  @override
  String get storeRoomArtNote =>
      'المشهد بيظهر خفيف ورا الترابيزة في المراحل العامة بس، وعمره ما بيظهر بالليل.';

  @override
  String get profileAddressLabel => 'نكلّمك بصيغة';

  @override
  String get profileAddressHint =>
      'العربي بيفرّق بين الولد والبنت، فبنكتب لك الأدوار والرسايل بالصيغة دي.';

  @override
  String onlinePlayingAs(String name) {
    return 'هتلعب باسم $name';
  }

  @override
  String get onlineNoPublicRoomsHint =>
      'اعمل أوضة وابعت الكود لصحابك، أو حدّث القائمة بعد شوية.';

  @override
  String get lobbyInviteFriends => 'ادعي صحابك';

  @override
  String get adStepsTitle => 'مكافأة اختيارية: لحد إعلانين';

  @override
  String adStepsDisclosure(int total) {
    return 'كل إعلان تكمّله بيتأكد وبيضيف عملاته، ولو وقفت بعد الأول بتفضل مكافأته ليك. الإعلانين مع بعض بيضيفوا +$total. مكافأة الماتش نفسها بتاعتك في كل الأحوال.';
  }

  @override
  String adStepAction(int step, int amount) {
    return 'إعلان $step من 2 · +$amount';
  }

  @override
  String adStepDone(int step, int amount) {
    return 'إعلان $step من 2 · اتضاف +$amount';
  }

  @override
  String adStepsComplete(int total) {
    return 'اتضافت +$total عملة مكافأة للماتش ده.';
  }

  @override
  String get adRewardCheckAgain => 'اتأكد تاني';

  @override
  String get adRewardNotConsented =>
      'الإعلانات محتاجة موافقتك الأول. تقدر تغيّرها من الإعدادات، من «اختيارات خصوصية الإعلانات».';

  @override
  String get storeTabRewards => 'المكافآت';

  @override
  String get dailyTitle => 'مكافآت اليوم';

  @override
  String get dailyResetNote => 'اليوم الجديد بيبدأ الساعة 00:00 بتوقيت UTC.';

  @override
  String get dailyCofferTitle => 'صندوق اليوم';

  @override
  String dailyCofferBody(int amount) {
    return 'مجاني مرة كل يوم: +$amount من عملات المجلس.';
  }

  @override
  String dailyCofferClaim(int amount) {
    return 'افتح · +$amount';
  }

  @override
  String get dailyCofferClaimed => 'اتفتح النهارده. ارجع بكرة.';

  @override
  String dailyCofferGranted(int amount) {
    return 'اتضاف +$amount لعملاتك.';
  }

  @override
  String dailyWeekBonusGranted(int amount) {
    return 'اليوم السابع! +$amount مكافأة.';
  }

  @override
  String get dailyWheelTitle => 'العجلة المجانية';

  @override
  String get dailyWheelBody =>
      'لفة مجانية كل يوم. مابتكلفش حاجة وملهاش قيمة نقدية.';

  @override
  String get dailyWheelSpin => 'لف مجانًا';

  @override
  String dailyWheelResult(int amount) {
    return 'العجلة وقفت على +$amount.';
  }

  @override
  String dailyWheelDone(int amount) {
    return 'لفة النهارده: +$amount. اللفة الجاية بكرة.';
  }

  @override
  String get dailyWheelOdds => 'الاحتمالات بالظبط';

  @override
  String dailyWheelOddsRow(int coins) {
    return '+$coins عملة';
  }

  @override
  String dailyWheelPercent(String percent) {
    return '$percent٪';
  }

  @override
  String get dailyWeekTitle => 'كارت السبع أيام';

  @override
  String dailyWeekBody(int progress, int bonus) {
    return 'فتحت $progress من 7. كل يوم سابع تفتحه بيضيف +$bonus. اليوم اللي يفوتك مابيصفّرش حاجة.';
  }

  @override
  String get dailyAdTitle => 'إعلان اليوم (اختياري)';

  @override
  String dailyAdBody(int amount) {
    return 'إعلان اختياري واحد في اليوم مقابل +$amount عملة بالظبط.';
  }

  @override
  String dailyAdAction(int amount) {
    return 'اتفرج · +$amount';
  }

  @override
  String get dailyAdDone => 'خدت مكافأة إعلان النهارده.';

  @override
  String get dailyAdInMatch => 'متاح برّه الماتش.';

  @override
  String get dailyFailed => 'مقدرناش نوصل للخزنة. جرّب تاني.';

  @override
  String get dailyDayChanged => 'يوم جديد بدأ. اتحدّثت.';

  @override
  String get historyAdStep => 'إعلان مكافأة';

  @override
  String get historyDailyCoffer => 'صندوق اليوم';

  @override
  String get historyDailyWheel => 'العجلة المجانية';

  @override
  String get historyDailyWeek => 'مكافأة اليوم السابع';

  @override
  String get historyDailyAd => 'إعلان اليوم';

  @override
  String get historyPlayCoins => 'عملات اتشرت من Google Play';

  @override
  String get historyPlayReversal => 'استرداد Google Play';

  @override
  String get storeTabPlay => 'العملات والممر';

  @override
  String get quietPassTitle => 'ممر الهدوء';

  @override
  String get quietPassBody =>
      'دائم. بيشيل كل الإعلانات التلقائية: إعلان الفتح، والإعلانات قبل وبعد الماتشات وبين القوايم، وبانرات شاشات الانتظار. إعلانات المكافأة الاختيارية بتفضل موجودة لو عايزها. مفيش أي ميزة في اللعب.';

  @override
  String get quietPassOwned => 'ممر الهدوء مفعّل';

  @override
  String playPackTitle(int coins) {
    return '$coins من عملات المجلس';
  }

  @override
  String playBuy(String price) {
    return 'اشتري · $price';
  }

  @override
  String get playUnavailable => 'الشراء مش متاح على الجهاز ده دلوقتي.';

  @override
  String get playPending => 'الدفع قيد الانتظار. هيتضاف لما Google تأكده.';

  @override
  String get playVerified => 'الشراء اتأكد.';

  @override
  String get playFailed => 'الشراء ماكملش.';

  @override
  String get playAccountMismatch => 'الشراء ده تابع لحساب تاني.';

  @override
  String get playNeedsProtection =>
      'سجّل دخول قبل الشراء عشان مشترياتك وتقدّمك يفضلوا معاك على أي موبايل.';

  @override
  String get playRestore => 'استرجاع المشتريات';

  @override
  String get playCoinsNote =>
      'عملات المجلس بتشتري حاجات شكلية بس. ملهاش قيمة نقدية ومابتدّيش أي ميزة.';

  @override
  String get playRefundRule =>
      'لو باقة عملات اترجع تمنها، عملاتها اللي ماتصرفتش بتتشال. اللي اتصرف منها بيبقى مبلغ الباقة الجاية بتسدّده الأول؛ العملات المكتسبة والحاجات اللي عندك ماحدش بياخدها.';

  @override
  String playDebtNotice(int coins) {
    return 'فيه استرداد قديم لسه مفتوح: أول $coins عملة تشتريها بتسدّده الأول.';
  }

  @override
  String get quietPassRefundRule =>
      'لو تمن الممر اترجع، الممر بيتشال؛ عملاتك وحاجاتك بتفضل زي ما هي.';

  @override
  String get storeTabCouncil => 'المجلس';

  @override
  String get councilRankTitle => 'رتبتك في المجلس';

  @override
  String councilLevel(int level) {
    return 'المستوى $level';
  }

  @override
  String councilXpProgress(int xp, int next) {
    return '$xp / $next نقطة خبرة';
  }

  @override
  String councilXpTotal(int xp) {
    return '$xp نقطة خبرة';
  }

  @override
  String get councilMaxLevel => 'قمة المجلس';

  @override
  String councilNextLevel(int coins) {
    return 'المستوى الجاي: +$coins';
  }

  @override
  String councilWeekXp(int xp) {
    return '$xp نقطة خبرة الأسبوع ده';
  }

  @override
  String get councilHowXp =>
      'كل ماتش أونلاين بتخلّصه بيجيبلك نقط خبرة، والفوز بيجيب أكتر.';

  @override
  String get councilFailed => 'مقدرناش نوصل للمجلس. جرّب تاني.';

  @override
  String get councilAttention => 'في حاجة مستنياك في الخزنة';

  @override
  String get contractsTitle => 'عقود النهارده';

  @override
  String get contractsReset => 'بتتجدد الساعة 00:00 بتوقيت UTC';

  @override
  String get contractFinishOne => 'خلّص ماتش';

  @override
  String contractFinishMany(int count) {
    return 'خلّص $count ماتشات';
  }

  @override
  String get contractTown => 'خلّص ماتش في صف المدينة';

  @override
  String get contractMafia => 'خلّص ماتش في صف المافيا';

  @override
  String get contractWinOne => 'اكسب ماتش';

  @override
  String contractWinMany(int count) {
    return 'اكسب $count ماتشات';
  }

  @override
  String get contractHost => 'استضيف ماتش لحد آخره';

  @override
  String get contractReunion => 'العب تاني مع حد لعبت معاه قبل كده';

  @override
  String contractProgress(int done, int target) {
    return '$done/$target';
  }

  @override
  String contractClaim(int coins) {
    return 'استلم +$coins';
  }

  @override
  String get contractClaimed => 'اتستلم';

  @override
  String contractsBonus(int coins) {
    return 'خلّص التلاتة: +$coins';
  }

  @override
  String get contractsBonusDone => 'التلاتة خلصوا';

  @override
  String contractBonusGranted(int coins) {
    return 'التلاتة! +$coins مكافأة.';
  }

  @override
  String get contractIncomplete => 'لسه — خلّص الماتش الأول.';

  @override
  String get weeklyTitle => 'عقد الأسبوع';

  @override
  String weeklyBody(int target) {
    return 'خلّص $target ماتشات أونلاين الأسبوع ده';
  }

  @override
  String weeklyReward(int coins, int xp) {
    return '+$coins عملة و$xp نقطة خبرة';
  }

  @override
  String weeklyRewardCoins(int coins) {
    return '+$coins عملة';
  }

  @override
  String get weeklyReset => 'بيتجدد يوم الاتنين 00:00 بتوقيت UTC';

  @override
  String get leaderboardTitle => 'الأعلى الأسبوع ده';

  @override
  String get leaderboardOpen => 'ترتيب الأسبوع';

  @override
  String leaderboardYou(int position) {
    return 'ترتيبك: $position';
  }

  @override
  String get leaderboardNone => 'العب ماتش عشان تدخل الترتيب';

  @override
  String get leaderboardEmpty => 'لسه محدش جاب نقط خبرة الأسبوع ده.';

  @override
  String get leaderboardHidden =>
      'انت مخفي من الترتيب؛ ترتيبك بيظهر ليك انت بس.';

  @override
  String get leaderboardVisibleLabel => 'اظهر في ترتيب الأسبوع';

  @override
  String get leaderboardVisibleBody =>
      'اسمك وشكلك ورتبتك بيظهروا في ترتيب الأسبوع. مفيش أي حاجة عن ماتشاتك بتظهر.';

  @override
  String get inviteTitle => 'ادعي صاحبك';

  @override
  String inviteBody(int inviter, int invitee) {
    return '1. ابعت الكود أو لينك أوضتك لصاحب لسه منزّل اللعبة (خلال أول 7 أيام).\n2. يفتح اللينك، أو يكتب الكود في «معاك كود دعوة؟» في المجلس.\n3. أول ما يخلّص أول ماتش أونلاين: انت +$inviter وهو +$invitee.';
  }

  @override
  String get inviteCopy => 'انسخ الكود';

  @override
  String get inviteCopied => 'الكود اتنسخ';

  @override
  String get inviteShare => 'شارك';

  @override
  String inviteShareText(String code) {
    return 'تعالى العب معايا مافيا! استخدم كود الدعوة $code من تبويب المجلس في الخزنة.';
  }

  @override
  String inviteCounters(int rewarded, int cap, int pending) {
    return 'مكافآت: $rewarded/$cap · مستنيين: $pending';
  }

  @override
  String get inviteHaveCode => 'معاك كود دعوة؟';

  @override
  String get inviteField => 'كود الدعوة';

  @override
  String get inviteRedeem => 'استخدم الكود';

  @override
  String get inviteRedeemed =>
      'الدعوة اتسجلت. خلّص ماتش عشان المكافأتين يتفتحوا.';

  @override
  String get inviteRewarded => 'مكافأة الدعوة وصلت.';

  @override
  String inviteSettledNoCoinsNotice(String name) {
    return '$name كمّل شروط الدعوة — اتحسبت في تقدّم دعواتك.';
  }

  @override
  String get inviteNotFound => 'الكود ده مش موجود.';

  @override
  String get inviteSelf => 'مينفعش تستخدم الكود بتاعك.';

  @override
  String get inviteExpired => 'أكواد الدعوة للحسابات الجديدة بس، خلال 7 أيام.';

  @override
  String get inviteNotNew => 'أكواد الدعوة بتشتغل قبل أول ماتش ليك.';

  @override
  String get inviteAlready => 'انت استخدمت كود دعوة قبل كده.';

  @override
  String get inviteLoop =>
      'انت اللي دعيت اللاعب ده، مينفعش تستخدم الكود بتاعه.';

  @override
  String get inviteLimit => 'الكود ده وصل للحد الأقصى.';

  @override
  String get inviteRateLimit => 'محاولات كتير. جرّب بكرة.';

  @override
  String resultContractToast(String name, int coins) {
    return 'عقد خلص: $name +$coins';
  }

  @override
  String resultWeeklyToast(int coins) {
    return 'عقد الأسبوع خلص: +$coins';
  }

  @override
  String resultXpGained(int xp) {
    return '+$xp نقطة خبرة';
  }

  @override
  String get resultClaimHint => 'استلمهم من تبويب المجلس في الخزنة.';

  @override
  String levelUpTitle(String title) {
    return 'بقيت $title';
  }

  @override
  String levelUpBody(int level, int coins) {
    return 'المستوى $level · +$coins عملة';
  }

  @override
  String get rankTier1 => 'مبتدئ';

  @override
  String get rankTier2 => 'مخبر';

  @override
  String get rankTier3 => 'حارس الليل';

  @override
  String get rankTier4 => 'محقق';

  @override
  String get rankTier5 => 'وجيه';

  @override
  String get rankTier6 => 'عضو المجلس';

  @override
  String get rankTier7 => 'كابو';

  @override
  String get rankTier8 => 'مستشار';

  @override
  String get rankTier9 => 'شيخ المجلس';

  @override
  String get rankTier10 => 'عرّاب';

  @override
  String rankSemantics(String title, int level) {
    return '$title، المستوى $level';
  }

  @override
  String get bundleTitle => 'حزمة البداية';

  @override
  String bundleBody(int coins) {
    return '$coins عملة + إطار ختم المجلس، مش موجود في أي مكان تاني. مرة واحدة لكل حساب.';
  }

  @override
  String get bundleOwned => 'حزمة البداية عندك';

  @override
  String get bundleRefundRule =>
      'لو اترجعت فلوسها، العملات بتتحسب زي باقات العملات وإطار ختم المجلس بيتشال.';

  @override
  String get bundleAlreadyOwned =>
      'الحساب ده عنده حزمة البداية بالفعل؛ الشراء الزيادة Google Play بترجّع فلوسه.';

  @override
  String get cosmeticFrameSeal => 'ختم المجلس';

  @override
  String get cosmeticFrameSealDesc =>
      'حلقة ختم بلون الشمع الأحمر وتمن مسامير دهب — الإطار الخاص بحزمة البداية.';

  @override
  String get cosmeticFrameInvite => 'إطار الصحبة';

  @override
  String get cosmeticFrameInviteDesc =>
      'إطار حصري بتكسبه لما عشرة أصحاب يكملوا شروط دعوتك.';

  @override
  String get coinPayStep =>
      'اختار الباقة، وبعدين دوس على طريقة الدفع: صفحتها هتفتح. ارجع هنا برقم العملية.';

  @override
  String coinPayWith(String method) {
    return 'ادفع بـ$method';
  }

  @override
  String get webPassTitle => 'ممر الهدوء لتطبيق أندرويد';

  @override
  String get webPassBody =>
      'الموقع مفيهوش إعلانات. الممر بيشيل كل الإعلانات التلقائية في تطبيق أندرويد (إعلان الفتح، وبعد الماتش، والبانرات) على نفس الحساب المربوط. إعلانات المكافأة الاختيارية بتفضل موجودة.';

  @override
  String get webPassOwned => 'ممر الهدوء شغال على الحساب ده';

  @override
  String coinOrderPassSummary(String price, String method) {
    return 'ممر الهدوء · $price جنيه · $method';
  }

  @override
  String get awardsTitle => 'جوايز الماتش';

  @override
  String get awardMvp => 'نجم الماتش';

  @override
  String get awardSharpEye => 'العين الحادة';

  @override
  String get awardSurvivor => 'الناجي';

  @override
  String get awardSilverTongue => 'اللسان الذهبي';

  @override
  String get awardLifesaver => 'المنقذ';

  @override
  String get awardPerfectCrime => 'الجريمة الكاملة';

  @override
  String get awardFirstBlood => 'أول كشف';

  @override
  String get awardMvpBody => 'أحسن لاعب في الفريق الكسبان';

  @override
  String get awardSharpEyeBody => 'أكتر واحد صوّت على المافيا';

  @override
  String get awardSurvivorBody => 'فضل لحد الآخر';

  @override
  String get awardSilverTongueBody => 'أقنع الترابيزة معاه';

  @override
  String get awardLifesaverBody => 'الدكتور أنقذ حد';

  @override
  String get awardPerfectCrimeBody => 'المافيا كسبت من غير ما حد يتكشف';

  @override
  String get awardFirstBloodBody => 'أول صوت كشف المافيا';

  @override
  String awardsYouEarned(int coins) {
    return 'جوايزك: +$coins عملة';
  }

  @override
  String get awardsLoading => 'بنحسب الجوايز';

  @override
  String get reactionsLabel => 'ريأكشنز';

  @override
  String get reactionLaugh => 'ضحك';

  @override
  String get reactionShock => 'صدمة';

  @override
  String get reactionSuspicious => 'شاكك';

  @override
  String get reactionApplause => 'تسقيف';

  @override
  String get reactionRose => 'وردة';

  @override
  String get reactionSkull => 'جمجمة';

  @override
  String get reactionCoffee => 'قهوة';

  @override
  String get reactionCrown => 'تاج';

  @override
  String reactionFrom(String name, String reaction) {
    return '$name: $reaction';
  }

  @override
  String reactionCount(int count) {
    return '×$count';
  }

  @override
  String get cofferStripReady => 'صندوق النهارده جاهز';

  @override
  String get cofferStripBody => 'استلمه من هنا على طول.';

  @override
  String get cofferStripClaim => 'استلم';

  @override
  String cofferStripGot(int amount) {
    return '+$amount اتضافوا لخزنتك';
  }

  @override
  String get cofferStripSpin => 'لف العجلة';

  @override
  String get cofferStripLater => 'بعدين';

  @override
  String get welcomeBackTitle => 'وحشتنا';

  @override
  String get welcomeBackBody => 'صندوقك اليومي مستنيك في الخزنة.';

  @override
  String get welcomeBackBodyPlain => 'الترابيزة جاهزة وقت ما تحب.';

  @override
  String get welcomeBackOpen => 'افتح الخزنة';

  @override
  String get welcomeBackDismiss => 'بعدين';

  @override
  String get founderBadge => 'مؤسس';

  @override
  String get founderBadgeBody => 'من أوائل لاعبين المجلس';

  @override
  String shareCardAwards(String awards) {
    return 'الجوايز: $awards';
  }

  @override
  String get adBannerLabel => 'إعلان';

  @override
  String get adExtrasTitle => 'إضافات اختيارية';

  @override
  String get adExtrasBody =>
      'كل واحدة إعلان اختياري واحد، مرة في اليوم. مفيش حاجة هنا بتأثر على اللعب.';

  @override
  String get adExtraSpinTitle => 'لفة تانية';

  @override
  String get adExtraSpinBody =>
      'بعد لفة النهارده المجانية: لفة كمان، بنفس الاحتمالات، والسيرفر هو اللي بيختار.';

  @override
  String adExtraSpinOdds(String odds) {
    return 'الاحتمالات: $odds';
  }

  @override
  String get adExtraSpinAction => 'اتفرج · لف تاني';

  @override
  String get adExtraSpinNotReady => 'لف العجلة المجانية بتاعة النهارده الأول.';

  @override
  String adExtraSpinResult(int amount) {
    return 'اللفة التانية: +$amount عملة.';
  }

  @override
  String get adExtraCofferTitle => 'ضاعف خزنة النهارده';

  @override
  String adExtraCofferAction(int amount) {
    return 'اتفرج · +$amount';
  }

  @override
  String get adExtraCofferNotReady => 'افتح خزنة النهارده الأول.';

  @override
  String adExtraCofferDone(int amount) {
    return 'الخزنة اتضاعفت: +$amount';
  }

  @override
  String get adExtraSwapTitle => 'بدّل عقد';

  @override
  String get adExtraSwapBody =>
      'بدّل عقد من عقود النهارده اللي لسه ما خدتش مكافأته بعقد تاني.';

  @override
  String get adExtraSwapAction => 'اختار · اتفرج';

  @override
  String get adExtraSwapPick => 'تبدّل أنهي عقد؟';

  @override
  String adExtraSwapSlot(int number) {
    return 'العقد $number';
  }

  @override
  String get adExtraSwapDone => 'العقد اتبدّل';

  @override
  String get adExtraNoneLeft => 'مفيش حاجة تتبدّل النهارده.';

  @override
  String get adExtraUsed => 'اتستخدمت النهارده';

  @override
  String get adPreparing => 'بنجهّز الإعلان…';

  @override
  String get adRewardVerifying => 'بنتأكد من مكافأتك…';

  @override
  String get adRewardLateCheck => 'في الطريق · اتأكد تاني';

  @override
  String get wheelAgainAd => 'عايز تلف تاني؟ اتفرج على إعلان';

  @override
  String cofferDoubleAd(int amount) {
    return 'ضاعف خزنة النهارده؟ اتفرج على إعلان · +$amount';
  }

  @override
  String dailyAdMore(int amount) {
    return 'عايز +$amount كمان؟ اتفرج على إعلان';
  }

  @override
  String get contractSwapAd => 'مهمة مش عاجباك؟ بدّلها بإعلان';

  @override
  String get vaultOneTime => 'مرة واحدة بس';

  @override
  String get vaultBestValue => 'الأوفر';

  @override
  String get vaultMostCoins => 'أكبر باقة';

  @override
  String get coinPickPackFirst =>
      'اختار باقة من فوق الأول، وبعدين طريقة الدفع.';

  @override
  String get adDoubleTitle => 'مكافأة اختيارية: ضاعف الماتش ده أو خليه 3 أضعاف';

  @override
  String adDoubleAction(int total) {
    return 'اتفرج على إعلان · ضاعفها لـ $total';
  }

  @override
  String adTripleAction(int total) {
    return 'إعلان كمان · 3 أضعاف لـ $total';
  }

  @override
  String adDoubleDone(int total) {
    return 'اتضاعفت · $total عملة';
  }

  @override
  String adTripleDone(int total) {
    return 'بقت 3 أضعاف · $total عملة';
  }

  @override
  String adTripleComplete(int total) {
    return 'الماتش ده بقى بـ $total عملة.';
  }

  @override
  String adDoubleDisclosure(int base, int doubled, int tripled) {
    return 'الماتش ده جابلك $base. إعلان واحد يتأكد يخليها $doubled، والتاني يخليها $tripled. لو وقفت بعد الأول الضعف بيفضل ليك. مكافأة الماتش نفسها بتاعتك في كل الأحوال.';
  }

  @override
  String payWithGoogle(String price) {
    return 'ادفع بجوجل · $price';
  }

  @override
  String get pay2TabTransfer => 'إنستا باي / فودافون كاش';

  @override
  String get pay2AlreadyOwned => 'الحساب ده عنده ده بالفعل.';

  @override
  String get pay2TooMany =>
      'عندك طلبين مستنيين المراجعة. تقدر تعمل طلب جديد لما واحد فيهم يتراجع.';

  @override
  String get pay2Duplicate =>
      'الصورة دي اتستخدمت في طلب قبل كده. ارفع صورة التحويل ده بالذات.';

  @override
  String get pay2ProofRequired => 'لازم صورة التحويل واسم المحوِّل الاتنين.';

  @override
  String get pay2StepChoose => 'اختار المنتج وطريقة الدفع';

  @override
  String get pay2StepPayHint =>
      'لما تدوس على طريقة الدفع هتفتح برّه اللعبة. حوّل المبلغ بالظبط وارجع هنا.';

  @override
  String pay2StepPay(String amount, String method) {
    return 'حوّل $amount جنيه بالظبط من $method';
  }

  @override
  String get pay2StepProof => 'ارجع هنا وارفع صورة التحويل';

  @override
  String get pay2PickImage => 'اختار صورة التحويل';

  @override
  String get pay2ImageChosen => 'الصورة جاهزة · غيّرها';

  @override
  String get pay2ImageFailed => 'ما قدرناش نقرأ الصورة دي. جرّب صورة تانية.';

  @override
  String pay2SenderName(String method) {
    return 'اسم المحوِّل زي ما ظاهر في $method بالظبط';
  }

  @override
  String get pay2Submit => 'ابعت للمراجعة';

  @override
  String get pay2Sent =>
      'اتبعت. بنراجعه بإيدينا، والعملات بتتضاف بعد التأكد من وصول المبلغ.';

  @override
  String pay2OrderSummary(String product, String amount, String method) {
    return '$product · $amount جنيه · $method';
  }

  @override
  String get pay2StatusAwaiting => 'مستني صورة التحويل';

  @override
  String get pay2StatusPending => 'تحت المراجعة';

  @override
  String get pay2StatusApproved => 'اتقبل';

  @override
  String get pay2StatusExpired =>
      'انتهت مهلته: ما اتراجعش خلال 72 ساعة. لو كنت دفعت، كلّم الدعم برقم الطلب.';

  @override
  String get pay2OrdersTitle => 'طلباتك';

  @override
  String get pay2ReviewDetail =>
      'نفس سعر جوجل بلاي. الطلبات بتتراجع بإيد خلال 72 ساعة، ولو اترفض الطلب السبب بيظهر هنا.';

  @override
  String get pay2ProofPrivacy =>
      'الصورة واسم المحوِّل بيتخزنوا بشكل خاص للتحقق من الطلب بس، والصورة بتتمسح بعد 90 يوم من المراجعة. محدش هيطلب منك رقم سري أو كود.';

  @override
  String get adminPaymentsTitle => 'طلبات الدفع';

  @override
  String get adminSignInHint =>
      'سجّل دخول بإيميل الإدارة. الإيميل فيه يا كود لمرة واحدة يا لينك؛ لو فتحت اللينك في المتصفح ده الصفحة هتدخل لوحدها.';

  @override
  String adminSignedInAs(String email) {
    return 'داخل باسم $email';
  }

  @override
  String get adminWebOnly => 'صفحة الإدارة متاحة على الموقع بس.';

  @override
  String get adminFilterPending => 'للمراجعة';

  @override
  String get adminFilterApproved => 'المقبولة';

  @override
  String get adminFilterRejected => 'المرفوضة';

  @override
  String get adminFilterExpired => 'المنتهية';

  @override
  String get adminTransactionRef => 'رقم العملية من تطبيق الدفع';

  @override
  String get adminRejectReason => 'سبب الرفض (هيظهر للاعب)';

  @override
  String get adminReasonRequired => 'اكتب السبب الأول.';

  @override
  String get adminProofGone => 'الصورة اتمسحت (مدة الاحتفاظ)';

  @override
  String get adminApproveShort => 'قبول';

  @override
  String get adminRejectShort => 'رفض';

  @override
  String get adminRefundShort => 'استرجاع';

  @override
  String adminOrderMeta(String product, String amount, String method) {
    return '$product · $amount جنيه · $method';
  }

  @override
  String adminSender(String name) {
    return 'المحوِّل: $name';
  }

  @override
  String adminPlayer(String name) {
    return 'اللاعب: $name';
  }

  @override
  String get adminErrorOwned => 'اللاعب عنده ده بالفعل. ارفض ورجّع الفلوس.';

  @override
  String get adminErrorProof => 'الطلب ده مفيهوش صورة.';

  @override
  String get bondDossiersTitle => 'الملفات الأربعة';

  @override
  String get bondDossiersHint => 'ليهم ذاكرة. وإنت فيها.';

  @override
  String bondCaseCount(int count) {
    return 'قضايا $count';
  }

  @override
  String bondVictoryCount(int count) {
    return 'انتصارات $count';
  }

  @override
  String bondWitnessCount(int count) {
    return 'شهادات $count';
  }

  @override
  String bondPersonalCount(int count) {
    return 'لقاءات شخصية $count';
  }

  @override
  String get bondLockedLine => 'خلّص قضية والشخصية دي موجودة على الترابيزة.';

  @override
  String get bondMafiaTier1 => 'فاكر الترابيزة دي. كانت عارفة إمتى تسكت.';

  @override
  String get bondMafiaTier2 =>
      'الحكاية المظبوطة كلامها أقل من الحكاية الخايفة.';

  @override
  String get bondMafiaTier3 => 'اتعلمت إن الصبر ساعات بيبان براءة.';

  @override
  String get bondMafiaTier4 => 'الأوضة بتتغير لما تدخل. دي اسمها هيبة.';

  @override
  String get bondDoctorTier1 => 'مش كل نجدة بتتشاف، بس كلها بتتحسب.';

  @override
  String get bondDoctorTier2 => 'بقيت تسمع الخطر قبل ما يخبط.';

  @override
  String get bondDoctorTier3 => 'إنقاذ اللحظة الصح أهم من إنقاذ الشكل.';

  @override
  String get bondDoctorTier4 => 'الترابيزة بتتنفس أهدى وإنت صاحي لها.';

  @override
  String get bondDetectiveTier1 => 'قضية واحدة كفاية تعرفك قيمة الشك.';

  @override
  String get bondDetectiveTier2 =>
      'الكلام اللي اتغير بيسيب أثر أوضح من الصوت العالي.';

  @override
  String get bondDetectiveTier3 => 'دلوقتي بتلاحظ السكتة اللي قبل الإجابة.';

  @override
  String get bondDetectiveTier4 => 'مفيش حاجة بتفوتك غير اللي لسه ما حصلتش.';

  @override
  String get bondCitizenTier1 => 'البلد بتعيش عشان فيه حد لسه بيسمع.';

  @override
  String get bondCitizenTier2 => 'اتعلمت إمتى السؤال البسيط يبقى هو الأقوى.';

  @override
  String get bondCitizenTier3 => 'الترابيزة بتمشي ورا الحقيقة لما تثبت مكانك.';

  @override
  String get bondCitizenTier4 => 'إنت ذاكرة كل أوضة بتسيبها وراك.';

  @override
  String get bondHomeMafia => 'المافيا لسه فاكرة فوز محدش عرف يوقفه.';

  @override
  String get bondHomeDoctor => 'الدكتور فاكر الليلة اللي الكل رجع منها.';

  @override
  String get bondHomeDetective => 'المحقق محتفظ بملفاتك. غبت شوية.';

  @override
  String get bondHomeCitizen => 'المواطن مستني الترابيزة تتلم من جديد.';

  @override
  String get bondMomentMafia => 'المافيا بتقفل الملف بابتسامة هادية.';

  @override
  String get bondMomentDoctor => 'الدكتور بيعدّ مين فضل واقف.';

  @override
  String get bondMomentDetective => 'المحقق بيكتب آخر حقيقة على الهامش.';

  @override
  String get bondMomentCitizen => 'المواطن شايل القضية دي للقعدة الجاية.';

  @override
  String get bondTitleMafia => 'حارس الأوضة الساكتة';

  @override
  String get bondTitleDoctor => 'حارس آخر نور';

  @override
  String get bondTitleDetective => 'قارئ الكلام اللي ما اتقالش';

  @override
  String get bondTitleCitizen => 'ذاكرة الترابيزة';

  @override
  String get bondScreenSubtitle => 'ليهم ذاكرة. وإنت فيها.';

  @override
  String get characterPrevious => 'الشخصية اللي قبلها';

  @override
  String get characterNext => 'الشخصية اللي بعدها';

  @override
  String bondSealedLetter(int count) {
    return 'رسالة مختومة · تتفتح بعد $count قضايا';
  }

  @override
  String get bondLettersTitle => 'رسايلها ليك';

  @override
  String get bondOpenAll => 'كل الملفات';

  @override
  String bondNewLetter(String name) {
    return 'رسالة جديدة من $name';
  }

  @override
  String get bondStrangerLine => 'لسه ما قعدتش على ترابيزتها.';

  @override
  String get warmupTitle => 'بنجهّز الترابيزة…';

  @override
  String get warmupOnce => 'مرة واحدة بس. بعد كده على طول.';

  @override
  String get rematchHost => 'ماتش كمان بنفس الترابيزة';

  @override
  String get rematchJoin => 'المضيف فتح الماتش الجاي · ادخل';

  @override
  String get rematchWaiting => 'مستنيين المضيف يفتح الماتش الجاي…';

  @override
  String get friendsTitle => 'أصحابك';

  @override
  String friendsTitleWithOnline(int count) {
    return 'أصحابك · $count في روم دلوقتي';
  }

  @override
  String friendsInvitedYou(String name) {
    return '$name عزمك على روم · ادخل';
  }

  @override
  String get friendsInvites => 'دعوات ليك';

  @override
  String get friendsJoin => 'ادخل';

  @override
  String get friendsRequests => 'طلبات صداقة';

  @override
  String get friendsWantsYou => 'عايز يبقى من أصحابك';

  @override
  String get friendsDecline => 'رفض';

  @override
  String get friendsAccept => 'قبول';

  @override
  String get friendsYours => 'أصحابك';

  @override
  String get friendsNone => 'لسه مفيش. اللي تلعب معاهم أونلاين هيظهروا تحت.';

  @override
  String friendsInLobby(int count) {
    return 'في روم · $count على الترابيزة';
  }

  @override
  String get friendsPlaying => 'في ماتش دلوقتي';

  @override
  String get friendsAway => 'مش موجود دلوقتي';

  @override
  String get friendsInvited => 'اتعزم';

  @override
  String get friendsInvite => 'اعزم';

  @override
  String get friendsRecent => 'لعبت معاهم قريب';

  @override
  String friendsMatchesTogether(int count) {
    return '$count ماتش سوا';
  }

  @override
  String get friendsPending => 'مستني رده';

  @override
  String get friendsAdd => 'أضف';

  @override
  String get friendsInviteToRoom => 'اعزم أصحابك';

  @override
  String get authEmail => 'الإيميل';

  @override
  String get authPassword => 'كلمة السر';

  @override
  String get authPasswordAgain => 'كلمة السر تاني';

  @override
  String get authNewPassword => 'كلمة السر الجديدة';

  @override
  String get authPasswordRule => '8 حروف على الأقل';

  @override
  String get authShow => 'إظهار';

  @override
  String get authHide => 'إخفاء';

  @override
  String get authCode => 'الكود';

  @override
  String get authGoogle => 'كمّل بحساب جوجل';

  @override
  String get authGoogleContinue => 'كمّل في المتصفح وارجع للعبة.';

  @override
  String get authGoogleTaken =>
      'حساب جوجل ده مربوط بحساب تاني في اللعبة. لو دخلت عليه، الجهاز ده هيسيب حساب الضيف.';

  @override
  String get authGoogleUseExisting => 'ادخل بحساب جوجل ده';

  @override
  String get authGoogleKeepGuest => 'خلّيني ضيف بعملاتي وحاجاتي';

  @override
  String get authGuestTitle => 'سجّل دخول';

  @override
  String get authGuestBody => 'مشترياتك وتقدّمك يفضلوا معاك على أي موبايل.';

  @override
  String get authCreate => 'كمّل بالإيميل';

  @override
  String get authCreateBody => 'نفس تقدّمك الحالي هيتنقل للحساب زي ما هو.';

  @override
  String get authHaveAccount => 'عندي حساب · دخول';

  @override
  String get authSendCode => 'ابعت الكود';

  @override
  String get authVerifyTitle => 'أكّد الإيميل';

  @override
  String authVerifyBody(String email) {
    return 'بعتنا كود من 6 أرقام لـ $email. اكتبه هنا أو افتح اللينك اللي في الإيميل.';
  }

  @override
  String get authVerify => 'تأكيد';

  @override
  String get authResend => 'ابعت الكود تاني';

  @override
  String authResendIn(int seconds) {
    return 'ابعته تاني بعد $seconds ث';
  }

  @override
  String get authResent => 'اتبعت تاني.';

  @override
  String get authWelcome => 'أهلًا بيك. حسابك جاهز.';

  @override
  String get authSignIn => 'دخول';

  @override
  String get authSignInBody =>
      'هتدخل على حسابك، والتقدّم اللي على الجهاز ده كضيف مش هيتنقل له.';

  @override
  String get authRemember => 'تذكّرني';

  @override
  String get authForgot => 'نسيت كلمة السر؟';

  @override
  String get authForgotBody =>
      'اكتب إيميل حسابك وهنبعتلك كود تعمل بيه كلمة سر جديدة.';

  @override
  String get authResetTitle => 'كلمة سر جديدة';

  @override
  String get authResetSave => 'حفظ';

  @override
  String get authPasswordChanged => 'كلمة السر اتغيرت.';

  @override
  String get authChangePassword => 'تغيير كلمة السر';

  @override
  String get authSetPassword => 'اعمل كلمة سر';

  @override
  String get authSignOut => 'خروج';

  @override
  String get authVerified => 'إيميل متأكد';

  @override
  String get authViaGoogle => 'جوجل';

  @override
  String get authViaPassword => 'كلمة سر';

  @override
  String get authSafe =>
      'حسابك محفوظ. لو غيرت موبايلك ادخل بنفس الحساب وكل حاجة هترجع.';

  @override
  String get authWeakPassword => 'كلمة السر لازم تبقى 8 حروف على الأقل.';

  @override
  String get authWrongPassword => 'الإيميل أو كلمة السر مش مظبوطين.';

  @override
  String get authNotConfirmed => 'الإيميل لسه متأكدش. شوف الكود اللي وصلك.';

  @override
  String get authSamePassword => 'دي نفس كلمة السر القديمة.';

  @override
  String get authMismatch => 'كلمتين السر مش زي بعض.';

  @override
  String get authProviderOff => 'الطريقة دي مش متاحة دلوقتي.';

  @override
  String get authAccount => 'الحساب';

  @override
  String get authGuestBadge => 'ضيف';

  @override
  String get authManage => 'إدارة';

  @override
  String get profileStatMatches => 'ماتشات';

  @override
  String get profileStatOnline => 'أونلاين';

  @override
  String get profileStatLetters => 'رسايل الشخصيات';

  @override
  String get casebookTitle => 'ملف القضايا';

  @override
  String get casebookTonight => 'الليلة';

  @override
  String get casebookSeason => 'الموسم';

  @override
  String get casebookLegacy => 'السجل';

  @override
  String casebookDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'باقي $n يوم على قفلة الموسم',
      few: 'باقي $n أيام على قفلة الموسم',
      two: 'باقي يومين على قفلة الموسم',
      one: 'باقي يوم على قفلة الموسم',
      zero: 'الموسم بيقفل النهارده',
    );
    return '$_temp0';
  }

  @override
  String get casebookWeekly => 'قضية الأسبوع';

  @override
  String get casebookBonus => 'اقفل التلات قضايا وخد كمان';

  @override
  String get casebookBonusTaken => 'قفلت قضايا النهارده كلها';

  @override
  String casebookFrom(String name) {
    return 'من ال$name';
  }

  @override
  String get casebookClaim => 'استلم';

  @override
  String get casebookClaimed => 'اتقفلت';

  @override
  String get casebookClaimError => 'ماستلمناش، جرّب تاني';

  @override
  String casebookLevel(int n) {
    return 'المستوى $n';
  }

  @override
  String casebookXp(int xp, int next) {
    return '$xp / $next';
  }

  @override
  String casebookXpGain(int n) {
    return '+$n نقطة';
  }

  @override
  String get casebookSeasonDone => 'قفلت الموسم كله';

  @override
  String get casebookTitleReward => 'لقب جديد';

  @override
  String get casebookItemReward => 'زينة جديدة';

  @override
  String casebookRank(int n) {
    return 'رتبة المجلس $n';
  }

  @override
  String get casebookAchievements => 'الإنجازات';

  @override
  String casebookReady(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n حاجة جاهزة تستلمها',
      few: '$n حاجات جاهزة تستلمها',
      two: 'حاجتين جاهزين تستلمهم',
      one: 'حاجة جاهزة تستلمها',
    );
    return '$_temp0';
  }

  @override
  String get casebookFailed => 'مقدرناش نفتح الملف دلوقتي';

  @override
  String get casebookRetry => 'جرّب تاني';

  @override
  String get casebookResult => 'ملف القضايا اتحرّك · افتحه';

  @override
  String caseFinish(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'العب $n ماتش أونلاين للآخر',
      few: 'العب $n ماتشات أونلاين للآخر',
      two: 'العب ماتشين أونلاين للآخر',
      one: 'العب ماتش أونلاين للآخر',
    );
    return '$_temp0';
  }

  @override
  String caseWin(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'اكسب $n ماتش',
      few: 'اكسب $n ماتشات',
      two: 'اكسب ماتشين',
      one: 'اكسب ماتش',
    );
    return '$_temp0';
  }

  @override
  String caseHost(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'افتح $n ترابيزة واقفلهم للآخر',
      few: 'افتح $n ترابيزات واقفلهم للآخر',
      two: 'افتح ترابيزتين واقفلهم للآخر',
      one: 'افتح ترابيزة واقفلها للآخر',
    );
    return '$_temp0';
  }

  @override
  String caseReunion(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'العب تاني مع $n ناس قعدت معاهم قبل كده',
      one: 'العب تاني مع حد قعدت معاه قبل كده',
    );
    return '$_temp0';
  }

  @override
  String casePublic(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'اقعد على $n ترابيزة عامة',
      few: 'اقعد على $n ترابيزات عامة',
      two: 'اقعد على ترابيزتين عامين',
      one: 'اقعد على ترابيزة عامة',
    );
    return '$_temp0';
  }

  @override
  String caseInvite(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'اعزم $n أصحاب يلعبوا معاك',
      one: 'اعزم صاحب يلعب معاك',
    );
    return '$_temp0';
  }

  @override
  String caseStreak(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'العب $n يوم ورا بعض',
      few: 'العب $n أيام ورا بعض',
      two: 'العب يومين ورا بعض',
      one: 'العب النهارده',
    );
    return '$_temp0';
  }

  @override
  String caseDailies(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'اقفل قضايا $n يوم كامل',
      few: 'اقفل قضايا $n أيام كاملة',
      two: 'اقفل قضايا يومين كاملين',
      one: 'اقفل قضايا يوم كامل',
    );
    return '$_temp0';
  }

  @override
  String caseLevel(int n) {
    return 'وصّل للمستوى $n في الموسم';
  }

  @override
  String casebookProgress(int progress, int target) {
    return '$progress من $target';
  }

  @override
  String get onlineRoomUnavailable => 'الترابيزة دي مش متاحة ليك.';

  @override
  String get onlineNameNotAllowed => 'الاسم ده مش مسموح. اختار اسم تاني.';

  @override
  String get onlineAccountRestricted => 'حسابك مش هيقدر يدخل هنا دلوقتي.';

  @override
  String get safetyCategory => 'إيه اللي حصل؟';

  @override
  String get safetyCatHarassment => 'مضايقة';

  @override
  String get safetyCatHate => 'كراهية أو عنصرية';

  @override
  String get safetyCatSexual => 'محتوى جنسي';

  @override
  String get safetyCatThreat => 'تهديد';

  @override
  String get safetyCatSpam => 'سبام';

  @override
  String get safetyCatCheating => 'غش';

  @override
  String get safetyCatName => 'اسم مش لايق';

  @override
  String get safetyCatOther => 'حاجة تانية';

  @override
  String get safetyLimited => 'وصلت للحد بتاع النهارده.';

  @override
  String get safetyNoticeWarn =>
      'اتعملّك بلاغ ووصلك تحذير. خلّي القعدة نضيفة ومحترمة.';

  @override
  String get safetyNoticeVoice => 'الصوت مقفول لحسابك.';

  @override
  String get safetyNoticePublic => 'الترابيزات العامة مقفولة لحسابك.';

  @override
  String get safetyNoticeSuspend => 'اللعب الأونلاين مقفول لحسابك.';

  @override
  String safetyNoticeUntil(String date) {
    return 'لحد $date.';
  }

  @override
  String get safetyNoticeForever => 'بشكل نهائي.';

  @override
  String get safetyNoticeOk => 'تمام';

  @override
  String get adminSafetyTitle => 'البلاغات';

  @override
  String get adminSafetyOpen => 'مفتوحة';

  @override
  String get adminSafetyActioned => 'اتاخد فيها إجراء';

  @override
  String get adminSafetyDismissed => 'اترفضت';

  @override
  String get adminSafetyCtxLobby => 'اللوبي';

  @override
  String get adminSafetyCtxMatch => 'الماتش';

  @override
  String get adminSafetyCtxResult => 'النتيجة';

  @override
  String get adminSafetyCtxFriends => 'الأصحاب';

  @override
  String adminSafetyTarget(String name, int open, int actioned) {
    return '$name · $open مفتوحة · $actioned إجراء';
  }

  @override
  String get adminSafetyDismiss => 'رفض البلاغ';

  @override
  String get adminSafetyWarn => 'تحذير';

  @override
  String get adminSafetyNoVoice => 'منع الصوت 7 أيام';

  @override
  String get adminSafetyNoPublic => 'منع الترابيزات العامة 7 أيام';

  @override
  String adminSafetySuspendDays(int days) {
    return 'إيقاف $days يوم';
  }

  @override
  String get adminSafetySuspendForever => 'إيقاف نهائي';

  @override
  String get adminSafetyPurge => 'امسح القديم حسب مدة الاحتفاظ';

  @override
  String get adminSafetyMore => 'اعرض أكتر';

  @override
  String get adminSafetyOpenQueue => 'طابور البلاغات';

  @override
  String get witnessWhispersTitle => 'الهمسات';

  @override
  String witnessWhisperLine(String from, String to) {
    return '$from همس لـ$to';
  }

  @override
  String get witnessWhisperMasked => 'مخفية: إنت عامل بلوك للي بعتها.';

  @override
  String get witnessWhisperReport => 'بلّغ عن الهمسة دي';

  @override
  String get witnessWhispersDisclosure =>
      'اللي خرجوا من اللعبة بيشوفوا الهمسات';

  @override
  String get thursdayNight => 'ليلة الخميس';

  @override
  String thursdayProgress(int count) {
    return 'الماتشات: $count/2';
  }

  @override
  String get thursdayLine =>
      'كل خميس من 8 بالليل: ماتشين هنا = 40 نقطة موسم وختم.';

  @override
  String get thursdayOpensLater => 'بتفتح الساعة 8 بالليل';

  @override
  String get thursdayOpenRoom => 'افتح أوضة الخميس';

  @override
  String get thursdayJoinRoom => 'ادخل أوضة الخميس';

  @override
  String get thursdayDone => 'خدت ختم الخميس. تقدر تلعب عادي.';

  @override
  String get lobbyReadyAction => 'أنا جاهز';

  @override
  String get lobbyUnreadyAction => 'مش جاهز';

  @override
  String lobbyReadyCount(int ready, int total) {
    return '$ready من $total جاهزين';
  }

  @override
  String get witnessSeatQuiet => 'لسه محدش عمل حاجة مع الكرسي ده';

  @override
  String get witnessNightTitle => 'بالليل';

  @override
  String get witnessWhisperReported => 'وصلنا البلاغ';

  @override
  String get witnessManageSeat => 'إدارة الكرسي';

  @override
  String get witnessLetterOpen => 'افتح الهمسة';

  @override
  String get onlineWeatherRetry => 'جرّب دلوقتي';

  @override
  String get xpUnit => 'نقطة';

  @override
  String inviteFirstMatchNotice(String name, int coins) {
    return '$name لعب أول ماتش — خدت $coins عملة';
  }

  @override
  String inviteProgressNotice(int count) {
    return 'صاحبك لعب $count من 3';
  }

  @override
  String inviteSettledNotice(String name, int coins) {
    return '$name كمّل التلات ماتشات — خدت $coins عملة';
  }

  @override
  String inviteSettledCounter(
    int season,
    int seasonCap,
    int lifetime,
    int lifetimeCap,
  ) {
    return 'دعوات كملت: $season/$seasonCap الموسم ده · $lifetime/$lifetimeCap الكل';
  }

  @override
  String get inviteNoticeFriend => 'صاحبك';

  @override
  String get partnerDetective => 'المحقق';

  @override
  String get partnerDoctor => 'الدكتور';

  @override
  String get partnerMafia => 'المافيا';

  @override
  String get partnerCitizen => 'المواطن';

  @override
  String get partnerBusy => 'تقدر تغيّر رفيقك بعد ما الماتش يخلص';

  @override
  String get titlesNone =>
      'لسه معندكش ألقاب — الألقاب بتيجي من الموسم والدعوات';

  @override
  String get titlesUnequip => 'من غير لقب';

  @override
  String get passInventoryTitle => 'لسه عندك مكافآت النهارده';

  @override
  String get passInventoryDailyAd => 'إعلان اليوم بمكافأته';

  @override
  String get passInventoryExtraSpin => 'لفة زيادة للعجلة';

  @override
  String get passInventoryExtraCoffer => 'خزنة زيادة';

  @override
  String get passInventoryOpen => 'افتح المكافآت';

  @override
  String get profilePlatePreview => 'كده اسمك بيبان:';

  @override
  String get storeRevealTitle => 'بقى بتاعك';

  @override
  String get storeEquipNow => 'البسه دلوقتي';

  @override
  String get storeEquipLater => 'بعدين';

  @override
  String get storeRevealDone => 'تمام';

  @override
  String get storeChangesFrame =>
      'بيظهر حوالين صورتك في الترابيزة والبروفايل والأصحاب ولوحة المجلس';

  @override
  String get storeChangesPlate =>
      'اسمك بيظهر عليه في الترابيزة والبروفايل والأصحاب والنتيجة';

  @override
  String get storeChangesPack =>
      'بيلبّس الأوضة اللي انت هوستها: خلفية المراحل العامة وانتقالاتها، أونلاين وفي القعدة';

  @override
  String get storeChangesNarrator =>
      'صوت الراوي المسجّل وجمله وشكلها في كل مرحلة عامة، أونلاين وفي القعدة';

  @override
  String get storeChangesBundle =>
      'كل حاجة فيها بقت عندك، والبس اللي تحبه من المجموعة';

  @override
  String get storeTryOn => 'جرّبه';

  @override
  String get storeWearing => 'لابسه دلوقتي';

  @override
  String get titlesHeading => 'ألقابك';

  @override
  String partnerCasebookLine(String who) {
    return '$who: كل قضية بتقفلها بتتكتب هنا';
  }

  @override
  String lobbyReadyCountdown(int seconds) {
    return 'فاضل $seconds ثانية تأكد إنك جاهز';
  }

  @override
  String get inviteSheetTitle => 'ادعي صحابك';

  @override
  String get inviteTabFriends => 'الأصحاب';

  @override
  String get inviteTabSearch => 'دوّر بالاسم';

  @override
  String get inviteTabNearby => 'ناس قريبة';

  @override
  String get inviteSend => 'ادعي';

  @override
  String get inviteSent => 'اتبعتت';

  @override
  String get inviteFailed => 'ماوصلتش، جرّب تاني';

  @override
  String get inviteSearchHint => 'اكتب الاسم أو @اليوزر';

  @override
  String get inviteSearchEmpty => 'مفيش حد بالاسم ده';

  @override
  String get inviteSearchShort => 'اكتب حرفين على الأقل';

  @override
  String get inviteNearbyEmpty => 'مفيش حد هنا دلوقتي';

  @override
  String get inviteFriendsEmpty => 'لسه معندكش أصحاب — دوّر بالاسم';

  @override
  String get inviteFilterNear => 'قريبين منك';

  @override
  String get inviteFilterOnline => 'أونلاين دلوقتي';

  @override
  String get inviteFilterPlayed => 'لعبت معاهم';

  @override
  String get inviteFilterLevel => 'نفس مستواك';

  @override
  String get inviteStateOnline => 'أونلاين';

  @override
  String get inviteStateLobby => 'في أوضة';

  @override
  String get inviteStatePlaying => 'بيلعب';

  @override
  String get inviteStateAway => 'مش موجود';

  @override
  String inviteLevel(int level) {
    return 'مستوى $level';
  }

  @override
  String get inviteMore => 'هات كمان';

  @override
  String get inviteIncomingTitle => 'دعوة للعب';

  @override
  String inviteIncomingBody(String name) {
    return '$name بيدعوك تلعبوا مع بعض';
  }

  @override
  String inviteIncomingCode(String code) {
    return 'أوضة $code';
  }

  @override
  String get inviteEnter => 'ادخل';

  @override
  String get inviteLater => 'بعدين';

  @override
  String get inviteRoomGone => 'الأوضة بدأت أو اتقفلت';

  @override
  String get profileHandleLabel => 'اسم المستخدم';

  @override
  String get profileHandleHint => 'من 3 لـ 20 حرف أو رقم أو _';

  @override
  String get profileHandleSave => 'غيّره';

  @override
  String get profileHandleTaken => 'الاسم ده محجوز';

  @override
  String get profileHandleWait => 'تقدر تغيّره تاني بعد أسبوع';

  @override
  String get profileHandleRefused => 'الاسم ده مش مسموح';

  @override
  String get profileHandleInvalid => 'حروف وأرقام و _ بس، من 3 لـ 20';

  @override
  String get profileHideFromSearch => 'ماتظهرنيش في البحث';

  @override
  String get profileMuteStrangers => 'ماتجيليش دعوات من ناس مش صحابي';

  @override
  String get pushChannelInvites => 'دعوات اللعب';

  @override
  String get pushChannelInvitesDesc => 'لما حد يدعوك لأوضته';

  @override
  String get pushChannelSocial => 'الأصحاب';

  @override
  String get pushChannelSocialDesc => 'طلبات الصداقة والقبول';

  @override
  String get pushChannelGame => 'الأوضة واللعب';

  @override
  String get pushChannelGameDesc => 'لما الأوضة تبدأ أو الليل ينزل';

  @override
  String get pushChannelDaily => 'تذكيرات';

  @override
  String get pushChannelDailyDesc => 'العجلة وليلة الخميس وتذكيرات خفيفة';

  @override
  String get pushSettingsTitle => 'الإشعارات';

  @override
  String get pushSettingsHint =>
      'الدعوات وبداية الأوضة والمكافآت اليومية. مفيش إشعار بيقول دور حد أو اللي حصل في الليل.';

  @override
  String get pushSettingsIosHint =>
      'على الآيفون الإشعارات بتشتغل بس لما تضيف الموقع للشاشة الرئيسية: من سفاري دوس مشاركة ثم «إضافة إلى الشاشة الرئيسية»، وافتحه من الأيقونة.';

  @override
  String get revealWhispersNotice =>
      'في الأوضة دي الهمسات هتتكشف للكل بعد الماتش';

  @override
  String get revealWhispersButton => 'الهمسات';

  @override
  String get revealWhispersTitle => 'همسات الماتش';

  @override
  String get revealWhispersEmpty => 'محدش همس في الماتش ده';

  @override
  String get revealWhispersMasked => 'همسة من لاعب انت عامله بلوك';

  @override
  String get revealWhispersFailed => 'ماقدرناش نجيب الهمسات';

  @override
  String get onboardAccountTitle => 'تحب تحفظ تقدمك؟';

  @override
  String get onboardAccountHint =>
      'سجّل دخول بجوجل أو إيميل علشان عملاتك ورتبتك وأصحابك يفضلوا معاك على أي موبايل. أو كمّل من غير تسجيل، وتقدر تربط حسابك بعدين من البروفايل من غير ما تخسر حاجة.';

  @override
  String get onboardAccountSignIn => 'سجّل دخول (جوجل أو إيميل)';

  @override
  String get onboardAccountGuest => 'كمّل من غير تسجيل';

  @override
  String onboardAccountSignedIn(String email) {
    return 'متسجّل بـ $email';
  }

  @override
  String get onboardAccountSignedInPlain => 'حسابك متسجّل';

  @override
  String get deleteAccountRow => 'احذف حسابي وبياناتي';

  @override
  String get deleteAccountTitle => 'تحذف حسابك؟';

  @override
  String get deleteAccountBody =>
      'هنمسح حسابك وعملاتك وحاجاتك ورتبتك وأصحابك وكل بياناتك الأونلاين من السيرفر، ومش هنقدر نرجّعهم تاني. اللي على موبايلك (سجل الماتشات القديمة) بيفضل، وتقدر تمسحه من بيانات التطبيق في إعدادات الموبايل.';

  @override
  String get deleteAccountKept =>
      'بلاغات الإساءة اللازمة وسجلات الدفع بتتحفظ مدة محدودة من غير ما تتربط بحسابك.';

  @override
  String get deleteAccountConfirm => 'فاهم إن ده نهائي ومفيش رجوع';

  @override
  String get deleteAccountAction => 'احذف نهائيًا';

  @override
  String get deleteAccountCancel => 'مش دلوقتي';

  @override
  String get deleteAccountDone => 'اتمسح حسابك وبياناتك';

  @override
  String get deleteAccountDoneHint =>
      'لو دخلت الأونلاين تاني هتبدأ كلاعب جديد.';

  @override
  String get deleteAccountInRoom =>
      'إنت لسه في أوضة. اخرج منها الأول وبعدين احذف حسابك.';

  @override
  String get deleteAccountOrder =>
      'عندك طلب دفع لسه بيتراجع. استنى لحد ما يتقفل وبعدين احذف حسابك.';

  @override
  String get deleteAccountWebTitle => 'أو اطلب الحذف من الموقع';

  @override
  String get deleteAccountWebOpen => 'افتح صفحة حذف البيانات';

  @override
  String get deleteAccountWebCopied => 'اتنسخ اللينك';

  @override
  String get accountLegalTitle => 'الشروط والخصوصية';

  @override
  String get errOffline =>
      'مفيش اتصال بالسيرفر دلوقتي. اتأكد إن النت شغال وجرّب تاني.';

  @override
  String get errRetry => 'جرّب تاني';

  @override
  String get errRateLimited => 'بتعمل حاجات كتير بسرعة. استنى شوية وجرّب تاني.';

  @override
  String get errRoundClosed =>
      'الجولة دي خلصت. خليك في الطابور واستنى اللي جاية.';

  @override
  String get errGeneric => 'حصلت مشكلة عندنا. جرّب تاني كمان شوية.';

  @override
  String get errSession => 'الجلسة خلصت. اقفل اللعبة وافتحها تاني.';

  @override
  String get errCoins => 'رصيدك مش كفاية.';

  @override
  String get errUnavailable => 'ده مش متاح دلوقتي. جرّب بعدين.';

  @override
  String get errNotAllowed => 'مش مسموح ليك بالحاجة دي دلوقتي.';

  @override
  String get errNotHost => 'ده للمضيف بس.';

  @override
  String get errAlreadyOwned => 'معاك ده بالفعل.';

  @override
  String get errInRoom => 'إنت لسه في أوضة. اخرج منها الأول.';

  @override
  String get errOrderOpen => 'عندك طلب دفع لسه مفتوح.';

  @override
  String get errPurchaseRequired => 'ده محتاج شراء الأول.';

  @override
  String get updateRequiredTitle => 'حدّث التطبيق';

  @override
  String get updateRequiredBody =>
      'فيه نسخة أحدث من اللعبة، ولازم تحدّث علشان تكمّل. النسخة دي مش هتشتغل بعد كده.';

  @override
  String get updateRequiredStore => 'افتح Google Play';

  @override
  String get updateRequiredReload => 'حدّث الصفحة';

  @override
  String get updateSoftTitle => 'فيه نسخة جديدة';

  @override
  String get updateSoftBody => 'نزلت نسخة أحدث من اللعبة على Google Play.';

  @override
  String get updateSoftNow => 'حدّث دلوقتي';

  @override
  String get updateSoftLater => 'بعدين';

  @override
  String get updateStoreFailed =>
      'مقدرناش نفتح Google Play. افتحه وحدّث اللعبة.';

  @override
  String get webAdAppCta => 'نزّل التطبيق — إعلانات أقل';

  @override
  String get webAdPlayCaption => 'سيد المافيا على Google Play';

  @override
  String get webAdCouncilTitle => 'المجلس والخزنة مستنيينك';

  @override
  String get webAdPlayBody => 'العب مع أصحابك على أندرويد بإعلانات أقل.';

  @override
  String get webAdCouncilBody => 'اجمع عملاتك وافتح شكل جديد للقعدة.';

  @override
  String get webAdOpenPlay => 'افتح Google Play';

  @override
  String get webAdContinue => 'كمّل اللعب';

  @override
  String get webAdCountdown => 'الإعلان هيخلص بعد لحظة';

  @override
  String get onboardNeedName => 'اكتب اسمك عشان نكمّل.';

  @override
  String get onboardNeedGender => 'اختار «ولد» أو «بنت» عشان نكمّل.';

  @override
  String get onboardNeedPact => 'علّم على المربعات اللي فوق عشان نكمّل.';

  @override
  String get toolExtraMinuteName => 'دقيقة زيادة';

  @override
  String get toolExtraMinuteDesc =>
      '45 ثانية زيادة على دورك لما الكلام يبقى بالدور.';

  @override
  String get toolAnonNoteName => 'ورقة من غير اسم';

  @override
  String get toolAnonNoteDesc => 'رسالة قصيرة للترابيزة كلها من غير اسمك.';

  @override
  String get toolLastWillName => 'وصيّة';

  @override
  String get toolLastWillDesc =>
      'بعد ما تخرج، تسيب رسالة قصيرة الكل يقراها على طول.';

  @override
  String get toolSpotlightName => 'كشّاف';

  @override
  String get toolSpotlightDesc =>
      'تختار لاعب يرد عليك، والكل شايف. لو الكلام بالدور، هو اللي بيتكلم بعده.';

  @override
  String get toolObjectionName => 'اعتراض';

  @override
  String get toolObjectionDesc =>
      '30 ثانية زيادة على دورك لما الكلام يبقى بالدور.';

  @override
  String get toolLastWordName => 'كلمة أخيرة';

  @override
  String get toolLastWordDesc =>
      'لو اتطلّعت، الكل يعرف إنك اخترت لاعب، ولو الكلام بالدور هو اللي يبدأ بكرة.';

  @override
  String get toolVoteShieldName => 'درع الصوت';

  @override
  String get toolVoteShieldDesc =>
      'الليلة الجاية محدش يقدر يسكّتك، فصوتك بكرة محفوظ.';

  @override
  String get toolHalfDoorName => 'باب موارب';

  @override
  String get toolHalfDoorDesc =>
      'الليلة الجاية: لا تسكيت ولا كشف يوصلك، بس القتل يوصل.';

  @override
  String get toolDoubleVoteName => 'صوت مضاعف';

  @override
  String get toolDoubleVoteDesc => 'صوتك بـ 2 في تصويت النهارده، والكل شايف.';

  @override
  String get toolCamouflageName => 'تمويه';

  @override
  String get toolCamouflageDesc =>
      'لو المحقق كشفك الليلة الجاية، يطلعله «مش واضح».';

  @override
  String get toolRevoteName => 'إعادة التصويت';

  @override
  String get toolRevoteDesc =>
      'التصويت يتعاد مرة كمان بين اللي خدوا أصوات، سواء حد اتطلّع أو الأصوات اتعادلت.';

  @override
  String get toolGraveVoteName => 'صوت من القبر';

  @override
  String get toolGraveVoteDesc => 'بعد ما تخرج، تصوّت مرة في أول تصويت جاي.';

  @override
  String get toolSenseName => 'إحساس';

  @override
  String get toolSenseDesc =>
      'تختار 3 لاعيبة، والراوي يهمسلك: فيه مافيا بينهم ولا لأ.';

  @override
  String get toolImpersonateName => 'انتحال شخصية';

  @override
  String get toolImpersonateDesc =>
      'الليلة الجاية المحقق يشوفك «مواطن» أو «مافيا» على حسب ما تختار.';

  @override
  String get toolNarratorWhisperName => 'همسة الراوي';

  @override
  String get toolNarratorWhisperDesc =>
      'تختار لاعبين، والراوي يقولك أنت بس: فيه مافيا بينهم؟';

  @override
  String get toolLockDoorName => 'قفل الباب';

  @override
  String get toolLockDoorDesc =>
      'الليلة الجاية محدش يوصلك: لا قتل ولا تسكيت ولا طلقة ولا كشف.';

  @override
  String get toolAppealName => 'استئناف';

  @override
  String get toolAppealDesc =>
      'لو اتطلّعت، خروجك مايتمّش إلا لو أكتر من تلتين الأصوات عليك.';

  @override
  String get storeTabTools => 'الأدوات';

  @override
  String get toolsIntro =>
      'أدوات بتفرق جوّه الماتش الأونلاين. لحد 4 أدوات في الماتش، منهم 2 تقيلة.';

  @override
  String get toolTierLight => 'خفيفة';

  @override
  String get toolTierMedium => 'متوسطة';

  @override
  String get toolTierHeavy => 'تقيلة';

  @override
  String toolCharges(int count) {
    return 'معاك $count';
  }

  @override
  String toolPack(int count, int price) {
    return '$count × $price';
  }

  @override
  String get toolBuyFailed => 'الشرا ماتمّش. جرّب تاني.';

  @override
  String get toolNotEnough => 'الكوينز مش كفاية.';

  @override
  String get toolsInMatch => 'أدواتك';

  @override
  String get toolUse => 'استخدم';

  @override
  String get toolUsed => 'اتستخدمت';

  @override
  String get toolNoneOwned => 'معاكش أدوات لسه. هاتها من المتجر.';

  @override
  String toolPickTargets(int count) {
    return 'اختار $count';
  }

  @override
  String get toolNoteHint => 'اكتب رسالتك (140 حرف)';

  @override
  String get toolImpersonateCitizen => 'اظهر مواطن';

  @override
  String get toolImpersonateMafia => 'اظهر مافيا';

  @override
  String get toolRefused => 'مش متاحة دلوقتي.';

  @override
  String get toolNeedsTurns => 'الأداة دي بتشتغل لما الكلام يبقى بالدور بس';

  @override
  String get toolSilencedToday => 'المتسكّت مايقدرش يستخدم الأداة دي النهارده';

  @override
  String onlineLastWordLine(String name, String target) {
    return 'الكلمة الأخيرة من $name لـ$target';
  }

  @override
  String get modeStoriesTitle => 'قصص';

  @override
  String get storiesTitle => 'قصص وتحقيقات';

  @override
  String get storiesSubtitle =>
      'كل تفصيلة لها معنى. مفيش معلومة بتتولد من الهوا.';

  @override
  String get storiesLoadError => 'الملفات مش راضية تفتح دلوقتي.';

  @override
  String get storiesRetry => 'حاول تاني';

  @override
  String get storiesBestScore => 'أحسن نتيجة';

  @override
  String get storiesNoScore => 'لسه ماتحلّتش';

  @override
  String get storiesLocked => 'الملف مقفول';

  @override
  String get storiesUnlockRule => 'حل 3 ملفات من نفس التصنيف عشان تفتحه';

  @override
  String get storiesMinutes => 'دقيقة';

  @override
  String get storiesDifficulty => 'الصعوبة';

  @override
  String get storiesStart => 'افتح القضية';

  @override
  String get storiesPlayerCountTitle => 'كام محقق هيلعب؟';

  @override
  String get storiesPlayers => 'لاعب';

  @override
  String get storiesSolo => 'محقق لوحده';

  @override
  String get storiesGroup => 'تمرير الموبايل';

  @override
  String get storiesActionsLeft => 'نقط التحرك الباقية';

  @override
  String get storiesClues => 'الأدلة المفتوحة';

  @override
  String get storiesNoClues => 'لسه مافيش دليل اتفتح';

  @override
  String get storiesInvestigate => 'نفّذ التحرك';

  @override
  String get storiesAccuse => 'وجّه الاتهام';

  @override
  String get storiesRound => 'الجولة';

  @override
  String get storiesPlayer => 'اللاعب';

  @override
  String get storiesHoldToReveal => 'دوس مطوّل عشان تشوف كارتك السري';

  @override
  String get storiesCoverAndPass => 'غطّي الكارت ومرّر الموبايل';

  @override
  String get storiesInvolved => 'إنت متورط في الجريمة';

  @override
  String get storiesNotInvolved => 'إنت مش متورط';

  @override
  String get storiesPrivateClue => 'دليلك السري';

  @override
  String get storiesPersonalObjective => 'هدفك الشخصي';

  @override
  String get storiesDiscussion => 'وقت النقاش';

  @override
  String get storiesEndDiscussion => 'اقفل النقاش';

  @override
  String get storiesSharedPick => 'اختاروا تحرك تحقيق واحد';

  @override
  String get storiesVoteHandoff => 'سلّم الموبايل للتصويت السري';

  @override
  String get storiesVote => 'صوّت في السر';

  @override
  String get storiesCulprit => 'المتهم';

  @override
  String get storiesMotive => 'الدافع';

  @override
  String get storiesMethod => 'الطريقة';

  @override
  String get storiesChoose => 'اختار';

  @override
  String get storiesConfirmAccusation => 'ثبّت الاتهام';

  @override
  String get storiesReenactment => 'إعادة التمثيل';

  @override
  String get storiesNextBeat => 'الخطوة اللي بعدها';

  @override
  String get storiesFinishReveal => 'شوف النتيجة';

  @override
  String get storiesScore => 'النتيجة';

  @override
  String get storiesSolved => 'الحل مظبوط';

  @override
  String get storiesMissed => 'في خيط وقع منكم';

  @override
  String get storiesBackToFiles => 'ارجع للملفات';

  @override
  String get toolAnswerYes => 'الراوي بيهمسلك: أيوه، فيه مافيا بينهم.';

  @override
  String get toolAnswerNo => 'الراوي بيهمسلك: لأ، مفيش مافيا بينهم.';

  @override
  String get toolAnswerOk => 'تمام';

  @override
  String toolFeedUsed(String who, String tool) {
    return '$who استخدم: $tool';
  }

  @override
  String get toolFeedSecret => 'حد استخدم أداة سرّية';

  @override
  String toolFeedTargets(String names) {
    return 'على: $names';
  }

  @override
  String toolFeedAnonNote(String text) {
    return 'ورقة من غير اسم: $text';
  }

  @override
  String toolFeedLastWill(String text) {
    return 'وصيّة: $text';
  }

  @override
  String get toolFeedSeparator => '، ';

  @override
  String get toolFeedUnknownTool => 'أداة';

  @override
  String get investigateUnclear => 'مش واضح';

  @override
  String get investigateUnreachable => 'بابه مقفول';

  @override
  String get storeRolesTitle => 'الأدوار الجديدة';

  @override
  String get storeRolesIntro =>
      'تشتريه مرة واحدة ويتفتح في الأوض بتاعتك. الدور بيتوزع عشوائي وفي السر زي أي دور.';

  @override
  String get roleLockedHint =>
      'الدور ده بيتفتح لما تشتريه من المتجر، قسم الأدوات.';

  @override
  String get roleLockedPill => 'مقفول';

  @override
  String storyRewardGranted(int coins) {
    return 'أول حل للقصة: +$coins كوينز';
  }

  @override
  String get elderVoteMark => '×3';

  @override
  String get silencedMark => 'متسكّت';

  @override
  String get storiesBonusStep => 'شوف إعلان وخد خطوة تحقيق زيادة';

  @override
  String get modeBotsTitle => 'العب ضد الكمبيوتر';

  @override
  String get modeBotsBody => 'لوحدك، في أي وقت';

  @override
  String get botSheetPlayers => 'عدد اللاعيبة';

  @override
  String get botSheetStart => 'ابدأ الماتش';

  @override
  String get botYou => 'إنت';

  @override
  String botSaysSuspect(String speaker, String target) {
    return '$speaker: «أنا شاكك في $target.»';
  }

  @override
  String botSaysDoubt(String speaker, String target) {
    return '$speaker: «كلام $target مش داخل دماغي.»';
  }

  @override
  String botSaysWatch(String speaker, String target) {
    return '$speaker: «خلّوا بالكم من $target النهارده.»';
  }

  @override
  String get botPlayAgain => 'ماتش تاني';

  @override
  String botWinReward(int coins) {
    return 'فزت على الكمبيوتر: +$coins كوينز';
  }

  @override
  String get botSheetLevel => 'مستوى الكمبيوتر';

  @override
  String get botLevelEasy => 'سهل';

  @override
  String get botLevelNormal => 'عادي';

  @override
  String get botLevelHard => 'صعب';

  @override
  String get botHintOffer => 'شوف إعلان واعرف لاعب واحد مافيا ولا لأ';

  @override
  String get botHintPick => 'عايز تعرف مين؟';

  @override
  String botHintMafia(String name) {
    return '$name من المافيا.';
  }

  @override
  String botHintTown(String name) {
    return '$name مش من المافيا.';
  }

  @override
  String get storiesListen => 'اسمع القصة';

  @override
  String get modeBotsCardTitle => 'ضد الكمبيوتر';

  @override
  String get modeStoriesCardTitle => 'قصص وتحقيقات';

  @override
  String get modeMafiaTitle => 'المافيا';

  @override
  String get modeMafiaBody => 'مين القاتل وسطكم؟';

  @override
  String get modeHint => 'دوس على كارت';

  @override
  String get modeMafiaPick => 'هتلعبوها إزاي؟';

  @override
  String get modeStoriesCardBody => 'حل القضية لوحدك، دليل ورا دليل';

  @override
  String get botSheetBody =>
      'ماتش كامل في أي وقت: إنت ولاعيبة بيشكّوا ويتهموا ويصوّتوا. مش محتاج تستنى حد.';

  @override
  String get rolesDeckTitle => 'الأدوار';

  @override
  String get rolesPresetNormal => 'عادي';

  @override
  String get rolesPresetHard => 'صعب';

  @override
  String get rolesPresetCustom => 'على مزاجك';

  @override
  String rolesBalanceLine(int mafia, int town) {
    return '$mafia مافيا ضد $town';
  }

  @override
  String get rolesDeal => 'وزّع الكروت';

  @override
  String get rolesMore => 'أدوار تانية';

  @override
  String get rolePowerMafia => 'بيقتلوا واحد كل ليلة';

  @override
  String get rolePowerDetective => 'بيسأل عن واحد كل ليلة';

  @override
  String get rolePowerDoctor => 'بيحمي واحد كل ليلة';

  @override
  String get rolePowerCitizen => 'الباقي، بيتحسبوا لوحدهم';

  @override
  String get botTableLabel => 'على الترابيزة';

  @override
  String get botLevelEasyHint => 'بيغلطوا وبيصدّقوا بسرعة';

  @override
  String get botLevelNormalHint => 'بيشكّوا ويسألوا زي الناس';

  @override
  String get botLevelHardHint => 'بيكدبوا صح ومش هيسيبوك';

  @override
  String botRolesLine(String preset) {
    return 'الأدوار: $preset، والراوي شغال';
  }

  @override
  String botRolesLineMuted(String preset) {
    return 'الأدوار: $preset، والراوي مقفول';
  }

  @override
  String get rolesNoCitizenLeft => 'مفيش مواطن فاضل يبدّله.';

  @override
  String get sheetClose => 'اقفل';

  @override
  String get firstRunTagline => 'مين القاتل وسطكم؟';

  @override
  String get firstRunKindTitle => 'نكلّمك إزاي؟';

  @override
  String get firstRunKindHint => 'عشان نكتبلك الأدوار والرسايل صح';

  @override
  String get firstRunBoy => 'ولد';

  @override
  String get firstRunGirl => 'بنت';

  @override
  String get firstRunWelcomeBoy => 'أهلاً بيك';

  @override
  String get firstRunWelcomeBoyHint => 'اتقعد، الترابيزة مستنياك';

  @override
  String get firstRunWelcomeGirl => 'أهلاً بيكي';

  @override
  String get firstRunWelcomeGirlHint => 'اتقعدي، الترابيزة مستنياكي';

  @override
  String get firstRunAgreePrefix => 'عندي 18 سنة أو أكتر، وموافق على ';

  @override
  String get firstRunAgreeTerms => 'الشروط';

  @override
  String get firstRunAgreeAnd => ' و';

  @override
  String get firstRunAgreePrivacy => 'الخصوصية';

  @override
  String get firstRunKindNote => 'تقدر تغيّر الصيغة بعدين من بروفايلك';

  @override
  String get firstRunTermsTitle => 'قبل ما نبدأ';

  @override
  String homeOnlineRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أوضة أونلاين مستنية ناس',
      few: '$count أوض أونلاين مستنية ناس',
      two: 'أوضتين أونلاين مستنيين ناس',
      one: 'أوضة أونلاين مستنية ناس',
    );
    return '$_temp0';
  }

  @override
  String get firstRunLangOther => 'English';

  @override
  String get firstRunNameTitle => 'اسمك إيه؟';

  @override
  String get firstRunNameHint => 'ده اللي هيتكتب على كارتك وصحابك هيشوفوه';

  @override
  String get firstRunNamePlate => 'اسمك هنا';

  @override
  String get firstRunNameField => 'اكتب اسمك';

  @override
  String get firstRunNameNeed => 'حرفين على الأقل';

  @override
  String get firstRunSaveTitle => 'نحفظ لعبك؟';

  @override
  String get firstRunSaveHint => 'عشان كل حاجة تفضل معاك لو غيّرت موبايلك';

  @override
  String get firstRunKeepCoins => 'الكوينز واللي اشتريته';

  @override
  String get firstRunKeepLevel => 'مستواك وألقابك وصحابك';

  @override
  String get firstRunGoogle => 'كمّل بجوجل';

  @override
  String get firstRunEmail => 'كمّل بالإيميل';

  @override
  String get firstRunGuest => 'بعدين، العب كضيف';

  @override
  String get firstRunLater => 'تقدر تحفظ بعدين من بروفايلك';

  @override
  String homeGreeting(String name) {
    return 'أهلاً يا $name';
  }

  @override
  String get settingsSaved => 'اتحفظ';

  @override
  String get settingsGroupRules => 'قواعد الماتش';

  @override
  String get settingsGroupRulesHint => 'كل ماتش جديد بيبدأ بيها';

  @override
  String get settingsDiscussion => 'وقت النقاش';

  @override
  String get settingsVoteOpen => 'مكشوف';

  @override
  String get settingsVoteSecret => 'سري';

  @override
  String get settingsVoteLabel => 'التصويت';

  @override
  String get settingsRevealDeath => 'الدور يبان لما حد يموت';

  @override
  String get settingsNarratorOn => 'صوت الراوي';

  @override
  String get settingsNarratorOnHint => 'بيحكي الماتش بصوت عالي';

  @override
  String get settingsAccountLink => 'حسابك';

  @override
  String get howIdeaTitle => 'الفكرة';

  @override
  String get howIdeaBody =>
      'المافيا مستخبية وسطكم. كل واحد بياخد كارت سري، والمافيا عارفين بعض. المدينة لازم تلاقيهم قبل ما يخلصوا عليها.';

  @override
  String get howNightTitle => 'الليل';

  @override
  String get howNightBody =>
      'الكل يغمّض. المافيا تختار حد تقتله، والمحقق يسأل عن حد، والدكتور ينقذ حد.';

  @override
  String get howDayTitle => 'النهار';

  @override
  String get howDayBody =>
      'الكل يفتح ويعرف مين مات. اتكلموا، اسألوا، واشتغلوا على اللي بيتلخبط.';

  @override
  String get howVoteTitle => 'التصويت';

  @override
  String get howVoteBody =>
      'كل واحد يحط صوته على اللي شاكك فيه. اللي ياخد أكتر أصوات يطلع من اللعبة.';

  @override
  String get howWinTitle => 'مين يكسب';

  @override
  String get howWinBody =>
      'المدينة تكسب لو طلّعت المافيا كلها. المافيا تكسب لو بقوا قد المدينة.';

  @override
  String get howRolesTitle => 'الأدوار';

  @override
  String get howRolesHint => 'دوس على أي كارت تعرف بيعمل إيه.';

  @override
  String howPageOf(int n, int total) {
    return '$n من $total';
  }

  @override
  String get howVideo => 'اتفرج على فيديو دقيقة';

  @override
  String get howFaqTitle => 'عندك سؤال؟';

  @override
  String get howFaq1Q => 'ينفع نلعب من غير نت؟';

  @override
  String get howFaq1A => 'آه، «مع صحابك» شغالة على موبايل واحد من غير نت خالص.';

  @override
  String get howFaq2Q => 'محتاجين كام واحد؟';

  @override
  String get howFaq2A =>
      'من 5 لـ15 على موبايل واحد، ومن 5 لـ10 أونلاين. ولوحدك ضد الكمبيوتر.';

  @override
  String get howFaq3Q => 'الراوي بيعمل إيه؟';

  @override
  String get howFaq3A =>
      'بيحكي كل مرحلة بصوت عالي عشان محدش يمسك الموبايل ويقرا.';

  @override
  String get howRoleMafia => 'المافيا';

  @override
  String get howRoleMafiaDo => 'بيقتلوا واحد كل ليلة';

  @override
  String get howRoleDetective => 'المحقق';

  @override
  String get howRoleDetectiveDo => 'بيعرف حد مافيا ولا لأ';

  @override
  String get howRoleDoctor => 'الدكتور';

  @override
  String get howRoleDoctorDo => 'بينقذ واحد كل ليلة';

  @override
  String get howRoleCitizen => 'المواطن';

  @override
  String get howRoleCitizenDo => 'بيدوّر ويصوّت';

  @override
  String get howRoleElder => 'الكبير';

  @override
  String get howRoleElderDo => 'بالليل يكشف نفسه، وصوته بـ 3';

  @override
  String get howRoleSilencer => 'الساكت';

  @override
  String get howRoleSilencerDo => 'بيسكّت واحد في النهار';

  @override
  String get howRoleSniper => 'القناص';

  @override
  String get howRoleSniperDo => 'بيضرب مرة واحدة في الماتش';

  @override
  String get storeSearchHint => 'دوّر على حاجة';

  @override
  String get storeOwnedFilter => 'اللي عندي';

  @override
  String get storeNewReceipt => 'وصل جديد';

  @override
  String get storeDrawersLabel => 'الأدراج';

  @override
  String storeDrawersCount(int count) {
    return '$count أدراج';
  }

  @override
  String get storeDrawerNew => 'جديد';

  @override
  String get storeDrawerThings => 'حاجة';

  @override
  String storeDrawerOwned(int count) {
    return 'عندك $count';
  }

  @override
  String get storeCatTools => 'أدوات الماتش';

  @override
  String get storeCatToolsSub => 'أدوات وأدوار بتفرق جوه الماتش';

  @override
  String get storeCatNarrator => 'صوت الراوي';

  @override
  String get storeCatNarratorSub => 'مين بيحكي الليل والنهار';

  @override
  String get storeCatRooms => 'أجواء الأوضة';

  @override
  String get storeCatRoomsSub => 'خلفية وموسيقى وانتقالات للأوضة';

  @override
  String get storeCatLook => 'شكلك';

  @override
  String get storeCatLookSub => 'إطارات ولوحات أسماء';

  @override
  String get storeCatBundles => 'الباقات';

  @override
  String get storeCatBundlesSub => 'كذا حاجة مع بعض بسعر أحسن';

  @override
  String get storeKindTool => 'أداة';

  @override
  String get storeKindRole => 'دور';

  @override
  String get storeKindNarrator => 'صوت';

  @override
  String get storeKindRoom => 'أجواء';

  @override
  String get storeKindLook => 'شكل';

  @override
  String get storeKindBundle => 'باقة';

  @override
  String get storeOnce => 'مرة واحدة';

  @override
  String get storeSold => 'اتباع';

  @override
  String storeLeftAfter(int count) {
    return 'هيفضل معاك $count';
  }

  @override
  String get storeToolHint => 'بتستخدمها جوه الماتش الأونلاين من «أدواتك».';

  @override
  String get storeRoleHint => 'شغّله من «أدوار تانية» وانت بتجهّز الماتش.';

  @override
  String get storeNoMatches => 'مفيش حاجة بالاسم ده.';

  @override
  String get storeListen => 'اسمع';

  @override
  String get resultStampTown => 'القضية اتقفلت';

  @override
  String get resultStampMafia => 'محدش وقفهم';

  @override
  String resultWasRole(String role) {
    return 'كنت $role';
  }

  @override
  String get resultYouWon => 'كسبت';

  @override
  String get resultYouLost => 'خسرت';

  @override
  String get resultSurvived => 'فضلت للآخر';

  @override
  String get resultTable => 'كروت الترابيزة';

  @override
  String get resultDeadLegend => 'اتقتل أو اتطرد';

  @override
  String get resultCoins => 'الكوينز';

  @override
  String get resultJesterVotedOut => 'المهرج خرج بالتصويت، والمافيا كسبت';

  @override
  String get resultCoinBotWin => 'فزت على الكمبيوتر';

  @override
  String resultCasebook(String title) {
    return 'ملف القضايا: «$title»';
  }

  @override
  String get resultLineMafiaWin =>
      'المافيا مبتسمة في الضلمة. الليلة دي كانت ليهم.';

  @override
  String get resultLineMafiaLose => 'المافيا ساكتة. المرة الجاية الخطة تتغير.';

  @override
  String get resultLineDoctorWin => 'الدكتور بيقفل شنطته. المدينة لسه واقفة.';

  @override
  String get resultLineDoctorLose => 'الدكتور فاكر كل واحد ما قدرش يلحقه.';

  @override
  String get resultLineDetectiveWin => 'المحقق بيكتب آخر حقيقة على الهامش.';

  @override
  String get resultLineDetectiveLose => 'المحقق محتفظ بالملف. المرة الجاية.';

  @override
  String get resultLineCitizenWin =>
      'المواطن بيطفي النور ويرجع بيته. المدينة هادية.';

  @override
  String get resultLineCitizenLose =>
      'المواطن بيبص من الشباك. المدينة اتغيّرت.';

  @override
  String get matchFileTitle => 'ملف الماتش';

  @override
  String get matchFileShare => 'شارك الملف';

  @override
  String matchFileMvp(String name) {
    return 'أحسن لاعب: $name';
  }

  @override
  String get matchFileNights => 'ليلة بليلة';

  @override
  String matchFileKilled(String name) {
    return 'المافيا قتلت $name';
  }

  @override
  String matchFileSaved(String name) {
    return 'المافيا حاولت تقتل $name واتنقذ';
  }

  @override
  String get matchFileQuiet => 'الليلة عدّت من غير ضحية';

  @override
  String matchFileExpelled(String name, int votes) {
    return 'الترابيزة طردت $name بـ $votes أصوات';
  }

  @override
  String fileNumber(String n) {
    return 'ملف رقم $n';
  }

  @override
  String get fileTabCharacters => 'شخصياتي';

  @override
  String get fileTabTitles => 'ألقابي';

  @override
  String get fileTabHistory => 'السجل';

  @override
  String get fileStampSuspect => 'مشتبه فيه';

  @override
  String get fileClosed => 'اتقفلت';

  @override
  String get fileTapToClose => 'دوس تختم وتستلم';

  @override
  String fileMostPlayed(String role) {
    return 'أكتر دور: $role';
  }

  @override
  String get storiesArchiveTitle => 'أرشيف القضايا';

  @override
  String storiesCaseNo(int n) {
    return 'قضية $n';
  }

  @override
  String get storiesFilterAll => 'الكل';

  @override
  String get storiesStampOpen => 'لسه مفتوحة';

  @override
  String get storiesStampSolved => 'اتحلّت';

  @override
  String storiesStampSolvedScore(int score) {
    return 'اتحلّت · $score';
  }

  @override
  String get storiesNarratorTitle => 'اسمع القضية';

  @override
  String get storiesNarratorPlaying => 'الراوي بيحكيها';

  @override
  String get storiesNarratorIdle => 'دوس تشغيل وتسمعها بصوت الراوي';

  @override
  String get storiesMoves => 'تحرّكاتك';

  @override
  String storiesMovesOf(int left, int total) {
    return '$left من $total';
  }

  @override
  String get storiesFound => 'اللي لقيته';

  @override
  String get storiesFoundEmpty => 'لسه مفيش. اختار تحرّك من تحت.';

  @override
  String get storiesWhereTo => 'تتحرّك فين؟';

  @override
  String get storiesMoveUnit => 'تحرّك';

  @override
  String get storiesIKnowWho => 'أنا عرفت مين';

  @override
  String get storiesQWho => 'مين عملها؟';

  @override
  String get storiesQWhy => 'ليه؟';

  @override
  String get storiesQHow => 'إزاي؟';

  @override
  String get storiesCloseCase => 'اقفل القضية';

  @override
  String get storiesStampMissed => 'اتقفلت';

  @override
  String storiesStampScore(int score) {
    return '$score نقطة';
  }

  @override
  String storiesCastTitle(int n) {
    return 'القضية دي لـ $n لاعيبة، كل واحد هياخد شخصية';
  }

  @override
  String get storiesCastRole => 'هيلعب دور';

  @override
  String get storiesDealFiles => 'وزّع الشخصيات';

  @override
  String storiesDealLine(int i, int n) {
    return 'توزيع الملفات · $i من $n';
  }

  @override
  String get storiesThisFileFor => 'الملف ده لـ';

  @override
  String get storiesOthersLookAway => 'والباقي يبصّوا بعيد';

  @override
  String get storiesYourFile => 'ملفك السري';

  @override
  String get storiesYouAre => 'انت';

  @override
  String get storiesMustDo => 'اللي لازم تعمله';

  @override
  String get storiesMemorise => 'احفظها، الملف مش هيظهر تاني';

  @override
  String storiesHideIn(int n) {
    return 'تقدر تخبّيه بعد $n ثواني، لكل الناس';
  }

  @override
  String get storiesDiscussionLine => 'النقاش';

  @override
  String get storiesDiscussionHint => 'كل واحد يحكي هو كان فين';

  @override
  String get storiesHearAgain => 'اسمع القضية تاني';

  @override
  String get storiesNarratorTable => 'الراوي بيحكيها للكل';

  @override
  String get storiesCastOnTable => 'الشخصيات على الترابيزة';

  @override
  String get storiesSearchTogether => 'نفتّش مع بعض';

  @override
  String get storiesSearchLine => 'التفتيش';

  @override
  String get storiesTableMoves => 'تحرّكات الترابيزة';

  @override
  String storiesTurnOf(String name) {
    return 'الدور على $name تختار تتحرّك فين';
  }

  @override
  String storiesVoteLine(int i, int n) {
    return 'التصويت · $i من $n';
  }

  @override
  String get storiesSecretVotePass => 'التصويت السري: ادّي الموبايل لـ';

  @override
  String get storiesHoldConfirm => 'دوس مطوّل عشان تأكد';

  @override
  String get storiesVoteRecorded => 'اتسجّل';

  @override
  String get storiesWhatHappened => 'اللي حصل بجد';

  @override
  String get storiesNarratorActs => 'الراوي بيمثّلها';

  @override
  String get storiesWhoKnew => 'مين عرف؟';

  @override
  String get storiesKnew => 'عرف';

  @override
  String get storiesConfused => 'اتلخبط';

  @override
  String get storiesHidWell => 'خبّى نفسه صح';

  @override
  String get storiesGotCaught => 'اتكشف';

  @override
  String storiesKnewCount(int k, int n) {
    return '$k من $n عرفوا';
  }

  @override
  String storiesCulpritHid(String name, int k) {
    return 'اللي عملها: $name، وخبّى ده عن $k';
  }

  @override
  String get storiesAnotherCase => 'قضية تانية';

  @override
  String get storiesHome => 'الرئيسية';

  @override
  String get storiesNarratorStop => 'وقّف الراوي';

  @override
  String get storiesCoverAndPass2 => 'حفظتها، خبّي الملف';

  @override
  String get permissionsTitle => 'الأذونات والإعدادات';

  @override
  String get permissionsHint =>
      'ظبّطها على راحتك. تقدر تغيّرها بعدين من الإعدادات.';

  @override
  String get permissionMicrophone => 'الميكروفون';

  @override
  String get permissionMicrophoneHint => 'عشان تتكلم في الأوضة الأونلاين';

  @override
  String get permissionAllowed => 'مسموح';

  @override
  String get permissionAsk => 'اسمح';

  @override
  String get permissionNotificationsHint => 'عشان توصلك دعوات صحابك';

  @override
  String get permissionDeniedHint =>
      'لو السماح مرفوض نهائي، فعّله من إعدادات الجهاز.';

  @override
  String get permissionNotAllowed => 'مش مسموح';

  @override
  String get permissionRetry => 'جرّب تاني';

  @override
  String get sv2AboutLead =>
      'في كل قضية جريمة حصلت، واللي عملها واحد من الشخصيات.';

  @override
  String get sv2ModeSoloCount => '1';

  @override
  String get sv2ModeSoloTitle => 'لوحدك';

  @override
  String get sv2ModeSoloBody => 'انت المحقق. تقرا، وتفتّش، وتقول مين.';

  @override
  String get sv2ModeAllCount => '2–4';

  @override
  String get sv2ModeAllTitle => 'كلكم مشتبه فيهم';

  @override
  String get sv2ModeAllBody =>
      'كل واحد شخصية، وواحد منكم هو اللي عملها. محدش عارف، ولا حتى هو.';

  @override
  String get sv2ModeDetCount => '5–10';

  @override
  String get sv2ModeDetTitle => 'المحقق بينا';

  @override
  String get sv2ModeDetBody =>
      'واحد فيكم المحقق. القاتل عارف نفسه، والمحقق بيقرر في الآخر.';

  @override
  String get sv2AboutChanges => 'وكل مرة تلعبوا، القصة بتتغير: القاتل والأدلة.';

  @override
  String get sv2AboutGo => 'يلا نشوف القضايا';

  @override
  String get sv2HowToPlay => 'إزاي نلعب؟';

  @override
  String sv2Victim(String name, String tag) {
    return 'الضحية: $name، $tag';
  }

  @override
  String get sv2PlayerRange => 'من 1 لـ10 لاعيبة';

  @override
  String get sv2NarratorName => 'زياد بيحكي';

  @override
  String get sv2Characters => 'الشخصيات';

  @override
  String get sv2PlayFriends => 'العب مع صحابك';

  @override
  String get sv2PlaySolo => 'العب لوحدك';

  @override
  String get sv2NarrRestart => 'من الأول';

  @override
  String get sv2NarrBack => '5 ثواني لورا';

  @override
  String get sv2NarrForward => '5 ثواني لقدام';

  @override
  String get sv2NarrPlay => 'شغّل';

  @override
  String get sv2NarrPause => 'وقّف';

  @override
  String get sv2NarrAgain => 'اسمعها تاني';

  @override
  String get sv2NarrBackLabel => '5−';

  @override
  String get sv2NarrForwardLabel => '+5';

  @override
  String get sv2CountTitle => 'كام واحد هيلعب؟';

  @override
  String get sv2CountSolo => 'لوحدك: انت المحقق، وقدامك 4 مشتبه فيهم.';

  @override
  String sv2CountAll(int n) {
    return '$n لاعيبة · كلكم مشتبه فيهم';
  }

  @override
  String get sv2CountAllBody =>
      'كل واحد هياخد شخصية، وواحد منكم هو اللي عملها. محدش عارف مين.';

  @override
  String sv2CountDet(int n) {
    return '$n لاعيبة · المحقق بينا';
  }

  @override
  String sv2CountDetBody(int k) {
    return 'واحد فيكم هيبقى المحقق، و$k مشتبه فيهم، وواحد منهم القاتل.';
  }

  @override
  String get sv2NamesTitle => 'اكتبوا أساميكم';

  @override
  String get sv2YourName => 'اسمك';

  @override
  String sv2NameHint(int n) {
    return 'اللاعب $n';
  }

  @override
  String get sv2NamesEmpty => 'كل واحد يكتب اسمه';

  @override
  String get sv2NamesDuplicate => 'في اسمين زي بعض';

  @override
  String get sv2Continue => 'كمّل';

  @override
  String get sv2Next => 'اللي بعده';

  @override
  String get sv2GotIt => 'عرفنا';

  @override
  String get sv2LetsPlay => 'يلا';

  @override
  String get sv2HowDet1Title => 'واحد فيكم المحقق';

  @override
  String get sv2HowDet1Body =>
      'اللعبة هتختار واحد فيكم يبقى المحقق، والباقي شخصيات من القصة. واحد منهم هو اللي عملها.';

  @override
  String get sv2HowDet2Title => 'كارتك وسرّك';

  @override
  String get sv2HowDet2Body =>
      'الموبايل هيلف عليكم. كل واحد يقرا كارته بصوت عالي: هو مين وعمل إيه. بعدها يدوس مطوّل ويعرف هو بريء ولا لا.';

  @override
  String get sv2HowDet3Title => 'المحقق';

  @override
  String get sv2HowDet3Body =>
      'المحقق هو اللي ماسك الموبايل. بيحقق معاكم كلكم، ويمشّي الدور، ويفتّش الأماكن براحته.';

  @override
  String get sv2HowDet4Title => 'القرار';

  @override
  String get sv2HowDet4Body =>
      'اتكلموا براحتكم من غير وقت. كل واحد يدافع عن نفسه بالأدلة. وفي الآخر المحقق يختار مين اللي عملها. لو صح، الأبرياء يكسبوا. لو غلط، القاتل يكسب.';

  @override
  String get sv2HowAll1Title => 'كلكم مشتبه فيهم';

  @override
  String get sv2HowAll1Body =>
      'كل واحد هياخد شخصية من القصة. واحد منكم هو اللي عملها، ومحدش عارف مين، ولا حتى هو.';

  @override
  String get sv2HowAll2Title => 'اتعرّفوا';

  @override
  String get sv2HowAll2Body => 'كل واحد يقرا كارته بصوت عالي: هو مين وعمل إيه.';

  @override
  String get sv2HowAll3Title => 'فتّشوا';

  @override
  String get sv2HowAll3Body =>
      'عندكم 3 تفتيشات. اختاروا الأماكن مع بعض، واقروا اللي تلاقوه بصوت عالي.';

  @override
  String get sv2HowAll4Title => 'اتفقوا';

  @override
  String get sv2HowAll4Body =>
      'اتكلموا براحتكم، وفي الآخر اتفقوا على واحد. لو صح، كلكم كسبتوا.';

  @override
  String get sv2HowSolo1Title => 'انت المحقق';

  @override
  String get sv2HowSolo1Body =>
      'انت المحقق بتاع القصة. قدامك 4 مشتبه فيهم، وواحد منهم هو اللي عملها.';

  @override
  String get sv2HowSolo2Title => 'فتّش';

  @override
  String get sv2HowSolo2Body =>
      'اقرا كارت كل واحد، وبعدين اختار 3 أماكن تفتّشها.';

  @override
  String get sv2HowSolo3Title => 'قرارك';

  @override
  String get sv2HowSolo3Body => 'اختار مين اللي عملها، وليه، وإزاي.';

  @override
  String get sv2CastTitle => 'مين هيلعب مين';

  @override
  String get sv2Detective => 'المحقق';

  @override
  String get sv2CastDetNote =>
      'مين اللي عملها مش بيظهر هنا. كل واحد هيعرف لوحده.';

  @override
  String get sv2CastAllNote =>
      'واحد منكم هو اللي عملها. محدش عارف مين، ولا حتى هو.';

  @override
  String get sv2CastDetGo => 'يلا نلف بالموبايل';

  @override
  String get sv2CastAllGo => 'يلا نتعرّف';

  @override
  String sv2PassCount(int i, int n) {
    return '$i من $n';
  }

  @override
  String get sv2PassTo => 'الموبايل مع';

  @override
  String get sv2LookAway => 'الباقي يبصّوا بعيد لحد ما يخلص';

  @override
  String sv2IAm(String name) {
    return 'أنا $name، افتح';
  }

  @override
  String get sv2ReadAloudM => 'اقراه بصوت عالي';

  @override
  String get sv2ReadAloudF => 'اقريه بصوت عالي';

  @override
  String get sv2GoalLabel => 'الهدف';

  @override
  String get sv2HoldSecretM => 'دوس مطوّل وشوف سرّك';

  @override
  String get sv2HoldSecretF => 'دوسي مطوّل وشوفي سرّك';

  @override
  String get sv2HoldWhenM => 'لما تخلص قراية';

  @override
  String get sv2HoldWhenF => 'لما تخلصي قراية';

  @override
  String get sv2InnocentM => 'انت بريء';

  @override
  String get sv2InnocentF => 'انتِ بريئة';

  @override
  String get sv2InnocentSubM => 'ساعد المحقق يوصل للي عملها';

  @override
  String get sv2InnocentSubF => 'ساعدي المحقق يوصل للي عملها';

  @override
  String get sv2KillerM => 'انت القاتل';

  @override
  String get sv2KillerF => 'انتِ القاتلة';

  @override
  String get sv2KillerSubM => 'مسموح لك تلف وتدور';

  @override
  String get sv2KillerSubF => 'مسموح لك تلفّي وتدوري';

  @override
  String sv2PartnerIsM(String name) {
    return 'شريكك: $name';
  }

  @override
  String sv2PartnerIsF(String name) {
    return 'شريكتك: $name';
  }

  @override
  String get sv2PartnerM => 'انت الشريك';

  @override
  String get sv2PartnerF => 'انتِ الشريكة';

  @override
  String sv2KillerIsM(String name) {
    return 'القاتل: $name';
  }

  @override
  String sv2KillerIsF(String name) {
    return 'القاتلة: $name';
  }

  @override
  String get sv2SecretDetective => 'انت المحقق';

  @override
  String get sv2SecretDetectiveSub => 'مفيش سر عندك';

  @override
  String get sv2HidePass => 'خبّي وعدّي الموبايل';

  @override
  String get sv2HideToDetective => 'خبّي وادّي الموبايل للمحقق';

  @override
  String sv2IntroCount(int i, int n) {
    return 'اتعرّفوا · $i من $n';
  }

  @override
  String sv2IntroReader(String name) {
    return '$name بيقرا';
  }

  @override
  String get sv2ToTable => 'يلا على الترابيزة';

  @override
  String sv2DeskDetective(String name) {
    return 'مكتب المحقق · $name';
  }

  @override
  String get sv2DeskTable => 'الترابيزة';

  @override
  String sv2DeskSolo(String name) {
    return 'انت $name';
  }

  @override
  String get sv2Replay => 'اسمع البداية تاني';

  @override
  String get sv2ReadToAll => 'اقرا للكل';

  @override
  String get sv2ReadTogether => 'اقروا مع بعض';

  @override
  String get sv2WhatYouKnow => 'اللي انت عارفه';

  @override
  String get sv2TapToRead => 'دوس على أي حد تقرا كارته';

  @override
  String sv2SearchesLeft(int left, int total) {
    return 'التفتيش · فاضل $left من $total';
  }

  @override
  String get sv2Search => 'فتّش';

  @override
  String get sv2Searched => 'اتفتّش';

  @override
  String get sv2Decide => 'قراري';

  @override
  String get sv2Agree => 'اتفقنا على واحد';

  @override
  String get sv2BonusSearch => 'تفتيش زيادة (اتفرج على إعلان)';

  @override
  String get sv2FoundTitle => 'اقرا اللي لقيته بصوت عالي';

  @override
  String get sv2Back => 'رجوع';

  @override
  String get sv2DecisionDetective => 'قرار المحقق';

  @override
  String get sv2DecisionTable => 'قرارنا';

  @override
  String get sv2DecisionSolo => 'قرارك';

  @override
  String get sv2DecisionFree =>
      'مين اللي عملها؟ اختار براحتك، ومش لازم تقول ليه.';

  @override
  String get sv2Who => 'مين اللي عملها؟';

  @override
  String get sv2Why => 'ليه؟';

  @override
  String get sv2How => 'إزاي؟';

  @override
  String sv2Confirm(String name) {
    return 'ثبّت القرار: $name';
  }

  @override
  String get sv2PickSomeone => 'اختار حد';

  @override
  String sv2RevealWho(String name) {
    return 'اللي عملها: $name';
  }

  @override
  String sv2RevealPlayedBy(String player) {
    return '$player كان بيلعب الشخصية دي';
  }

  @override
  String sv2RevealWith(String name) {
    return 'ومعاه: $name';
  }

  @override
  String get sv2SeeResult => 'شوف النتيجة';

  @override
  String get sv2DetectiveWon => 'المحقق كسب';

  @override
  String get sv2KillerEscaped => 'القاتل هرب';

  @override
  String get sv2TableWon => 'عرفتوها!';

  @override
  String get sv2TableLost => 'فاتتكم';

  @override
  String get sv2SoloWon => 'حليتها';

  @override
  String get sv2SoloLost => 'المرة دي لأ';

  @override
  String get sv2SoloClose => 'قرّبت';

  @override
  String get sv2Dealing => 'بنجهّز القعدة…';

  @override
  String get sv2HubTitle => 'القضايا';

  @override
  String get sv2HubOpen => 'لسه ما اتحلّتش';

  @override
  String get sv2HubPlayersAll => 'من 1 لـ10';

  @override
  String sv2HubPlayersFrom(String n) {
    return 'لوحدك، أو من $n لـ10';
  }

  @override
  String get sv2LengthQ1 => 'ربع ساعة تقريبًا';

  @override
  String get sv2LengthQ2 => 'نص ساعة تقريبًا';

  @override
  String get sv2LengthQ3 => 'ساعة إلا ربع تقريبًا';

  @override
  String get sv2LengthQ4 => 'ساعة تقريبًا';

  @override
  String get sv2LengthQ5 => 'ساعة وربع تقريبًا';

  @override
  String get sv2LengthQ6 => 'ساعة ونص تقريبًا';

  @override
  String sv2PickRight(String name) {
    return 'الاختيار كان $name، وكان صح.';
  }

  @override
  String sv2PickWrong(String name, String culprit) {
    return 'الاختيار كان $name، بس اللي عملها كان $culprit.';
  }

  @override
  String sv2ResultMotive(String label) {
    return 'ليه: $label';
  }

  @override
  String sv2ResultMethod(String label) {
    return 'إزاي: $label';
  }

  @override
  String get sv2RoleDetective => 'المحقق';

  @override
  String get sv2RoleKillerM => 'القاتل';

  @override
  String get sv2RoleKillerF => 'القاتلة';

  @override
  String get sv2RolePartnerM => 'الشريك';

  @override
  String get sv2RolePartnerF => 'الشريكة';

  @override
  String get sv2RoleInnocentM => 'بريء';

  @override
  String get sv2RoleInnocentF => 'بريئة';

  @override
  String get sv2RoleCulpritM => 'هو اللي عملها';

  @override
  String get sv2RoleCulpritF => 'هي اللي عملتها';

  @override
  String get sv2PlayAgain => 'العب تاني، والقصة هتتغير';

  @override
  String get sv2OtherCase => 'قضية تانية';

  @override
  String get sv2ExitTitle => 'تسيب القضية؟';

  @override
  String get sv2ExitBody => 'القعدة دي هتضيع.';

  @override
  String get sv2ExitYes => 'أسيبها';

  @override
  String get sv2ExitNo => 'خليني';

  @override
  String get silencedCannotVoteFemale =>
      'إنتي متسكّتة النهارده — مينفعش تصوّتي';

  @override
  String confrontationC1Female(String x, String y) {
    return 'قلتي إنك شاكّة في $x، وصوّتي لـ$y';
  }

  @override
  String get confrontationC4Female => 'محدش شك فيكي لحد دلوقتي';

  @override
  String confrontationC5Female(String x, int count) {
    return 'إنتي و$x صوّتوا نفس التصويت $count مرات';
  }

  @override
  String get confrontationC6Female => 'إنتي أقل واحدة اتكلمت في الماتش. ردّك؟';

  @override
  String get confrontationC7Female => 'آخر واحد مات كان شاكك فيكي. ردّك؟';

  @override
  String confrontationC8Female(String x) {
    return 'بتهمسي لـ$x كل يوم ليه؟';
  }

  @override
  String get pushEnableFailed => 'مقدرناش نشغّل الإشعارات على الجهاز ده';

  @override
  String get friendRemove => 'شيل من أصحابك';

  @override
  String friendRemoveConfirm(String name) {
    return 'تشيل $name من أصحابك؟';
  }

  @override
  String get friendRemoveYes => 'شيل';

  @override
  String get inAppBrowserTitle => 'افتح اللعبة في المتصفح';

  @override
  String get inAppBrowserBody =>
      'جوجل مش بيسمح بالدخول من جوه التطبيق ده. افتح اللينك في كروم أو سفاري وكمّل من هناك، أو ادخل بالإيميل من هنا.';

  @override
  String get inAppBrowserChrome => 'افتح في كروم';

  @override
  String get inAppBrowserCopy => 'انسخ اللينك';

  @override
  String get inAppBrowserCopied => 'اتنسخ اللينك';

  @override
  String get playRibbonText => 'العبها من التطبيق، أسرع وفيها إشعارات';

  @override
  String get playRibbonOpen => 'جوجل بلاي';

  @override
  String get playRibbonClose => 'اقفل';

  @override
  String get addToHomeTitle => 'خلّي اللعبة على شاشتك';

  @override
  String get addToHomeBody =>
      'تفتح زي التطبيق، من غير شريط المتصفح، ومن غير ما تدوّر على اللينك.';

  @override
  String get addToHomeStep1 => 'دوس على زرار المشاركة تحت';

  @override
  String get addToHomeStep2 => 'اختار «إضافة إلى الشاشة الرئيسية»';

  @override
  String get addToHomeStep3 => 'افتحها من أيقونة سيد المافيا';

  @override
  String get addToHomeDone => 'تمام';

  @override
  String get keyFloor => 'اطلب الكلمة';

  @override
  String get keyConfirm => 'أكّد';

  @override
  String get keyMic => 'المايك';

  @override
  String get keyClose => 'اقفل';

  @override
  String get keyChoose => 'اختار';

  @override
  String get keyBack => 'ارجع';

  @override
  String get beforeStartTitle => 'قبل ما تبدأوا';

  @override
  String get beforeStartLine1 =>
      'كل واحد يمسك على اسمه ويشوف دوره لوحده، والكارت بيتقفل لوحده، وبعدها يدّي الموبايل للي بعده.';

  @override
  String get beforeStartLine2 =>
      'بالليل الموبايل بيلفّ على كل اللي لسه في اللعب، حتى اللي ملوش دور، عشان محدش يعرف مين عمل إيه.';

  @override
  String get beforeStartLine3 =>
      'المواطن بيختار حد شاكك فيه. اختياره مبيقتلش ومبيحميش، بس لو مات الليلة دي ممكن الصبح يتقال كان شاكك في مين.';

  @override
  String get beforeStartLine4 => 'الصبح بتتكلموا، وبعدين تصوّتوا تطلّعوا حد.';

  @override
  String get beforeStartLine5 => 'اللي يخرج من اللعب مبيصوّتش.';

  @override
  String get beforeStartGo => 'يلا نبدأ';

  @override
  String get modeStoriesSoonName => 'القصص';

  @override
  String get modeStoriesSoon => 'قريبا';

  @override
  String get reactionSlowDown => 'بالراحة، واحدة واحدة';

  @override
  String get profileEditHint => 'غيّر الاسم أو الشخصية';

  @override
  String profileEditHintTitled(String title) {
    return '$title · غيّر الاسم أو الشخصية';
  }

  @override
  String get profileStatHere => 'ماتش هنا';

  @override
  String get profileStatOnlineMatches => 'ماتش أونلاين';

  @override
  String profileVoteAccuracy(int percent) {
    return 'دقة تصويتك: $percent٪';
  }

  @override
  String profileVoteAccuracyDetail(int onMafia, int votes) {
    return '$onMafia من $votes صوت إديتهم وإنت من البلد وقعوا على مافيا';
  }

  @override
  String get profileStatCoins => 'عملة';

  @override
  String profileLevel(int level) {
    return 'المستوى $level';
  }

  @override
  String profileLevelXp(int xp, int next) {
    return '$xp من $next خبرة';
  }

  @override
  String profileRecordOnline(int won, int played) {
    return 'أونلاين: كسبت $won من $played';
  }

  @override
  String profileRecordWins(int won, int played) {
    return '$won من $played';
  }

  @override
  String get profileRecordTown => 'مع المواطنين';

  @override
  String get profileRecordMafia => 'مع المافيا';

  @override
  String profileRecordFavourite(String role) {
    return 'أكتر دور لعبته: $role';
  }

  @override
  String get profileRecordRecent => 'آخر النتايج';

  @override
  String get profileRecordWon => 'كسبت';

  @override
  String get profileRecordLost => 'خسرت';

  @override
  String profileFriendsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صاحب',
      few: '$count أصحاب',
      two: 'صاحبين',
      one: 'صاحب واحد',
      zero: 'لسه مفيش',
    );
    return '$_temp0';
  }

  @override
  String get profileLastMatchToday => 'آخر ماتش النهاردة';

  @override
  String get profileLastMatchYesterday => 'آخر ماتش امبارح';

  @override
  String profileLastMatchDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'آخر ماتش من $count يوم',
      few: 'آخر ماتش من $count أيام',
      two: 'آخر ماتش من يومين',
    );
    return '$_temp0';
  }

  @override
  String get profileNoMatches => 'لسه مفيش ماتشات';

  @override
  String get profileAccountGoogle => 'متسجّل بجوجل';

  @override
  String get profileAccountEmail => 'متسجّل بالإيميل';

  @override
  String get friendsSheetTitle => 'الأصحاب';

  @override
  String get friendsSearchHint => 'دوّر على أي لاعب بالاسم أو اليوزرنيم';

  @override
  String friendsRequestsCount(int count) {
    return 'طلبات صداقة ($count)';
  }

  @override
  String friendsYoursCount(int count) {
    return 'أصحابك ($count)';
  }

  @override
  String get friendsEmpty => 'لسه مفيش أصحاب';

  @override
  String get titlesEmpty => 'لسه معندكش ألقاب';

  @override
  String get accountGuestIntro =>
      'إنت بتلعب كضيف. لو سجّلت، حاجتك وعملاتك هتفضل معاك على أي موبايل.';

  @override
  String get accountContinueGoogle => 'كمّل بجوجل';

  @override
  String get accountWithEmail => 'بالإيميل';

  @override
  String get accountNotNow => 'مش دلوقتي';

  @override
  String get nightLineMafia =>
      'اختار لاعب تقتله. لو اختلفتوا، الأكتر أصوات يموت.';

  @override
  String get nightLineSilencer =>
      'اختار لاعب واحد تسكته لبكرة. ومش هيقدر يصوّت بكرة.';

  @override
  String get nightLineDoctor =>
      'اختار لاعب تحميه. مينفعش نفس الشخص ليلتين ورا بعض.';

  @override
  String get nightLineDetective =>
      'اختار لاعب واحد تكشفه الليلة. وهتشوف نتيجة الكشف.';

  @override
  String get nightLineElder =>
      'اختار لاعب واحد تشك فيه، أو سيب الليلة بدون اختيار.';

  @override
  String get nightLineSniper =>
      'معاك طلقة واحدة. لو اخترت حد الليلة، هتطلع الطلقة.';

  @override
  String get nightLineSniperSpent =>
      'الطلقة خلصت. اللي هتختاره الليلة مجرد شك، مش طلقة.';

  @override
  String get nightLineCitizen =>
      'مفيش اختيار عندك الليلة. استنى لحد ما النهار يطلع.';

  @override
  String voteFor(String name) {
    return 'صوّت على $name';
  }

  @override
  String get revoteBanner => 'إعادة تصويت بين المتعادلين';

  @override
  String revoteSlot(String names) {
    return 'تقدر تختار $names بس. لو اتعادلوا تاني محدش هيخرج.';
  }

  @override
  String get revoteNamesJoiner => ' أو ';

  @override
  String lobbyRoomHeader(String code) {
    return 'الأوضة $code';
  }

  @override
  String get lobbyMoreMenu => 'المزيد';

  @override
  String lobbyWaitingForPlayers(int min) {
    return 'مستنيين لاعبين كمان. لازم $min على الأقل.';
  }

  @override
  String get rolesRuleOne => 'واحد بس';

  @override
  String rolesRuleFrom(int count) {
    return 'من $count';
  }

  @override
  String get rolesRuleRest => 'الباقي';

  @override
  String get rolesOwnedSeal => 'بتاعك';

  @override
  String rolesTownCount(int count) {
    return 'المدينة $count';
  }

  @override
  String rolesMafiaCount(int count) {
    return 'المافيا $count';
  }

  @override
  String get roleTeamTown => 'مع المدينة';

  @override
  String get roleTeamMafia => 'مع المافيا';

  @override
  String get rolesSheetMinPlayers => 'لاعيبة على الأقل';

  @override
  String get rolesSheetMax => 'أقصى عدد';

  @override
  String get rolesSheetNow => 'في الماتش ده';

  @override
  String get rolesSheetAdd => 'دخّله الماتش';

  @override
  String get rolesSheetRemove => 'مش الماتش ده';

  @override
  String get rolesSheetMore => 'زوّد واحد';

  @override
  String get rolesSheetLess => 'قلّل واحد';

  @override
  String rolesOpenCard(String name) {
    return 'افتح كارت $name';
  }

  @override
  String get lobbyDeckTitle => 'الكروت اللي هتتوزع';

  @override
  String get lobbyDeckEdit => 'عدّل';

  @override
  String get lobbyDeckDone => 'تمام';

  @override
  String get lobbyDeckFollows => 'لو حد دخل أو خرج، المواطنين بيتظبطوا لوحدهم.';

  @override
  String get lobbyDeckReset => 'توزيعك مبقاش ينفع للعدد ده، فرجعنا للمقترح.';

  @override
  String get vaultMineTitle => 'خزنتي';

  @override
  String get vaultMineSub => 'كل اللي عندك، وكل واحدة بتشتغل فين';

  @override
  String get vaultAllOpen => 'كله مفتوح';

  @override
  String get vaultRolesTitle => 'الأدوار بتاعتي';

  @override
  String get vaultRolesWhere =>
      'بتدخل الماتش من توزيع الأدوار، في القعدة وفي الأونلاين. الكروت بتتوزع عشوائي زي أي دور.';

  @override
  String get vaultNarratorTitle => 'الراوي';

  @override
  String vaultNarratorNow(Object name) {
    return 'بيحكي دلوقتي: $name';
  }

  @override
  String get vaultNarratorWhereLocal => 'بيحكي في القعدة على موبايلك';

  @override
  String get vaultNarratorWhereRoom => 'وبيحكي لكل اللي في أوضتك الأونلاين';

  @override
  String get vaultNarratorPick => 'خليه هو اللي يحكي';

  @override
  String get vaultNarratorIsNow => 'ده اللي بيحكي دلوقتي';

  @override
  String get vaultListenNight => 'جملة الليل';

  @override
  String get vaultRoomTitle => 'أجواء الأوضة';

  @override
  String get vaultRoomPick => 'لبّس أوضتي بيها';

  @override
  String get vaultRoomIsNow => 'أوضتك لابساها دلوقتي';

  @override
  String get vaultRoomWhere =>
      'بتظهر لكل اللي في أوضتك، في القعدة وفي الأونلاين، وعمرها ما بتظهر بالليل.';

  @override
  String get vaultLookTitle => 'شكلي';

  @override
  String get vaultLookSeen => 'كده الناس شايفاك';

  @override
  String get vaultLookFrame => 'الإطار';

  @override
  String get vaultLookPlate => 'لافتة الاسم';

  @override
  String get vaultLookNone => 'من غير';

  @override
  String get vaultLookWhere =>
      'بيظهر في الترابيزة والبروفايل والأصحاب والنتيجة.';

  @override
  String get vaultToolsTitle => 'شنطة الأدوات';

  @override
  String vaultToolsCount(int count) {
    return '$count أداة';
  }

  @override
  String get vaultToolsUnlimited => 'من غير عدد';

  @override
  String get vaultToolsWhere =>
      'بتستخدمها جوه الماتش الأونلاين، كل أداة في وقتها.';

  @override
  String vaultToolLeft(int count) {
    return 'فاضل $count';
  }

  @override
  String get vaultToolPhaseDiscuss => 'في الكلام';

  @override
  String get vaultToolPhaseVote => 'في التصويت';

  @override
  String get vaultToolPhaseNight => 'بالليل';

  @override
  String get vaultToolPhaseDead => 'بعد ما تخرج';

  @override
  String get vaultNothingHere => 'لسه معندكش حاجة هنا. هتلاقيها في المتجر.';

  @override
  String vaultRolesActive(int count, int total) {
    return '$count من $total عندك';
  }

  @override
  String get entranceTonight => 'الليلة دي في';

  @override
  String get entranceNarratedBy => 'بيحكيها';

  @override
  String get entranceTapToGo => 'دوس عشان تكمّل';

  @override
  String get toolBagNow => 'تنفع دلوقتي';

  @override
  String get toolBagLater => 'بتتفتح بعدين';

  @override
  String get toolBagNothingNow =>
      'مفيش أداة تنفع في اللحظة دي. بص تحت على اللي بيتفتح بعدين.';

  @override
  String get adminReviewTitle => 'مراجعة المالك';

  @override
  String get adminReviewOverview => 'نظرة عامة';

  @override
  String get adminReviewPlayers => 'اللاعبين';

  @override
  String get adminReviewRooms => 'الأوض';

  @override
  String get adminReviewStore => 'المتجر';

  @override
  String get adminReviewConfig => 'الإعدادات';

  @override
  String get adminReviewPush => 'الإشعارات';

  @override
  String get adminReviewTesters => 'المجربين';

  @override
  String get adminReviewUsage => 'الاستخدام';

  @override
  String get adminUsageNewAccounts => 'حسابات جديدة';

  @override
  String get adminUsageOnlinePlayers => 'لعّيبة أونلاين';

  @override
  String get adminUsageOnlineMatches => 'ماتشات أونلاين';

  @override
  String adminUsageAds(int paid, int asked) {
    return 'إعلانات المكافأة: $paid اتصرفت من $asked';
  }

  @override
  String get adminUsageEvents => 'من الأجهزة';

  @override
  String get adminReviewSearch => 'دوّر باسم اللاعب';

  @override
  String get adminReviewEmpty => 'مفيش حاجة للعرض';

  @override
  String get adminReviewError => 'معرفناش نحمّل البيانات';

  @override
  String get adminReviewRetry => 'جرّب تاني';

  @override
  String get adminReviewAllAccess => 'دخول كامل';

  @override
  String get adminReviewGrants => 'الدخول الكامل';

  @override
  String get adminReviewAccountsTotal => 'كل الحسابات';

  @override
  String get adminReviewAccountsNew7d => 'حسابات جديدة خلال 7 أيام';

  @override
  String get adminReviewSignedIn7d => 'دخلوا خلال 7 أيام';

  @override
  String get adminReviewRoomsOpen => 'أوض مفتوحة';

  @override
  String get adminReviewMatches7d => 'مباريات خلال 7 أيام';

  @override
  String get adminReviewMatchesEver => 'كل المباريات';

  @override
  String get adminReviewPushTokens => 'أجهزة الإشعارات';

  @override
  String get adminReviewSafetyOpen => 'بلاغات مفتوحة';

  @override
  String get adminReviewPendingItems => 'طلبات مستنية';

  @override
  String get adminReviewCreated => 'اتعمل';

  @override
  String get adminReviewLastSignIn => 'آخر دخول';

  @override
  String get adminReviewLevel => 'المستوى';

  @override
  String get adminReviewStatus => 'الحالة';

  @override
  String get adminReviewPhase => 'المرحلة';

  @override
  String get adminReviewPlayerCount => 'اللاعبين';

  @override
  String get adminReviewHost => 'المضيف';

  @override
  String get adminReviewKind => 'النوع';

  @override
  String get adminReviewPrice => 'عملات';

  @override
  String get adminReviewActive => 'نشط';

  @override
  String get adminReviewOwners => 'المالكين';

  @override
  String get adminReviewSince => 'من';

  @override
  String get adminReviewCount => 'العدد';

  @override
  String get adminReviewAppConfig => 'إعدادات التطبيق';

  @override
  String get adminReviewEconomyConfig => 'إعدادات الاقتصاد';

  @override
  String get adminReviewYes => 'أيوه';

  @override
  String get adminReviewNo => 'لأ';

  @override
  String confrontationC12(String x, String xg) {
    String _temp0 = intl.Intl.selectLogic(xg, {
      'female': 'طلعت مش مافيا',
      'other': 'طلع مش مافيا',
    });
    return 'اتهمت $x في أول يوم، و$_temp0. لسه شايف نفس اللي شايفه؟';
  }

  @override
  String confrontationC12Female(String x, String xg) {
    String _temp0 = intl.Intl.selectLogic(xg, {
      'female': 'طلعت مش مافيا',
      'other': 'طلع مش مافيا',
    });
    return 'اتهمتي $x في أول يوم، و$_temp0. لسه شايفة نفس اللي شايفاه؟';
  }

  @override
  String confrontationC13(String x, String xg) {
    String _temp0 = intl.Intl.selectLogic(xg, {
      'female': 'اتقتلت',
      'other': 'اتقتل',
    });
    return 'همست لـ$x امبارح، و$_temp0 بالليل. قلت إيه في الهمسة؟';
  }

  @override
  String confrontationC13Female(String x, String xg) {
    String _temp0 = intl.Intl.selectLogic(xg, {
      'female': 'اتقتلت',
      'other': 'اتقتل',
    });
    return 'همستي لـ$x امبارح، و$_temp0 بالليل. قلتي إيه في الهمسة؟';
  }

  @override
  String confrontationC14(String x, String xg) {
    String _temp0 = intl.Intl.selectLogic(xg, {
      'female': 'طلعت مافيا',
      'other': 'طلع مافيا',
    });
    return 'كنت بتهمس لـ$x، و$_temp0. إيه اللي بينكم؟';
  }

  @override
  String confrontationC14Female(String x, String xg) {
    String _temp0 = intl.Intl.selectLogic(xg, {
      'female': 'طلعت مافيا',
      'other': 'طلع مافيا',
    });
    return 'كنتي بتهمسي لـ$x، و$_temp0. إيه اللي بينكم؟';
  }

  @override
  String get bugReportTitle => 'بلّغ عن مشكلة';

  @override
  String get bugReportIntro => 'اكتب اللي حصل بكلامك. هنرد عليك على الإيميل.';

  @override
  String get bugReportDescription => 'حصل إيه؟';

  @override
  String get bugReportEmail => 'إيميلك';

  @override
  String get bugReportMode => 'بتلعب إزاي؟';

  @override
  String get bugReportModeTable => 'قعدة';

  @override
  String get bugReportModeOnline => 'أونلاين';

  @override
  String get bugReportPhase => 'كنت فين؟';

  @override
  String get bugReportPhaseSetup => 'قبل الماتش';

  @override
  String get bugReportPhaseNight => 'الليل';

  @override
  String get bugReportPhaseDay => 'النهار والنقاش';

  @override
  String get bugReportPhaseVote => 'التصويت';

  @override
  String get bugReportPhaseEnd => 'نهاية الماتش';

  @override
  String get bugReportPhaseStore => 'المتجر';

  @override
  String get bugReportPhaseSettings => 'الإعدادات';

  @override
  String get bugReportRoomCode => 'كود الأوضة (لو فاكره)';

  @override
  String get bugReportTooShort =>
      'اكتب المشكلة بتفاصيل أكتر (10 حروف على الأقل).';

  @override
  String get bugReportTooLong => 'اكتب المشكلة في 1500 حرف أو أقل.';

  @override
  String get bugReportInvalidEmail => 'الإيميل مش مكتوب صح.';

  @override
  String get bugReportRetry => 'البلاغ ماتبعتش. اتأكد من الاتصال وجرّب تاني.';

  @override
  String get bugReportSend => 'ابعت البلاغ';

  @override
  String get bugReportSending => 'بيتبعت…';

  @override
  String get bugReportThanks => 'شكرًا إنك بلّغت. هيوصلك رد على الإيميل.';

  @override
  String get bugReportNumber => 'رقم البلاغ';

  @override
  String get feedbackTitle => 'اقترح تحسين';

  @override
  String get feedbackSubtitle => 'رأيك بيوصل لصاحب اللعبة على طول';

  @override
  String get feedbackStep1 => 'اختار نوع الاقتراح من الصور.';

  @override
  String get feedbackStep2 => 'اكتب اللي عايزه يتغيّر أو يتضاف، بكلامك.';

  @override
  String get feedbackStep3 => 'اضغط ابعت. صاحب اللعبة بيقرا كل اقتراح بنفسه.';

  @override
  String get feedbackRoles => 'الأدوار';

  @override
  String get feedbackOnline => 'الأونلاين';

  @override
  String get feedbackStore => 'المتجر';

  @override
  String get feedbackLook => 'الشكل';

  @override
  String get feedbackIdea => 'فكرة جديدة';

  @override
  String get feedbackProblem => 'مشكلة';

  @override
  String get feedbackHint => 'اكتب اقتراحك هنا';

  @override
  String get feedbackSend => 'ابعت';

  @override
  String get feedbackSentTitle => 'اقتراحك وصل';

  @override
  String get feedbackSentLine => 'صاحب اللعبة بيقرا كل اقتراح بنفسه.';

  @override
  String get feedbackDone => 'تمام';

  @override
  String get feedbackRateLimited => 'ابعت اقتراح تاني بعد شوية.';

  @override
  String get feedbackError => 'ماوصلش. جرّب تاني.';

  @override
  String get feedbackAdminTitle => 'الاقتراحات';

  @override
  String get feedbackFilterAll => 'الكل';

  @override
  String get feedbackFilterNew => 'جديد';

  @override
  String get feedbackFilterRead => 'اتقرا';

  @override
  String get feedbackFilterPlanned => 'هيتعمل';

  @override
  String get feedbackBuild => 'نسخة';

  @override
  String get accountMemoryBefore => 'دخلت قبل كده بـ';

  @override
  String get accountMemoryRemove => 'شيله من هنا';

  @override
  String get accountMemoryGoogleFailed => 'ماقدرناش ندخلك بجوجل. جرّب تاني.';

  @override
  String get suspectAction => 'أنا شاكك فيه';

  @override
  String get suspectClear => 'مش شاكك فيه تاني';

  @override
  String suspectCount(int count) {
    return '$count شاكّين فيه';
  }

  @override
  String suspectCountShort(int count) {
    return '$count';
  }

  @override
  String get suspectFailed => 'شكّك ماوصلش. جرّب تاني.';

  @override
  String rolesWaitSeats(int count) {
    return 'هيدخل لما تبقوا $count';
  }

  @override
  String roomRoleNeedsBiggerRoom(int count) {
    return 'الدور ده محتاج $count لاعبين، كبّر عدد الأوضة عشان يدخل الماتش.';
  }

  @override
  String get roomSilencerHint =>
      'واحد من المافيا بيسكّت بدل ما يقتل. لو التوزيع فيه مافيا واحد، بنزوّد التاني لوحده.';

  @override
  String get roomLookSection => 'شكل القعدة';

  @override
  String get roomLookMore => 'هات من المتجر';

  @override
  String get lobbyMyLook => 'شكلي وأدواتي';

  @override
  String lobbyLookItem(String label, String value) {
    return '$label: $value';
  }

  @override
  String get roomRolesBasic => 'الأساسية بس';

  @override
  String get roomVoiceOn => 'شغال';

  @override
  String get roomVoiceOff => 'مقفول';

  @override
  String roomInfoOn(int count) {
    return '$count من 4 شغالين';
  }

  @override
  String roomPlaySummary(int seconds, int minutes, String mode) {
    return 'كلام $seconds ثانية · نقاش $minutes دقايق · $mode';
  }

  @override
  String get onlineRoomClosedByHost => 'الهوست قفل الأوضة.';

  @override
  String get firstRunAccountTitle => 'ادخل بحسابك عشان اسمك وفلوسك يفضلوا معاك';

  @override
  String get firstRunAccountNote =>
      'لو عندك حساب قبل كده، هتدخل باسمك القديم على طول، من غير ما نسألك تاني.';

  @override
  String get firstRunGuestPlain => 'العب كضيف من غير حساب';

  @override
  String firstRunWelcomeBack(String name) {
    return 'أهلًا تاني يا $name';
  }

  @override
  String get firstRunWelcomeBackHint =>
      'لقينا حسابك. اسمك وفلوسك ومستواك هنا زي ما سبتهم.';

  @override
  String get firstRunLetsPlay => 'يلا نلعب';

  @override
  String get firstRunSameName =>
      'نفس الاسم في الموبايل والموقع. مش هنسألك عن اسمك تاني.';

  @override
  String get firstRunNameVisible => 'الاسم اللي الناس هتشوفه';

  @override
  String get firstRunNameLater => 'تقدر تغيّره بعدين من البروفايل.';

  @override
  String get firstRunHandleLabel => 'اليوزر نيم بتاعك';

  @override
  String get firstRunHandleHint =>
      'اليوزر نيم ثابت ومحدش غيرك ياخده. صحابك بيدوّروا عليك بيه في أي مكان.';

  @override
  String get firstRunHandleTaken => 'اليوزر نيم ده مأخود، جرّب غيره.';

  @override
  String get firstRunHandleInvalid =>
      'من 3 لـ 20 حرف أو رقم أو _ من غير مسافات.';

  @override
  String get micOpenSettings => 'افتح الإعدادات';

  @override
  String get micOffTitle => 'المايك مقفول — محدش هيسمعك';

  @override
  String get micOffBody =>
      'اللعبة كلها كلام. افتح المايك عشان تقدر تدافع عن نفسك وتتهم غيرك.';

  @override
  String get micOffAction => 'افتح المايك';

  @override
  String get micOffWebHint =>
      'اضغط على علامة القفل جنب عنوان الموقع وفعّل الميكروفون.';

  @override
  String get micOffSettingsHint =>
      'الموبايل مش هيسأل تاني: افتح الإعدادات، وبعدين الأذونات، وبعدين الميكروفون، واختار سماح.';

  @override
  String get feedbackSignInTitle => 'قولنا رأيك';

  @override
  String get feedbackSignInLine => 'سجّل الأول عشان نعرف مين باعت ونرد عليك.';

  @override
  String get feedbackSignedIn => 'متسجل';

  @override
  String get feedbackTooShort =>
      'اكتب جملة كاملة على الأقل (3 كلمات) عشان نفهم المشكلة.';

  @override
  String get accountSaveGoogle => 'سجّل بحساب Google';

  @override
  String get accountSaveEmail => 'أو بالإيميل';

  @override
  String get guestCardTitle => 'احفظ اسمك وفلوسك';

  @override
  String get homeRoomReturnTitle => 'عندك أوضة لسه شغالة';

  @override
  String get homeRoomReturnAction => 'ارجع لأوضتك';

  @override
  String get guestCardLine =>
      'أنت داخل كضيف. لو مسحت اللعبة أو غيّرت الموبايل هتخسر كل حاجة. سجّل في ثانية وكل حاجة تفضل معاك.';

  @override
  String get guestCardClose => 'اقفل';

  @override
  String get guestStatusLine => 'ضيف — مش متسجل';

  @override
  String get profileHandleLocked => 'اليوزر نيم ثابت ومحدش غيرك ياخده.';

  @override
  String get backAgainToExit => 'دوس رجوع تاني عشان تخرج من اللعبة';

  @override
  String get onlineNobodyWaiting => 'مفيش حد مستني دلوقتي';

  @override
  String get onlineShareWithFriends => 'ابعت لصحابك';

  @override
  String get onlineRemindMe => 'فكّرني لما ناس تتجمع';

  @override
  String get onlineRemindOn => 'هنبعتلك لما ناس تتجمع';

  @override
  String get ratingTitle => 'إيه رأيك في اللعبة؟';

  @override
  String ratingStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نجمة',
      few: '$count نجوم',
      two: 'نجمتين',
      one: 'نجمة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get ratingHint => 'عايز تقول حاجة؟ (مش لازم)';

  @override
  String get ratingThanks => 'شكرًا!';

  @override
  String get adminRatingsTitle => 'تقييمات النجوم';

  @override
  String get adminRatingsCount => 'عدد التقييمات';

  @override
  String get adminRatingsAvg7 => 'المتوسط، آخر 7 أيام';

  @override
  String get adminRatingsAvg30 => 'المتوسط، آخر 30 يوم';

  @override
  String get queueTitle => 'بندوّرلك على ناس';

  @override
  String queueOf(int total) {
    return 'من $total';
  }

  @override
  String get queueCanClose => 'تقدر تقفل التطبيق. هنبعتلك أول ما الأوضة تكمل.';

  @override
  String get queueKeepOpen =>
      'خلي التطبيق مفتوح، أو شغّل الإشعارات علشان نبلغك أول ما الأوضة تكمل.';

  @override
  String get queueTurnOnPush => 'شغّل الإشعارات';

  @override
  String get queueInvite => 'ادعي صحابك';

  @override
  String get queueLeave => 'اخرج من الطابور';

  @override
  String get queueReadyTitle => 'الأوضة كملت!';

  @override
  String get queueReadyCount => 'جاهزين';

  @override
  String queueTimeLeft(String time) {
    return 'فاضل $time';
  }

  @override
  String get queueReadyYes => 'أنا جاهز';

  @override
  String get queueReadyNo => 'مش دلوقتي';

  @override
  String get queueWaitingOthers => 'قلت جاهز. مستنيين الباقيين.';

  @override
  String get playNightAt => 'ليلة اللعب الساعة 9';

  @override
  String playNightLeft(String time) {
    return 'فاضل $time';
  }

  @override
  String playNightComing(int count) {
    return '$count قالوا هييجوا';
  }

  @override
  String get playNightRemind => 'فكّرني';

  @override
  String get playNightReminded => 'هنفكّرك';

  @override
  String get playNightLive => 'ليلة اللعب شغالة';

  @override
  String playNightQueue(int count) {
    return '$count في الطابور دلوقتي';
  }

  @override
  String get playNightEnter => 'ادخل';

  @override
  String get friendHandleLine => 'ابعتله طلب صداقة باليوزرنيم ده';

  @override
  String get friendHandleSent => 'الطلب اتبعت';

  @override
  String get friendHandleRefused => 'مش هينفع تبعت لليوزرنيم ده';

  @override
  String get friendLimitReached => 'وصلت لأقصى عدد طلبات النهارده';

  @override
  String get friendPingAction => 'يلا نلعب؟';

  @override
  String friendPingSent(String name) {
    return '«يلا نلعب؟» وصلت لـ$name';
  }

  @override
  String get friendPingDelivered => 'وصلته';

  @override
  String get friendPingLimit => 'بعتله 3 مرات النهارده. جرّب بكرة.';

  @override
  String get friendPingsTitle => 'رسايل من أصحابك';

  @override
  String friendPingAsks(String name) {
    return '$name بيقولك: يلا نلعب؟';
  }

  @override
  String friendPingReply(String name, String answer) {
    return '$name: $answer';
  }

  @override
  String get friendPingComing => 'جاي';

  @override
  String get friendPingFiveMin => '5 دقايق';

  @override
  String get friendPingNotNow => 'مش دلوقتي';

  @override
  String get friendProfileOpen => 'تاريخكم';

  @override
  String get friendTogetherTitle => 'انتو مع بعض';

  @override
  String get friendStatTogether => 'ماتش سوا';

  @override
  String get friendStatWonTogether => 'كسبتوا سوا';

  @override
  String get friendStatFooledMe => 'خدعك';

  @override
  String friendMafiaShare(int percent) {
    return 'كان مافيا في $percent% من ماتشاته';
  }

  @override
  String get friendStatsNote => 'من الماتشات الأونلاين اللي خلصت بس.';

  @override
  String friendShareHandle(String handle) {
    return 'ضيفني في سيد المافيا: @$handle';
  }

  @override
  String get friendShareHandleAction => 'ابعت اليوزرنيم بتاعك';

  @override
  String get friendWhoCanAdd => 'مين يقدر يبعتلك طلب صداقة';

  @override
  String get friendWhoEveryone => 'الكل';

  @override
  String get friendWhoTablemates => 'اللي لعبت معاهم';

  @override
  String get friendWhoNobody => 'محدش';

  @override
  String get friendShowOnline => 'أصحابي يشوفوني أونلاين';

  @override
  String get friendsTabList => 'أصحابك';

  @override
  String get friendsTabNews => 'الأخبار';

  @override
  String get friendSuggestions => 'ناس ممكن تعرفهم';

  @override
  String friendMutual(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صاحب مشترك',
      few: '$count أصحاب مشتركين',
      two: 'صاحبين مشتركين',
      one: 'صاحب مشترك واحد',
    );
    return '$_temp0';
  }

  @override
  String get crewTitle => 'الشلة';

  @override
  String get groupNew => 'شلة جديدة';

  @override
  String get groupEdit => 'عدّل';

  @override
  String get groupInvite => 'اعزم الشلة';

  @override
  String get groupName => 'اسم الشلة';

  @override
  String groupMembers(int count) {
    return '$count من أصحابك';
  }

  @override
  String get groupSave => 'احفظ الشلة';

  @override
  String get groupDelete => 'امسح الشلة';

  @override
  String get groupInvalid => 'اكتب اسم واختار صاحب واحد على الأقل';

  @override
  String get feedWeekTitle => 'أسبوعك';

  @override
  String feedWeekLine(int matches, int wins, int mafia) {
    return '$matches ماتش · $wins فوز · $mafia مرة مافيا';
  }

  @override
  String feedWeekTopFriend(String name, int count) {
    return 'أكتر واحد لعبت معاه: $name ($count)';
  }

  @override
  String get feedBoardTitle => 'ترتيب الأسبوع';

  @override
  String get feedBoardYou => 'انت';

  @override
  String feedBoardWins(int count) {
    return '$count فوز';
  }

  @override
  String get feedNewsTitle => 'أخبار الشلة';

  @override
  String get feedEmpty =>
      'لسه مفيش أخبار. لما صاحبك يكسب أو يوصل رتبة جديدة هتلاقيها هنا.';

  @override
  String feedWinStreak(String name, int count) {
    return '$name كسب $count ماتشات ورا بعض';
  }

  @override
  String feedRankUp(String name, String title) {
    return '$name وصل رتبة «$title»';
  }

  @override
  String get friendShareActivity => 'أخباري تظهر لأصحابي';

  @override
  String get peopleTitle => 'لاعيبة في اللعبة';

  @override
  String get peopleMore => 'اعرض أكتر';

  @override
  String get peopleFailed => 'البحث مش شغال دلوقتي، جرّب تاني';

  @override
  String get peopleOnline => 'أونلاين دلوقتي';

  @override
  String get peopleInLobby => 'في روم دلوقتي';

  @override
  String get peopleFriend => 'صاحبك';

  @override
  String peopleRequestSent(String name) {
    return 'اتبعت طلب صداقة لـ$name';
  }

  @override
  String peopleNowFriends(String name) {
    return 'إنت و$name بقيتوا أصحاب';
  }

  @override
  String get friendsEmptyHint => 'اكتب اسم صاحبك فوق وابعتله طلب صداقة';

  @override
  String get crewEmpty => 'اعمل شلة من أصحابك واعزمهم كلهم بضغطة';

  @override
  String get profileAddFriend => 'ابعتله طلب صداقة';

  @override
  String get profileRequestSent => 'الطلب اتبعت · مستني رده';

  @override
  String get profileAcceptRequest => 'اقبل طلب الصداقة';

  @override
  String get profileClosed => 'مش بيستقبل طلبات صداقة دلوقتي';

  @override
  String get profileMatches => 'ماتش أونلاين';

  @override
  String get profileWins => 'مكسب';

  @override
  String get profileUnavailable => 'البروفايل ده مش متاح';
}
