// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get onlineHostExitTitle => 'Leave the room?';

  @override
  String get onlineHostExitBody =>
      'If you leave, the match goes on and the next player becomes host. If you close it, it closes for everybody with no result.';

  @override
  String get onlineHostLeaveOnly => 'Leave, they play on';

  @override
  String get voiceEnablePlayback => 'Enable audio';

  @override
  String get onlineHistoryLabel => 'Online match';

  @override
  String onlineMatchMeta(int players, int day) {
    return '$players players · day $day';
  }

  @override
  String get profileTitle => 'Your profile';

  @override
  String get profileHint =>
      'Choose your name and character. We\'ll save them for your next game.';

  @override
  String get profileSaveFailed =>
      'Could not save your profile. Allow browser storage and try again.';

  @override
  String get profileEdit => 'Edit profile';

  @override
  String get videoPlay => 'Play introduction';

  @override
  String get videoFailed => 'The introduction could not play here.';

  @override
  String get videoRetry => 'Try again';

  @override
  String get voiceRetry => 'Enable audio';

  @override
  String get onlineNightPrivacyHint =>
      'Audio stays off during role reveal and night to protect game privacy.';

  @override
  String get appTitle => 'Mafia Master';

  @override
  String get actionNotSaved => 'Your choice was not saved. Try again.';

  @override
  String get actionTooLate => 'Time ran out before your choice arrived';

  @override
  String get actionAlreadyChosen => 'Your choice was already recorded';

  @override
  String get actionSameProtect =>
      'You can\'t protect the same person two nights in a row';

  @override
  String get toolLimitMatch => 'You\'ve reached the limit: 4 tools per match';

  @override
  String get toolLimitHeavy =>
      'You\'ve reached the limit: 2 heavy tools per match';

  @override
  String get toolLimitTool => 'This tool has no uses left this match';

  @override
  String get toolLimitPhase => 'You already used this tool in this phase';

  @override
  String get toolNoCharges => 'You have no uses of this tool left';

  @override
  String get toolWrongPhase => 'This tool can\'t be used right now';

  @override
  String get toolBadTargets => 'That choice isn\'t allowed, pick someone else';

  @override
  String get toolDeadOnly => 'This tool is only for players who are out';

  @override
  String get toolMatchOver => 'The match isn\'t running right now';

  @override
  String get toolBadNote => 'Write the message first, up to 140 characters';

  @override
  String get floorSilenced => 'You\'re silenced today';

  @override
  String get floorMuted => 'Mics are off in this phase';

  @override
  String get floorNotYourTurn => 'It\'s someone else\'s turn';

  @override
  String get floorTaken => 'Someone else has the floor';

  @override
  String get lobbyNotReady => 'Some players aren\'t ready yet';

  @override
  String get lobbyChanged => 'The room changed, tap again';

  @override
  String get errRulesNotAllowedHere => 'This way is for private rooms only.';

  @override
  String get featureOff => 'This is switched off right now';

  @override
  String get privacyReadFull => 'Read the full policy';

  @override
  String get back => 'Back';

  @override
  String get cancel => 'Cancel';

  @override
  String get deleteAction => 'Delete';

  @override
  String get continueAction => 'Continue';

  @override
  String get listSeparator => ', ';

  @override
  String get newMatch => 'New match';

  @override
  String get history => 'History';

  @override
  String get settings => 'Settings';

  @override
  String get addPlayersTitle => 'Who is playing?';

  @override
  String get seatingOrderSubtitle => 'In seating order';

  @override
  String get playerNameHint => 'Player name';

  @override
  String get addPlayer => 'Add';

  @override
  String playerCountLine(int count) {
    return 'Players: $count';
  }

  @override
  String get noPlayersYet => 'No players added yet';

  @override
  String get minPlayersHint => 'Add at least 5 players to continue';

  @override
  String get next => 'Next';

  @override
  String seatNumber(int seat) {
    return 'Seat #$seat';
  }

  @override
  String get rolesTitle => 'Role setup';

  @override
  String playerCountShort(int count) {
    return '$count players';
  }

  @override
  String get roleGroupMafia => 'Mafia';

  @override
  String get roleGroupDetective => 'Detective';

  @override
  String get roleGroupDoctor => 'Doctor';

  @override
  String get roleGroupCitizen => 'Citizen';

  @override
  String get balanceValid => 'Balanced setup';

  @override
  String get balancePlayerCountTooLow => 'You need at least 5 players';

  @override
  String get balancePlayerCountTooHigh =>
      'You cannot have more than 20 players';

  @override
  String get balanceNegativeRoleCount => 'A role count cannot be negative';

  @override
  String get balanceRoleCountMismatch =>
      'Role counts must add up to the number of players';

  @override
  String get balanceNoMafia => 'There must be at least one Mafia';

  @override
  String get balanceMafiaTooMany => 'Mafia must be fewer than half the players';

  @override
  String balanceRecommendMafiaCount(int count) {
    return '$count Mafia suit a table this size';
  }

  @override
  String get balanceOneDetectiveOnly =>
      'There is only one Detective in a match';

  @override
  String get balanceOneSilencerOnly => 'There can only be one Silencer';

  @override
  String get balanceSilencerNeedsTwoMafia =>
      'The Silencer needs at least two Mafia';

  @override
  String get balanceOneElderOnly => 'There can only be one Elder';

  @override
  String get balanceOneSniperOnly => 'There can only be one Sniper';

  @override
  String get balanceElderMinPlayers => 'The Elder needs at least 6 players';

  @override
  String get balanceSniperMinPlayers => 'The Sniper needs at least 7 players';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get speechSecondsLabel => 'Speaking time (seconds)';

  @override
  String secondsSuffix(int seconds) {
    return '${seconds}s';
  }

  @override
  String get discussionModeLabel => 'Discussion mode';

  @override
  String get discussionStructured => 'Structured (turn by turn)';

  @override
  String get discussionFree => 'Free (no turns)';

  @override
  String get dayTieRuleLabel => 'Day tie rule';

  @override
  String get tieRevote => 'Revote';

  @override
  String get tieNoElimination => 'No elimination';

  @override
  String get narrationEnabledLabel => 'Narrator voice';

  @override
  String get abstainAllowedLabel => 'Allow abstaining';

  @override
  String get save => 'Save';

  @override
  String get nightApproaching => 'Night is falling';

  @override
  String get nightLabel => 'Night';

  @override
  String get aliveCountLabel => 'Players alive';

  @override
  String get placePhoneOnTable =>
      'Put the phone on the table and wait for the signal';

  @override
  String get beginNight => 'Begin night';

  @override
  String get distributionSubtitle => 'Role distribution';

  @override
  String get roleMafia => 'Mafia';

  @override
  String get roleSilencer => 'Silencer';

  @override
  String get roleDoctor => 'Doctor';

  @override
  String get roleDetective => 'Detective';

  @override
  String get roleElder => 'Elder';

  @override
  String get roleSniper => 'Sniper';

  @override
  String get roleJester => 'Jester';

  @override
  String get roleGodfather => 'Godfather';

  @override
  String get roleGuard => 'Guard';

  @override
  String get roleUndertaker => 'Undertaker';

  @override
  String get roleCitizen => 'Citizen';

  @override
  String get roleMafiaDescription =>
      'Each night the mafia agree on one victim, and never one of their own.';

  @override
  String get roleSilencerDescription =>
      'Silence one living player for tomorrow. You inherit the kill after every killer is gone.';

  @override
  String get roleDoctorDescription =>
      'Each night you protect one player; several doctors protect just one between them. You may protect yourself once per match.';

  @override
  String get roleDetectiveDescription =>
      'There is only one detective. Each night you uncover one player\'s role.';

  @override
  String get roleElderDescription =>
      'At night you can choose to reveal yourself; in the morning everyone learns you are the Elder and your vote counts three.';

  @override
  String get roleSniperDescription =>
      'You have one shot. A Mafia target dies; a town target takes you down too.';

  @override
  String get roleJesterDescription =>
      'You\'re with the Mafia and they know who you are. You can\'t kill. If the Town votes you out, the Mafia wins immediately.';

  @override
  String get roleGodfatherDescription =>
      'You lead the Mafia. You kill with them and break ties in their votes. The first time the Detective checks you, you\'ll look like a Citizen.';

  @override
  String get roleGuardDescription =>
      'Each night you guard a player. If the Mafia tries to kill them, you die in their place.';

  @override
  String get roleUndertakerDescription =>
      'Each night you choose a dead player and learn their true role.';

  @override
  String get roleCitizenDescription =>
      'You have no special power: watch and argue. Online, you wait out the night.';

  @override
  String get gotIt => 'Got it';

  @override
  String get holdToRevealRole => 'Hold for 2 seconds to see your card';

  @override
  String teammatesLine(String names) {
    return 'With you in the mafia: $names';
  }

  @override
  String get passPhoneTo => 'Pass the phone to';

  @override
  String iAmHoldInstruction(String name) {
    return 'I am $name — press and hold';
  }

  @override
  String notYouNamed(String name) {
    return 'Not $name?';
  }

  @override
  String get yourTurn => 'Your turn';

  @override
  String get holdToConfirm => 'Hold for 2 seconds to continue';

  @override
  String get notYou => 'Not you?';

  @override
  String get choosePlayer => 'Choose a player';

  @override
  String get confirmAction => 'Confirm';

  @override
  String get choiceRecorded => 'Your choice is recorded';

  @override
  String get passPhone => 'Pass the phone';

  @override
  String get waitEllipsis => 'Wait…';

  @override
  String get nightPromptMafia => 'Who do you kill tonight?';

  @override
  String get nightPromptDoctor => 'Who do you want to protect tonight?';

  @override
  String get nightPromptDetective => 'Whose cards do you want to see tonight?';

  @override
  String get nightPromptSilencer => 'Who must stay quiet tomorrow?';

  @override
  String get nightPromptElder => 'Whose word do you doubt tonight?';

  @override
  String get nightPromptSniper => 'Who is lying to you tonight?';

  @override
  String get errNewRolesClientRequired =>
      'Everyone needs to update the app to use these roles.';

  @override
  String get nightSpecialGuard => 'No guard tonight';

  @override
  String get nightSpecialUndertaker => 'No read tonight';

  @override
  String get nightPromptGuard => 'Who will you guard tonight?';

  @override
  String get nightPromptUndertaker => 'Whose role will you uncover tonight?';

  @override
  String get nightPromptCitizen => 'Whose behaviour do you doubt tonight?';

  @override
  String get notEveryoneSurvived => 'Not everyone made it';

  @override
  String lostPlayerLastNight(String name) {
    return '$name was killed last night.';
  }

  @override
  String get quietNight => 'A quiet night';

  @override
  String get someoneSavedBody =>
      'The mafia tried to kill, but someone survived. We will not say who.';

  @override
  String get noLossesBody => 'The night passed without losses.';

  @override
  String morningOfDay(int day) {
    return 'Morning of day $day';
  }

  @override
  String get startDiscussion => 'Start discussion';

  @override
  String get discussionTitle => 'Discussion';

  @override
  String get discussionFreeTitle => 'Open discussion';

  @override
  String get currentSpeaker => 'Speaking now';

  @override
  String speakersRemaining(int count) {
    return 'Speakers left: $count';
  }

  @override
  String get decreaseRole => 'Decrease';

  @override
  String get increaseRole => 'Increase';

  @override
  String get citizenAutoHint =>
      'The remaining players become citizens automatically';

  @override
  String get skip => 'Skip';

  @override
  String get endDiscussion => 'End discussion';

  @override
  String get resume => 'Resume';

  @override
  String get pause => 'Pause';

  @override
  String get votingSubtitle => 'Voting';

  @override
  String get whoDoYouVoteOut => 'Who do you vote out?';

  @override
  String get abstain => 'Abstain';

  @override
  String get confirmVote => 'Confirm vote';

  @override
  String eliminatedHeadline(String name) {
    return '$name is out';
  }

  @override
  String get tieRevoteHeadline => 'Tied — revote';

  @override
  String get tieNoEliminationHeadline => 'Tied — nobody is out';

  @override
  String get nobodyEliminated => 'Nobody is out';

  @override
  String wasRole(String role) {
    return 'Was $role';
  }

  @override
  String get revote => 'Revote';

  @override
  String get gameOver => 'Game over';

  @override
  String get mafiaWins => 'The Mafia wins';

  @override
  String get townWins => 'The town wins';

  @override
  String get analytics => 'Analytics';

  @override
  String get homeAction => 'Home';

  @override
  String get endMatchTitle => 'End the match?';

  @override
  String get endMatchBody =>
      'You will lose this match\'s progress and it will not appear in History.';

  @override
  String get keepPlaying => 'Keep playing';

  @override
  String get endAction => 'End';

  @override
  String get endMatchTooltip => 'End the match';

  @override
  String get unfinishedMatchTitle => 'You have an unfinished match';

  @override
  String unfinishedMatchBody(int count, String where) {
    return '$count players. $where';
  }

  @override
  String resumeFromPassTo(String name) {
    return 'It will resume by passing the phone to $name.';
  }

  @override
  String resumeFromDay(int day) {
    return 'It will resume from day $day.';
  }

  @override
  String get endMatch => 'End the match';

  @override
  String get resumeAction => 'Resume';

  @override
  String nightNumbered(int number) {
    return 'Night $number';
  }

  @override
  String dayNumbered(int number) {
    return 'Day $number';
  }

  @override
  String get analyticsTitle => 'Analytics';

  @override
  String get analyticsLoadFailed => 'Could not open this match\'s analytics';

  @override
  String seatFallback(int seat) {
    return 'Seat $seat';
  }

  @override
  String get tabEvents => 'Events';

  @override
  String get tabPlayers => 'Players';

  @override
  String get tabSuspicions => 'Suspicions';

  @override
  String get tabAchievements => 'Achievements';

  @override
  String timelineMafiaVote(String actor, String target) {
    return '$actor voted for $target';
  }

  @override
  String timelineProtect(String actor, String target) {
    return '$actor protected $target';
  }

  @override
  String timelineInvestigate(String actor, String target) {
    return '$actor investigated $target';
  }

  @override
  String timelineSuspect(String actor, String target) {
    return '$actor suspected $target';
  }

  @override
  String timelineNightKill(String target) {
    return '$target was killed in the night';
  }

  @override
  String timelineSaved(String target) {
    return '$target survived an attempt';
  }

  @override
  String timelineDayElimination(String target) {
    return 'The town voted $target out';
  }

  @override
  String get noEventsRecorded => 'No events recorded';

  @override
  String get noPlayerData => 'No player data';

  @override
  String get noSuspicionsByPlayer => 'Recorded no suspicions';

  @override
  String suspicionAccuracyLine(int correct, int total) {
    return 'Suspicion accuracy: $correct/$total';
  }

  @override
  String get noSuspicionsRecorded => 'No suspicions were recorded';

  @override
  String get noAchievements => 'No achievements';

  @override
  String get achievementSharpestEye => 'Sharpest Eye';

  @override
  String get achievementSharpestEyeDescription =>
      'Highest suspicion accuracy through the nights';

  @override
  String get achievementUntouchable => 'Survivor';

  @override
  String get achievementUntouchableDescription =>
      'Survived to the end of the game';

  @override
  String get achievementGuardian => 'Guardian';

  @override
  String get achievementGuardianDescription =>
      'Blocked a Mafia attack with a protection';

  @override
  String get achievementFirstBlood => 'First Blood';

  @override
  String get achievementFirstBloodDescription =>
      'The first player lost in the night';

  @override
  String get achievementSurvivors => 'Survivors';

  @override
  String get achievementSurvivorsDescription => 'The game is over';

  @override
  String get historyTitle => 'History';

  @override
  String get deleteMatchTitle => 'Delete this match?';

  @override
  String get deleteMatchBody => 'Its analytics will be permanently removed.';

  @override
  String get noPastMatches => 'No past matches';

  @override
  String get mafiaWon => 'Mafia won';

  @override
  String get townWon => 'Town won';

  @override
  String get endedWithoutResult => 'Ended without a result';

  @override
  String matchMeta(int players, int nights) {
    return '$players players · $nights nights';
  }

  @override
  String get holdToConfirmIdentity => 'Hold for 2 seconds to see your card';

  @override
  String get swipeToReveal => 'Swipe the card any way to flip it';

  @override
  String get passThePhone => 'Pass the phone';

  @override
  String get phaseNightFalls =>
      'Darkness falls on the town… everyone close your eyes';

  @override
  String get phaseMorningSomeoneDied =>
      'Morning has come… and the town woke to bad news';

  @override
  String get phaseMorningNobodyDied => 'Morning has come… nobody died today';

  @override
  String get phaseVoting =>
      'The people will decide… and there is no going back';

  @override
  String get phaseMafiaWins => 'The Mafia took over the town';

  @override
  String get phaseTownWins => 'The people have won';

  @override
  String get identityHoldLabel => 'Hold time before the card';

  @override
  String identityHoldSuffix(int seconds) {
    return '${seconds}s';
  }

  @override
  String get startGame => 'Start the game';

  @override
  String get howToPlay => 'How to play';

  @override
  String get tapCardHint => 'Tap any card to see what it does';

  @override
  String get howToPlayTitle => 'How to play';

  @override
  String get rulesTitle => 'Game rules';

  @override
  String get rulesGoalTitle => 'The goal';

  @override
  String get rulesGoalBody =>
      'The townspeople look for the mafia and vote them out.\nThe mafia kill one person a night until the town is finished.';

  @override
  String get rulesRolesTitle => 'The roles';

  @override
  String get rulesDayTitle => 'Day phase';

  @override
  String get rulesDayBody =>
      '1. Discussion: everyone speaks and defends themselves.\n2. Accusation: everyone points their suspicion at someone.\n3. Vote: the group decides who goes.';

  @override
  String get rulesNightTitle => 'Night phase';

  @override
  String get rulesNightBody =>
      'Each player takes the phone alone and does their part:\n— Mafia: agree on someone to kill.\n— Detective: choose someone to check.\n— Doctor: choose someone to protect.\n— Citizen: pass the phone on without doing anything.';

  @override
  String get rulesWinTitle => 'Winning';

  @override
  String get rulesWinBody =>
      'The town wins if every mafia is voted out.\nThe mafia win once they equal the number of townspeople.';

  @override
  String get rulesTipsTitle => 'Tips';

  @override
  String get rulesTipsBody =>
      '— Watch how people react while they talk.\n— Do not reveal yourself early if you are the detective or the doctor.\n— If you are mafia, steer suspicion elsewhere.\n— The doctor may not protect the same person twice running.\n— Never look at anyone else\'s screen, and never hand the phone on with a card showing.';

  @override
  String get audioSettingsLabel => 'Audio';

  @override
  String get muteAllAudio => 'Mute all sounds';

  @override
  String get scoreEnabledLabel => 'Background score';

  @override
  String get muteNarrator => 'Mute narrator';

  @override
  String get narratorPlaceholder => 'Voice will be recorded later';

  @override
  String get groupsTitle => 'Who is playing?';

  @override
  String get newGroupAction => 'New group';

  @override
  String groupMeta(int members, int plays) {
    return '$members players · played $plays times';
  }

  @override
  String groupMetaNeverPlayed(int members) {
    return '$members players · not played yet';
  }

  @override
  String get saveGroupPrompt => 'Save these as a group?';

  @override
  String get saveAction => 'Save';

  @override
  String get notNowAction => 'Not now';

  @override
  String get groupNameHint => 'Group name';

  @override
  String groupNameDefault(int number) {
    return 'Group $number';
  }

  @override
  String get saveGroupTitle => 'Name this group';

  @override
  String get renameAction => 'Rename';

  @override
  String get renameGroupTitle => 'Rename group';

  @override
  String get deleteGroupTitle => 'Delete group?';

  @override
  String get deleteGroupBody =>
      'The roster is removed. Past matches are not affected.';

  @override
  String get quickStartAction => 'Start now';

  @override
  String get presentAction => 'Here';

  @override
  String get absentAction => 'Away';

  @override
  String get attendanceHint =>
      'Tap a name to mark them away tonight. They stay in the group.';

  @override
  String playersStillNeeded(int count) {
    return '$count to go';
  }

  @override
  String get seatingDragHint =>
      'Press and hold a card, then drag it to change its seat';

  @override
  String playingTonight(int count) {
    return 'Playing tonight: $count';
  }

  @override
  String get addGuestsToGroupTitle => 'Add to the group?';

  @override
  String addGuestsToGroupBody(String names, String group) {
    return '$names played tonight but are not in $group.';
  }

  @override
  String get saveGroupOrderTitle => 'Save the new seating order?';

  @override
  String saveGroupOrderBody(String group) {
    return 'Tonight $group sat in a different order.';
  }

  @override
  String get addAction => 'Add';

  @override
  String get onboardingTitle => 'First round';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Start your first match';

  @override
  String get onboardingReadRules => 'Read the full rules';

  @override
  String onboardingProgress(int current, int total) {
    return 'Card $current of $total';
  }

  @override
  String get onboardingStoryTitle => 'The story';

  @override
  String get onboardingStoryBody =>
      'A small town goes to sleep every night and wakes up one person short.\nSome of the people at this table are not who they say they are — and the rest have to find them before the town is gone.';

  @override
  String get onboardingRolesTitle => 'The roles';

  @override
  String get onboardingRolesBody =>
      'Four cards. Everyone gets exactly one, and nobody sees anyone else\'s.\nTap any card below to see what it does.';

  @override
  String get onboardingNightTitle => 'The night';

  @override
  String get onboardingNightBody =>
      'The phone goes round the table one person at a time. Each player opens it alone, takes their turn, closes it and passes it on.\nThe mafia pick someone, the doctor protects someone, the detective checks someone.';

  @override
  String get onboardingDayTitle => 'The day';

  @override
  String get onboardingDayBody =>
      'In the morning the phone goes in the middle of the table and says who is gone.\nThen the talking is open, on a timer, and it ends in a vote — the app does the counting.';

  @override
  String get onboardingPassTitle => 'The phone';

  @override
  String get onboardingPassBody =>
      'This is the part that is won and lost in your hands, not on the screen:\n— Hold the phone tilted towards you, with its back to the rest of the table.\n— Never look at the phone while someone else is holding it.\n— Do not change your face while your card is showing.\n— Never hand the phone on with anything open on it.';

  @override
  String get onboardingSecrecyTitle => 'Nothing leaks';

  @override
  String get onboardingSecrecyBody =>
      'The app has one job while a match is running: give nothing away. The only way to cheat at this game is to learn something nobody told you.\n— Every turn takes the same time, holds the same screen brightness and shows the same layout, whatever card you drew.\n— The phone makes no sound at all while it is in somebody\'s hand.\n— Your card hides itself after a few seconds, and the phone never passes on with anything still open.\n— A saved group remembers names and seating order. It never remembers who was what.';

  @override
  String get onboardingWinTitle => 'Winning';

  @override
  String get onboardingWinBody =>
      'The town wins when the last mafia is voted out.\nThe mafia win once there are as many of them as there are townspeople.\nThat is all of it — the rest is talk and suspicion.';

  @override
  String get traceLabel => 'The trace';

  @override
  String get traceNone => 'This night left no trace';

  @override
  String traceLastSuspicion(String victim, String target) {
    return 'The last thing $victim recorded: they suspected «$target»';
  }

  @override
  String get traceSomeoneSurvived => 'Somebody was covered tonight… and lived';

  @override
  String traceAgreement(int count) {
    return '$count players suspected the same person tonight';
  }

  @override
  String traceShift(int count) {
    return '$count changed who they suspect tonight';
  }

  @override
  String get traceShadow => 'There is a player nobody has ever suspected';

  @override
  String get traceSilence => 'Somebody refused to record a suspicion tonight';

  @override
  String get traceCircle => 'Two of you suspect each other';

  @override
  String get traceConsensus => 'Most of the table suspected the same person';

  @override
  String get openingRoundTitle => 'One name';

  @override
  String get openingRoundBody =>
      'One name each, in seating order. No explaining.';

  @override
  String openingRoundPrompt(String name) {
    return 'Who do you suspect, $name?';
  }

  @override
  String get confrontationLabel => 'The confrontation';

  @override
  String get confrontationExplain => 'Explain.';

  @override
  String get confrontationDone => 'Done';

  @override
  String confrontationC1(String x, String y) {
    return 'You said you suspected $x, and you voted for $y.';
  }

  @override
  String get confrontationC4 =>
      'Nobody has suspected you once. Why do you think that is?';

  @override
  String confrontationC5(String x, int count) {
    return 'You and $x voted the same way $count times. Coincidence?';
  }

  @override
  String get confrontationC6 =>
      'You have talked the least of anyone. Anything to say?';

  @override
  String get confrontationC7 =>
      'The last person to die suspected you. Your answer?';

  @override
  String confrontationC8(String x) {
    return 'You whisper to $x every day. Why him in particular?';
  }

  @override
  String get confrontationC11 =>
      'Somebody tried to reach you and failed. Who would protect you?';

  @override
  String get whisperLabel => 'Whisper';

  @override
  String whisperFrom(String name) {
    return 'From $name';
  }

  @override
  String get whisperCompose => 'Send a whisper';

  @override
  String get whisperPickRecipient => 'To whom?';

  @override
  String get whisperBodyHint => 'Up to 120 characters';

  @override
  String get whisperSend => 'Send';

  @override
  String get whisperSent => 'Sent';

  @override
  String get whisperAlreadySentToday => 'You have already whispered today';

  @override
  String get whisperSilencedToday => 'Silenced players cannot whisper today';

  @override
  String get whisperUndelivered => 'Your whisper never arrived';

  @override
  String whisperGraphTitle(int day) {
    return 'Whispers, day $day';
  }

  @override
  String get whisperGraphEmpty => 'Nobody whispered today';

  @override
  String whisperNobodySent(String names) {
    return '($names did not send one)';
  }

  @override
  String get whisperArrow => '›';

  @override
  String whisperTooLong(int count) {
    return 'Too long by $count';
  }

  @override
  String get whisperLanguageWarning =>
      'That reads harsher than you may mean. Send anyway?';

  @override
  String get whisperReport => 'Report';

  @override
  String get whisperReported =>
      'Reported. You will not see whispers from them again.';

  @override
  String get informationEngineSection => 'Information engine';

  @override
  String get settingTrace => 'The trace';

  @override
  String get settingTraceHint =>
      'One true observation each morning. Off restores classic Mafia.';

  @override
  String get settingConfrontation => 'The confrontation';

  @override
  String get settingConfrontationHint =>
      'One player answers for their own behaviour, once a day.';

  @override
  String get settingOpeningRound => '«One name» on day 1';

  @override
  String get settingOpeningRoundHint =>
      'Ten seconds each, in seating order, to name one suspect.';

  @override
  String get settingWhisper => 'The whisper';

  @override
  String get settingWhisperHint =>
      'One private message a day. Who wrote to whom is public; what they wrote is not.';

  @override
  String get settingRevealWhispers => 'Reveal whisper text after the match';

  @override
  String get settingRevealWhispersHint =>
      'After the match, everyone in the room reads the whispers and what they said. Players see this in the lobby and before they whisper.';

  @override
  String get onlineMatch => 'Play online';

  @override
  String get onlineCreateRoom => 'Create a room';

  @override
  String get onlineQuickMatch => 'Play with people now';

  @override
  String get onlineQuickMatchHint =>
      'We\'ll seat you in a public room with people waiting, or queue you until there are enough.';

  @override
  String get onlineJoinRoom => 'Join a room';

  @override
  String get onlineCreateRoomHint => 'You get a code to send the others';

  @override
  String get onlineJoinRoomHint => 'Somebody sent you a code?';

  @override
  String get onlineRoomCode => 'Room code';

  @override
  String get onlineRoomCodeHint => 'Six characters';

  @override
  String get onlineShareCode => 'Share the code';

  @override
  String get onlineWaitingForPlayers => 'Waiting for players…';

  @override
  String get onlineStartMatch => 'Start';

  @override
  String get onlineConnecting => 'Reconnecting…';

  @override
  String get onlineDisconnected => 'No connection';

  @override
  String get onlineNotConnected => 'Offline';

  @override
  String onlineHostLeft(String name) {
    return 'The host left. $name is hosting now.';
  }

  @override
  String get onlineRoomFull => 'That room is full';

  @override
  String get onlineRoomFinished => 'That match has already finished';

  @override
  String get onlineAlreadySeated => 'You are still in a match';

  @override
  String get onlineLeaveTableTitle => 'Leave your match?';

  @override
  String get onlineLeaveTableBody =>
      'You are still in a match. Joining this room takes you out of it, and the table plays on without you.';

  @override
  String get onlineLeaveTableConfirm => 'Leave and join';

  @override
  String get onlineRoomNotFound => 'No room with that code';

  @override
  String get onlineUnreachable =>
      'Cannot reach the server. Play offline instead?';

  @override
  String get onlineProjectPaused =>
      'The server is asleep. Try again in a minute.';

  @override
  String get onlinePlayOffline => 'Play offline';

  @override
  String get onlineHeadphonesWarning =>
      'If you are in the same room, use headphones';

  @override
  String get voiceMicOff => 'Microphone off';

  @override
  String get voiceMuteMe => 'Mute me';

  @override
  String get voiceUnmuteMe => 'Unmute me';

  @override
  String get voiceSelfMuted => 'You are muted';

  @override
  String get voiceMicOn => 'Microphone on';

  @override
  String get voiceTextMode => 'Voice unavailable — text mode';

  @override
  String get voiceMicDenied => 'No microphone. You can still hear everyone.';

  @override
  String get whoAreYou => 'Who are you?';

  @override
  String get onlineYourName => 'Your in-game name';

  @override
  String get onlineHostBadge => 'Host';

  @override
  String get onlineYou => 'You';

  @override
  String get onlineNeedFivePlayers => 'At least five players';

  @override
  String get onlineLeave => 'Leave the room';

  @override
  String get onlineCodeCopied => 'Code copied';

  @override
  String get onlinePublicRooms => 'Public rooms';

  @override
  String get onlinePublicRoomsHint => 'Join an open room without a code';

  @override
  String get onlineNoPublicRooms => 'No public rooms open right now';

  @override
  String publicRoomSeats(int players, int capacity) {
    return '$players/$capacity players';
  }

  @override
  String publicRoomMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more players needed before the host can start',
      one: '1 more player needed before the host can start',
    );
    return '$_temp0';
  }

  @override
  String get publicRoomReady =>
      'Enough players — the host decides when to start';

  @override
  String get publicRoomFullStatus => 'Full';

  @override
  String get publicRoomsStale =>
      'Can\'t refresh the list right now. This is the last list we received and it may be out of date.';

  @override
  String get publicRoomsUnavailable =>
      'Can\'t reach the server to load rooms. We\'ll keep trying.';

  @override
  String get onlineRoomStarted =>
      'That room has already started. Pick another one from the list.';

  @override
  String onlinePublicRoomPlayers(int count) {
    return '$count players';
  }

  @override
  String get onlineUntitledRoom => 'Unnamed room';

  @override
  String get onlineRoomSettings => 'Room settings';

  @override
  String get onlineSettingsRoom => 'Room';

  @override
  String get onlineSettingsVoice => 'Voice';

  @override
  String get onlineSettingsPlay => 'Play';

  @override
  String get onlineSettingsInfo => 'Information';

  @override
  String get onlineRoomVisibility => 'Room type';

  @override
  String get onlineRoomVisibilityHint =>
      'Private rooms take a code. Public ones are listed for anybody.';

  @override
  String get onlineRoomPrivate => 'Private';

  @override
  String get onlineRoomPublic => 'Public';

  @override
  String get onlineRoomTitle => 'Room name';

  @override
  String get onlineRoomTitleHint => 'What people see in the list.';

  @override
  String get onlineMaxPlayers => 'Maximum players';

  @override
  String get onlineMaxPlayersHint => 'The room closes once it is this full.';

  @override
  String get onlineVoiceEnabled => 'Voice';

  @override
  String get onlineVoiceEnabledHint => 'The match plays fine without it.';

  @override
  String get onlineMuteAtNight => 'Mute everyone at night';

  @override
  String get onlineMuteAtNightHint => 'A voice at night says who is awake.';

  @override
  String get onlineSpeakDuration => 'Speaking time';

  @override
  String get onlineSpeakDurationHint =>
      'How long each player holds the floor alone.';

  @override
  String get onlineDiscussDuration => 'Discussion time';

  @override
  String get onlineDiscussDurationHint => 'The open argument before the vote.';

  @override
  String get onlineOpenVoting => 'Open voting';

  @override
  String get onlineOpenVotingHint =>
      'Everyone sees who voted for whom until the ballot locks.';

  @override
  String get onlineTrace => 'Trace';

  @override
  String get onlineTraceHint =>
      'The morning names one trace of the night\'s movement.';

  @override
  String get onlineConfrontation => 'Confrontation';

  @override
  String get onlineConfrontationHint =>
      'Two players face each other before the vote.';

  @override
  String get onlineWhispers => 'Whispers';

  @override
  String get onlineWhispersHint =>
      'A private line to one player; the room knows it was sent.';

  @override
  String get onlineSeconds => 'seconds';

  @override
  String get onlineMinutes => 'minutes';

  @override
  String get onlineLinkCopied => 'Room link copied';

  @override
  String get onlineWaitingForHost => 'Waiting for the host…';

  @override
  String onlineRoleSkipped(String role) {
    return '$role sits this match out: not enough players yet.';
  }

  @override
  String get voiceTakeFloor => 'Speak';

  @override
  String get voiceYieldFloor => 'Done';

  @override
  String get voiceFloorTaken => 'Someone else has the floor';

  @override
  String get onlineWeatherConnecting => 'Connecting…';

  @override
  String get onlineWeatherReconnecting => 'Weak connection — trying';

  @override
  String get onlineWeatherUnreachable => 'No connection. The match is saved.';

  @override
  String get onlineCopy => 'Copy';

  @override
  String get onlineShare => 'Share';

  @override
  String onlinePlayersOfMax(int count, int max) {
    return '$count / $max players';
  }

  @override
  String get onlineVoiceConnecting => 'Voice: connecting…';

  @override
  String get onlineVoiceConnected => 'Voice: connected';

  @override
  String get onlineVoiceUnavailable =>
      'Voice is unavailable — the game plays normally';

  @override
  String onlineShareInvite(String code) {
    return 'Play Mafia with us. Room code: $code';
  }

  @override
  String get onlineReferralOffer =>
      'Invite a new friend: you get +100 and they get +50 after their first match';

  @override
  String get onlineGhostRule =>
      'Whoever is out does not talk to whoever is still playing';

  @override
  String onlineChosen(String name) {
    return 'Chosen: $name';
  }

  @override
  String onlineUpNext(String names) {
    return 'Up next: $names';
  }

  @override
  String get onlineLeftRoom => 'Left';

  @override
  String onlineNewHost(String name) {
    return '$name is the host now';
  }

  @override
  String get onlineCloseRoom => 'Close the room';

  @override
  String get onlineCloseRoomBody =>
      'This ends the match for everyone in the room. Are you sure?';

  @override
  String get onlineCloseRoomConfirm => 'Close it for everybody';

  @override
  String get onlineRoomClosed => 'The host closed the room';

  @override
  String get onlineKick => 'Remove';

  @override
  String get onlineMute => 'Mute';

  @override
  String get onlineUnmute => 'Unmute';

  @override
  String get onlineKickedByHost => 'The host removed you from the room';

  @override
  String onlineWaitingForCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count players are still looking at their cards',
      one: '1 player is still looking at their card',
    );
    return '$_temp0';
  }

  @override
  String get onlineFloorOpen => 'The floor is open';

  @override
  String onlineRaisedHands(String names) {
    return 'Hands up: $names';
  }

  @override
  String get onlineRaiseHand => 'My turn';

  @override
  String get onlineHandRaised => 'Hand up';

  @override
  String get onlineSeeRoles => 'See the roles';

  @override
  String onlineRosterOf(int index, int total) {
    return '$index of $total';
  }

  @override
  String get onlinePickFromTable => 'Choose from the table';

  @override
  String get onlineWaitingForTheRest => 'Done. Waiting for the rest…';

  @override
  String get onlineConfirmHold => 'Confirm — press and hold';

  @override
  String get confrontationSilent => 'Silence.';

  @override
  String get confrontationAudience => 'Listening';

  @override
  String get settingVoteVisibility => 'Voting';

  @override
  String get settingOpenVoting => 'Open voting';

  @override
  String get settingSecretVoting => 'Secret ballot';

  @override
  String get settingOpenVotingHint =>
      'You watch each vote land, and you see who changes their mind';

  @override
  String get witnessTitle => 'The Witness';

  @override
  String get witnessEliminated =>
      'You are out of the game. But you are still watching.';

  @override
  String get witnessSpectating => 'Watching';

  @override
  String get witnessTabTable => 'The table';

  @override
  String get witnessTabChat => 'Those who are out';

  @override
  String get witnessTabPrediction => 'Your call';

  @override
  String get witnessTabRecord => 'Your record';

  @override
  String get witnessChatHint => 'Write to the others who are out…';

  @override
  String get witnessChatEmpty => 'Nothing said yet';

  @override
  String get witnessChatWalled => 'Nobody still playing can see this';

  @override
  String get witnessChatSend => 'Send';

  @override
  String get witnessPredictionWinner => 'Who wins?';

  @override
  String get witnessPredictionMafia => 'And who is Mafia?';

  @override
  String get witnessPredictionLock => 'Lock it in';

  @override
  String get witnessPredictionLocked => 'Locked. We will see at the end.';

  @override
  String witnessPredictionScore(int correct, int total) {
    return 'Your call: $correct of $total';
  }

  @override
  String get witnessRecordEmpty => 'You did not write anything down';

  @override
  String get onlineIntroPhoneTitle => 'Your phone is your turn';

  @override
  String get onlineIntroPhoneBody =>
      'Nothing is passed around. Everything you do, you do here. Each player uses a device and a room code. Offline uses one shared phone and needs no internet.';

  @override
  String get onlineIntroNightTitle => 'The night happens all at once';

  @override
  String get onlineIntroNightBody =>
      'Everybody acts together, on their own screen. It takes under a minute. Discuss and vote by day. Town wins by eliminating all Mafia; Mafia wins at parity with the remaining town. Voice is optional; play continues without it.';

  @override
  String get onlineIntroWhisperTitle => 'A whisper shows who, never what';

  @override
  String get onlineIntroWhisperBody =>
      'The table sees a light cross it. Only one person reads the words. Private messages are online only, unavailable offline.';

  @override
  String get onlineIntroWitnessTitle =>
      'If you are out, you are still watching';

  @override
  String get onlineIntroWitnessBody =>
      'You keep the table, you talk to the others who are out, and you call the ending. This spectator area is online only. Offline, eliminated players stop taking private turns.';

  @override
  String get onlineIntroSkip => 'Skip';

  @override
  String get onlineIntroStart => 'Let\'s go';

  @override
  String get modeTitle => 'What are we playing?';

  @override
  String get modeSubtitle => 'You can change this next time.';

  @override
  String get modeOnePhoneTitle => 'With friends';

  @override
  String get modeOnePhoneBody => 'One phone, 5 to 15 players';

  @override
  String get modeOnlineTitle => 'Online';

  @override
  String get modeOnlineBody => 'Everyone on their own phone, 5 to 10';

  @override
  String get modeNoServer =>
      'This build has no server. Rebuild it with a project configured.';

  @override
  String get bulletMafia => 'The quiet night';

  @override
  String get bulletDoctor => 'Cover yourself, once';

  @override
  String testimonyGiven(String name, String suspect) {
    return '$name testifies: their suspicion last night was $suspect.';
  }

  @override
  String testimonyNobody(String name) {
    return '$name testifies: they suspected nobody last night.';
  }

  @override
  String fileOpenedTitle(String name) {
    return '$name opened the file.';
  }

  @override
  String fileOpenedEntry(String name, String role) {
    return '$name — $role';
  }

  @override
  String get fileOpenedEmpty => 'The file was empty.';

  @override
  String get hintTalkers =>
      'Whoever talks most is not always whoever is hiding.';

  @override
  String get hintQuickAgreement =>
      'Watch who agrees immediately without thinking.';

  @override
  String get hintSilence => 'Silence is not evidence. But it is information.';

  @override
  String get hintChangesMind => 'Who changes their mind fast under pressure?';

  @override
  String get hintEarlyAccuser =>
      'Good mafia accuse early so they look innocent.';

  @override
  String get hintMajorityComfort =>
      'Voting with the majority is comfortable. That is exactly what they count on.';

  @override
  String get hintWhoBenefited => 'Who gained from whoever died last night?';

  @override
  String get hintMafiaSuspicionSpreads =>
      'Do not kill whoever suspects you straight away — their suspicion gets published.';

  @override
  String get hintMafiaQuietNight =>
      'The quiet night starves the table of information.';

  @override
  String get hintMafiaSpeak => 'Talk. Silent mafia die.';

  @override
  String get hintDoctorNoRepeat =>
      'Do not cover the same person two nights running.';

  @override
  String get hintDoctorSelf => 'You get to cover yourself once — save it.';

  @override
  String get hintDoctorSaveReveals =>
      'If a save lands, the mafia learn there is a doctor.';

  @override
  String get hintDetectiveInvestigateLoud =>
      'Investigate whoever talks most, not whoever is quiet.';

  @override
  String get hintCitizenSuspicionCounts =>
      'Your suspicion is not going nowhere — it gets recorded.';

  @override
  String coachStuckOnInnocent(String name, int count) {
    return 'You suspected $name on $count nights and they were a citizen. Try changing your mind faster when the evidence does not arrive.';
  }

  @override
  String coachConformity(int count, int total) {
    return 'You voted with the majority $count times out of $total. Try forming your own view before you hear everybody else\'s.';
  }

  @override
  String coachUnusedBullet(String bullet) {
    return 'You never used «$bullet». It was there from the first night.';
  }

  @override
  String get coachNeverWhispered =>
      'You never whispered once. A whisper builds alliances.';

  @override
  String coachAbandonedRead(String name) {
    return 'You suspected $name on the first nights and they were mafia — then you let it go. Trust your first read.';
  }

  @override
  String coachQuiet(int seconds) {
    return 'You spoke for $seconds seconds all match — among the least at the table. Silence makes a table suspect you.';
  }

  @override
  String get coachSurvivedAsMafia =>
      'You lived to the end without the table catching you.';

  @override
  String get coachingTitle => 'It could have gone otherwise';

  @override
  String get coachingEmpty => 'Nothing to add. You played it as it came.';

  @override
  String get presetFast => 'Quick';

  @override
  String get presetClassic => 'Classic';

  @override
  String get presetBrutal => 'Brutal';

  @override
  String get presetCustom => 'Custom';

  @override
  String get presetFastHint =>
      'Around fifteen minutes, fewer rules. Best for a group\'s first match.';

  @override
  String get presetClassicHint =>
      'Everything on, at the pace it was designed at.';

  @override
  String get presetBrutalHint => 'No doctor, no whispers, a brutal clock.';

  @override
  String get presetLabel => 'Preset';

  @override
  String get settingPressureCurve => 'The pressure curve';

  @override
  String get settingPressureCurveHint =>
      'The clock closes as the table shrinks. It only ever tightens.';

  @override
  String get settingTabletopPresentation => 'Phone in the middle';

  @override
  String get settingTabletopPresentationHint =>
      'Makes public screens and timers readable from across the table.';

  @override
  String get settingDiscussionSeconds => 'Discussion length';

  @override
  String get settingPlayHints => 'Play hints';

  @override
  String get settingCoaching =>
      '«It could have gone otherwise», after the match';

  @override
  String get settingRevealVictimRole => 'The night victim\'s role';

  @override
  String get settingRevealVictimRoleHint =>
      'A day elimination is always public. This is about the night.';

  @override
  String victimWasRole(String name, String role) {
    return '$name was $role.';
  }

  @override
  String get nightSpecialMafia => 'No kill tonight';

  @override
  String get nightSpecialSilencer => 'Silence yourself';

  @override
  String get nightSpecialDoctor => 'Protect yourself';

  @override
  String get nightSpecialDetective => 'No check tonight';

  @override
  String get nightSpecialElder => 'No read tonight';

  @override
  String get nightSpecialSniper => 'Do not shoot';

  @override
  String get nightSpecialCitizen => 'No read tonight';

  @override
  String get nightElderRevealTile => 'Reveal myself at dawn';

  @override
  String get nightElderRevealNote =>
      'Everyone will learn in the morning that you are the Elder';

  @override
  String get nightElderRevealUndo => 'Undo';

  @override
  String morningElderRevealed(String name) {
    return '$name revealed themselves: the Elder';
  }

  @override
  String get morningElderWeight =>
      'Their vote counts three until the end of the match';

  @override
  String get bulletSniper => 'the Sniper shot';

  @override
  String get silencedCannotVote => 'You are silenced today — you cannot vote';

  @override
  String get continueLabel => 'Continue';

  @override
  String silencedAnnouncement(String name) {
    return '$name is silenced today';
  }

  @override
  String get elderRevealAction => 'Reveal to the table';

  @override
  String get elderRevealedMark => 'Revealed Elder · vote ×3';

  @override
  String get myCard => 'My card';

  @override
  String get settingSilencer => 'Silencer';

  @override
  String get settingSilencerHint =>
      'One Mafia silences instead of killing; available with at least two Mafia.';

  @override
  String get settingElder => 'Elder';

  @override
  String get settingElderHint =>
      'A citizen who can reveal themselves at night from 6 players; the next morning their vote counts three.';

  @override
  String get settingSniper => 'Sniper';

  @override
  String get settingSniperHint =>
      'A citizen gets one shot from 7 players; a miss kills both players.';

  @override
  String get settingsSectionPace => 'Pace';

  @override
  String get settingsSectionInformation => 'Information';

  @override
  String get settingsSectionReveal => 'Reveals';

  @override
  String get settingsSectionVoting => 'Voting';

  @override
  String get settingsSectionAudio => 'Sound and motion';

  @override
  String get settingsOnlineOnly => 'Online only';

  @override
  String get settingSpeechSecondsHint =>
      'How long one player speaks in a structured discussion.';

  @override
  String get settingDiscussionSecondsHint =>
      'How long the whole discussion runs when it is free.';

  @override
  String get settingIdentityHoldHint =>
      'The same for every player, so turn length says nothing about a role.';

  @override
  String get settingDiscussionModeHint =>
      'Structured: one at a time, in order. Free: everyone at once.';

  @override
  String get settingAbstainHint => 'A player may cast no vote at all.';

  @override
  String get settingPlayHintsHint =>
      'One line, in the lobby and settings only. Never inside a match.';

  @override
  String get settingCoachingHint =>
      'After the match, one honest note per player.';

  @override
  String get settingMuteAllHint =>
      'No sound at all. Nothing in the game depends on hearing it.';

  @override
  String minutesSuffix(int minutes) {
    return '$minutes min';
  }

  @override
  String whisperFromTitle(String name) {
    return 'Whisper from $name';
  }

  @override
  String get whisperDismiss => 'Got it';

  @override
  String get playerMale => 'Male';

  @override
  String get playerFemale => 'Female';

  @override
  String timelineMafiaVoteFemale(String actor, String target) {
    return '$actor voted for $target';
  }

  @override
  String timelineProtectFemale(String actor, String target) {
    return '$actor protected $target';
  }

  @override
  String timelineInvestigateFemale(String actor, String target) {
    return '$actor investigated $target';
  }

  @override
  String timelineSuspectFemale(String actor, String target) {
    return '$actor suspected $target';
  }

  @override
  String get onlineDiscardResume => 'Forget room';

  @override
  String get onlineStorageWarning =>
      'This device could not save. The match is unaffected, but it may not bring you back to the room on its own or keep the result.';

  @override
  String get safetyTitle => 'Privacy and data deletion';

  @override
  String get safetyPolicy =>
      'Developer: Eyad Syam\nSupport: eyadsyam124@gmail.com\n\nLocal play stays on your device. Online play uses a random identifier, profile, match actions and messages. Earned coins, rewards and unlocked items remain with that identity until deletion. Optional voice is encrypted in transit and is not recorded by the game. Service providers process connection data needed to operate online play. An email is collected only if you choose to sign in with email.\n\nAds (Android): Google AdMob may show an app-open ad when the game launches or you come back to it after a long break; a full-screen ad between matches — before you enter a room, when you leave a finished match, before the roles are dealt and after the result of a pass-and-play game, or occasionally when you move between menus after several minutes without one (never during a match or while the phone is being passed, at most 40 a day, at least 90 seconds apart); a small labelled banner on waiting screens such as the online lobby, match history and your profile (never during play); and optional rewarded ads, only when you choose to watch one, after a completed online match (to double or triple its coins) and in the vault. To serve ads and prevent fraud, Google\'s ads SDK collects IP address, ad and app interactions, diagnostics and device identifiers such as the Advertising ID. Change ad consent in Settings, under “Ad privacy choices”. Purchases in the Play version use Google Play Billing, where we receive the order, product and purchase token to verify it, or an InstaPay / Vodafone Cash transfer, where you upload the transfer screenshot and the sender name for manual review (stored privately; the screenshot is deleted 90 days after review).\n\nFinished rooms are eligible for deletion after 24 hours. Old anonymous identities with no room membership are removed on the cleanup schedule. You can request online-data deletion below; submission is not completed deletion. Outside the app, use saidalmafia.com/delete-data with your identifier or receipt. Never send passwords or access keys.\n\nHarassment, threats, hate, sexual content, child exploitation and sharing private information are prohibited. Report abusive players, room names or messages. Blocking hides their private messages and mutes their voice for you; public game actions remain visible. Reports are reviewed by the developer and are not visible to players.';

  @override
  String get safetyAgree => 'I accept the community rules';

  @override
  String get safetyConsentTitle => 'Before playing online';

  @override
  String get safetyConsentBody =>
      'Abuse, harassment, hate, sexual content and sharing private information are prohibited. Use Safety to report or block. Voice is optional. Read Privacy in Settings for data practices.';

  @override
  String get safetyReport => 'Submit report';

  @override
  String get safetyBlock => 'Block player messages and voice';

  @override
  String get safetyRoom => 'Room name or content';

  @override
  String get safetyDetails =>
      'Describe the abuse or message (no secret role information)';

  @override
  String get safetyReceipt => 'Request received. Keep this receipt:';

  @override
  String get safetyFailed => 'Request was not sent. Retry or contact support.';

  @override
  String get safetyDelete => 'Request online data deletion';

  @override
  String get safetyDeleteConfirm =>
      'Send a request to delete your anonymous identity and associated online data. The developer will review it within 30 days. Other players’ local copies are separate; safety evidence may be retained for a limited period. This request does not delete local files.';

  @override
  String get safetyIdentity => 'Show my data identifier';

  @override
  String get safetyBlocked => 'Blocked for you.';

  @override
  String get safetyNoRoom =>
      'Reporting and blocking are available inside a room.';

  @override
  String get safetyTools => 'Report and block';

  @override
  String get onlineWelcome => 'The table is ready. Take your seat.';

  @override
  String get languageLabel => 'Language';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get onlineNewRoomsPaused =>
      'New rooms are temporarily paused. You can still join an existing room or play offline.';

  @override
  String get helpTitle => 'Help and FAQ';

  @override
  String get helpIntro =>
      'Quick answers about playing, online rooms, safety and your data.';

  @override
  String get helpPlayQuestion => 'How does a match work?';

  @override
  String get helpPlayAnswer =>
      'The game assigns secret roles, guides every night and day phase, and counts the vote. Citizens find the Mafia; the Mafia survives until it matches or outnumbers the town. The host can review the rules before starting.';

  @override
  String get helpOnlineQuestion => 'How do online rooms work?';

  @override
  String get helpOnlineAnswer =>
      'Create a room and share its code, join with a code, or choose a public room. The match is controlled by the game server, and host control moves to another connected player if needed.';

  @override
  String get helpVoiceQuestion => 'Is voice required?';

  @override
  String get helpVoiceAnswer =>
      'No. Voice is optional and is not recorded by the game. If microphone access or voice relay fails, the match continues with the game controls and structured text.';

  @override
  String get helpReconnectQuestion => 'What if the connection drops?';

  @override
  String get helpReconnectAnswer =>
      'Reopen the game on the same device and use Continue room when it appears. Your seat is restored when the room still exists. Never create a second profile to recover a live seat.';

  @override
  String get helpSafetyQuestion => 'How do reporting and blocking work?';

  @override
  String get helpSafetyAnswer =>
      'Inside a room, use the flag button to report a player or room content. Blocking immediately hides that player\'s private messages and mutes their voice for you. A report is evidence for review, not an automatic guilty decision.';

  @override
  String get helpCoinsQuestion => 'What are coins?';

  @override
  String get helpCoinsAnswer =>
      'Coins are earned from verified completed online matches and can unlock fair content. They cannot be withdrawn, transferred or used to buy votes, secret information or a better chance to win. Coins stay with this device\'s anonymous online identity.';

  @override
  String get helpPrivacyQuestion => 'Where are privacy and deletion controls?';

  @override
  String get helpPrivacyAnswer =>
      'They are on the Settings screen under Privacy and data deletion. You can view your anonymous data identifier and request deletion there.';

  @override
  String get helpAgeQuestion => 'Who is online play intended for?';

  @override
  String get helpAgeAnswer =>
      'Online voice and public rooms are intended for players aged 16 or older. Do not share your address, phone number, passwords or other private information in voice, names, messages or room titles.';

  @override
  String get helpSupportQuestion => 'How can I contact support?';

  @override
  String get helpSupportAnswer =>
      'Email eyadsyam124@gmail.com. Include a report receipt or your anonymous data identifier when relevant, but never send a password or access key.';

  @override
  String get coinsTitle => 'Coins and rewards';

  @override
  String coinsBalance(int count) {
    return '$count coins';
  }

  @override
  String get coinsEarnHint =>
      'Complete an eligible online match to earn 100 coins. Players on the winning team earn 25 more. Rewards are verified by the game server and never affect votes, roles or the chance to win.';

  @override
  String get coinsEarnHintV3 =>
      'Complete an eligible online match with five or more players to earn 25 coins. Your team winning adds 10 more, and your first eligible match of the day adds 25. After the match, each award you earn also pays 5 coins, or 15 for MVP, when awards are on. The server verifies rewards; they never affect votes, roles or the chance to win.';

  @override
  String get coinsLoadFailed =>
      'Your coins could not be loaded. Nothing was spent; try again.';

  @override
  String get coinsGuideTitle => 'The Mastermind\'s Notebook';

  @override
  String get coinsGuideHint =>
      'A permanent strategy guide for reading the table and defending your story. It never reveals live secret information.';

  @override
  String coinsGuidePrice(int count) {
    return 'Unlock for $count coins';
  }

  @override
  String get coinsBuyGuide => 'Unlock the notebook?';

  @override
  String get coinsBuyConfirm =>
      'This permanently spends earned coins on this anonymous online identity. It cannot change a match or improve your odds.';

  @override
  String get coinsUnlock => 'Unlock';

  @override
  String get coinsGuideOpen => 'Open the notebook';

  @override
  String get coinsGuideContent =>
      'CITIZEN — Track who changes a story after the vote, not who speaks the loudest. Ask for one clear reason and compare it with the next ballot.\n\nMAFIA — Build a simple position early. A complicated lie creates details you must remember. Defend a citizen sometimes; automatic aggression gives the table an easy pattern.\n\nDOCTOR — Survival is not the only goal. Think about which save would create the most trustworthy information for tomorrow.\n\nDETECTIVE — Your information is valuable only if the table can use it. Leave a believable trail before a risky accusation, without announcing your role too early.\n\nEVERY ROLE — Separate what the game confirmed from what a player claimed. The strongest argument is the one that survives the next revealed fact.';

  @override
  String adRewardAction(int count) {
    return 'Watch an ad for +$count coins';
  }

  @override
  String get adRewardHint =>
      'Optional and shown only after the result. Your original reward stays yours if you decline or the ad fails.';

  @override
  String get adRewardPending =>
      'Ad completed. The extra reward is being verified and will appear automatically.';

  @override
  String adRewardGranted(int count) {
    return '$count extra coins added.';
  }

  @override
  String get adRewardUnavailable =>
      'No ad is available right now. Your original reward is unchanged.';

  @override
  String get adRewardUsed => 'You claimed the ad reward for this match.';

  @override
  String get privacyChoices => 'Ad privacy choices';

  @override
  String get privacyChoicesHint =>
      'Review or change the privacy choices required by the advertising provider.';

  @override
  String get premiumScenarioTitle => 'Council of Shadows scenario';

  @override
  String get premiumScenarioHint =>
      'A permanent host pack with balanced rules, whispers, confrontation and secret ballots. When the host selects it, everyone in the room plays without buying it.';

  @override
  String get premiumScenarioBuy => 'Buy scenario pack';

  @override
  String get premiumScenarioOwned => 'Scenario pack owned';

  @override
  String get premiumScenarioRestore => 'Restore purchases';

  @override
  String get premiumScenarioPending =>
      'The store is still processing this purchase.';

  @override
  String get premiumScenarioFailed =>
      'The purchase could not be verified. The game has not charged anything itself.';

  @override
  String get premiumScenarioUse => 'Council of Shadows';

  @override
  String get premiumScenarioUseHint =>
      'A balanced scenario preset the host unlocks for the whole room.';

  @override
  String get shareResult => 'Share result';

  @override
  String shareResultText(String winner, int days) {
    return 'A Mafia Master match ended with $winner winning after $days days. Open your room at https://saidalmafia.com';
  }

  @override
  String get playAgainWithGroup => 'New room for the group';

  @override
  String get setupWelcomeTitle => 'Welcome to Mafia Master';

  @override
  String get setupWelcomeHint =>
      'Choose your language, name and preferences once, then play.';

  @override
  String get setupPreferencesTitle => 'Preferences';

  @override
  String get setupPreferencesHint => 'You can change these later in Settings.';

  @override
  String get prefSound => 'Game sounds';

  @override
  String get prefMusic => 'Music';

  @override
  String get prefReduceMotion => 'Reduce motion';

  @override
  String get setupAdultConfirm => 'I am 16 or older';

  @override
  String get setupAdultHint =>
      'Online play, voice and public rooms are for ages 16 and up.';

  @override
  String get termsAcceptPrefix => 'I have read and agree to the ';

  @override
  String get termsAcceptLink => 'Terms and Conditions';

  @override
  String get termsAcceptSuffix => '.';

  @override
  String get privacyLinkLabel => 'Privacy policy';

  @override
  String get termsTitle => 'Terms and Conditions';

  @override
  String termsVersion(String version) {
    return 'Version $version';
  }

  @override
  String get termsBody =>
      '1. Mafia Master is a party game for entertainment. Roles and outcomes are part of the game only.\n\n2. Online play, voice and public rooms are for people aged 16 or older.\n\n3. Abuse, harassment, threats, hate speech, sexual content and sharing anyone\'s private information are prohibited. You can report or block a player from the safety tools.\n\n4. Voice is optional and the game does not record audio. Other players hear what you say, and nobody can stop someone recording with another device.\n\n5. Mafia Coins are an in-game currency for unlocking cosmetic content only, such as frames, themes and narrator styles. They have no cash value, cannot be exchanged for money and never give an advantage in play, voting or roles.\n\n6. Coins, the Quiet Pass and the Starter Bundle can be bought with money: in the Android app through Google Play Billing, and in the Android app and on the website by InstaPay or Vodafone Cash transfer at the same price. Transfers are reviewed manually within 72 hours; you upload the transfer screenshot and the sender name, and the purchase is added only after the money is confirmed. A screenshot can be used for one order only. A rejected order shows its reason; an order not reviewed within 72 hours expires.\n\n7. We may remove a room or restrict a player who breaks these terms. You can request deletion of your data from Settings.\n\n8. If these terms change in an important way, we will ask for your agreement again before you continue.';

  @override
  String get privacySummaryBody =>
      '• The game uses an anonymous identifier for online play and needs no phone number or birth date to play.\n\n• Your in-game name and avatar type are shown to the players in your room.\n\n• Voice is optional, encrypted in transit and never recorded by the game.\n\n• If you sign in with email, it is used only to recover your account.\n\n• Android shows Google AdMob ads: optional rewarded ads; automatic full-screen ads only between matches — before you enter a room (Create, Join or a rematch), when you leave a finished match, before the roles are dealt and after the result in pass-and-play, occasionally when you move between menus after several minutes without one, and an app-open ad on the launch screen — never during a match, at most 40 a day, at least 90 seconds apart, and none around your first match; and small banners on waiting screens (lobby, room list, history, vault, profile) — never during play. The Quiet Pass removes all automatic ads. Google\'s ads SDK collects IP address, interactions, diagnostics and device identifiers such as the Advertising ID.\n\n• Play purchases go through Google Play Billing; we keep the order, product and purchase token to verify them. InstaPay / Vodafone Cash transfer orders (Android app and website) record the product, amount, method, the transfer screenshot you upload and the sender name, only to verify the payment; the screenshot is stored privately and deleted 90 days after the order is reviewed, and the order record is kept for accounting.\n\n• Finished rooms are deleted periodically, and you can request deletion of your data from Settings.\n\n• Council rank and the weekly leaderboard: your level shows on your seat, and your in-game name, avatar type, equipped frame, level and weekly XP can appear on the public weekly leaderboard. You can hide yourself from the leaderboard in your profile. Match history behind them is kept 21 days.\n\nFull policy: saidalmafia.com/privacy';

  @override
  String get termsUpdatedTitle => 'Before you continue';

  @override
  String get termsUpdatedHint =>
      'Review and accept the terms once. Your profile and progress are kept.';

  @override
  String get settingsLegalTitle => 'Terms and privacy';

  @override
  String get launcherLabelPending =>
      'The icon name will update after you close the game.';

  @override
  String get documentClose => 'Back';

  @override
  String get publicRoomWaitingTitle => 'Waiting room ready';

  @override
  String get publicRoomWaitingStatus =>
      'Empty; the first player in becomes the host';

  @override
  String get onlineShareFailed =>
      'Couldn\'t open sharing or copy the link. Read the room code out to players.';

  @override
  String get shareTextCopied => 'Copied. Paste it anywhere to send it.';

  @override
  String get shareUnavailable => 'Couldn\'t open sharing. Try again.';

  @override
  String get coinsName => 'Council Coins';

  @override
  String get storeTitle => 'Store';

  @override
  String get storeTabShop => 'Shop';

  @override
  String get storeTabCollection => 'Collection';

  @override
  String get storeTabHistory => 'History';

  @override
  String get storeTabCoins => 'Buy coins';

  @override
  String storeEarnTime(int count, int matches) {
    return '$count coins, about $matches online matches';
  }

  @override
  String get storeSectionIdentity => 'Identity';

  @override
  String get storeSectionPacks => 'Room presentation';

  @override
  String get storeSectionNarrator => 'Narration styles';

  @override
  String get storeSectionBundles => 'Bundles';

  @override
  String get storePermanent => 'Permanent';

  @override
  String get storeOwned => 'Owned';

  @override
  String get storeEquipped => 'In use';

  @override
  String get storeEquip => 'Use';

  @override
  String get storeUnequip => 'Remove';

  @override
  String get storePreview => 'Preview';

  @override
  String storeBuyFor(int count) {
    return 'Buy for $count';
  }

  @override
  String storeBuyConfirmTitle(String item) {
    return 'Buy $item?';
  }

  @override
  String storeBuyConfirmBody(int count) {
    return '$count coins will be deducted. The content is cosmetic and permanent, and changes nothing in play.';
  }

  @override
  String storeNotEnough(int count) {
    return '$count more coins needed';
  }

  @override
  String storeBundleSaves(int count) {
    return 'Saves $count coins';
  }

  @override
  String get storeBundleOwnedAll => 'You own everything in it';

  @override
  String storeBundleContents(String items) {
    return 'Includes: $items';
  }

  @override
  String get storeBought => 'Added to your collection';

  @override
  String get storeFailed =>
      'That did not go through. Check your balance and try again.';

  @override
  String get storeBusy => 'Something is still in progress. Wait a second.';

  @override
  String get storeHostPackNote =>
      'When the host picks a presentation, everyone in the room sees it without buying it.';

  @override
  String get storePresentationNote =>
      'Look and sound only. It never changes rules, votes or roles.';

  @override
  String get storeEmptyCollection => 'Nothing here yet.';

  @override
  String get storeEmptyHistory => 'No activity yet.';

  @override
  String get historyMatchCompletion => 'Online match finished';

  @override
  String get historyMatchWin => 'Win';

  @override
  String historyCatalogSpend(String item) {
    return 'Bought: $item';
  }

  @override
  String historyCatalogRefund(String item) {
    return 'Refund: $item';
  }

  @override
  String historyToolSpend(String item) {
    return 'Used a tool: $item';
  }

  @override
  String get historyBotWin => 'Won against the computer';

  @override
  String get historyStoryFirstSolve => 'First solve of a case';

  @override
  String get historyAdReward => 'Video reward';

  @override
  String get historyCoinPurchase => 'Coin purchase';

  @override
  String get historyCoinPurchaseReversal => 'Coin purchase reversed';

  @override
  String get historyAdjustment => 'Adjustment';

  @override
  String get cosmeticClassic => 'Classic';

  @override
  String get cosmeticFrameGilded => 'Gilded frame';

  @override
  String get cosmeticFrameGildedDesc =>
      'An engraved gold frame with a small mask beneath your portrait, seen by every player.';

  @override
  String get cosmeticFrameCrimson => 'Crimson frame';

  @override
  String get cosmeticFrameCrimsonDesc =>
      'Dark silver with crimson enamel and a small crest below your portrait.';

  @override
  String get cosmeticFrameMoonlit => 'Moonlit frame';

  @override
  String get cosmeticFrameMoonlitDesc =>
      'Cool silver with a small crescent moon below your portrait.';

  @override
  String get cosmeticPlateNoir => 'Noir nameplate';

  @override
  String get cosmeticPlateNoirDesc =>
      'Your name on a charcoal plate in engraved silver with medallion ends.';

  @override
  String get cosmeticPlateGilded => 'Gilded nameplate';

  @override
  String get cosmeticPlateGildedDesc =>
      'Your name on a charcoal plate with a gold edge and fan-shaped ends.';

  @override
  String get cosmeticPlateEmber => 'Ember nameplate';

  @override
  String get cosmeticPlateEmberDesc =>
      'Your name on a charcoal plate edged in crimson and gold with pointed ends.';

  @override
  String get cosmeticPackManor => 'Midnight Manor';

  @override
  String get cosmeticPackManorDesc =>
      'A candlelit manor hall behind the table with light fog, a candlelight transition between public phases, and an opening and closing line with sound. Everyone in the room sees it.';

  @override
  String get cosmeticPackOldTown => 'Old Town';

  @override
  String get cosmeticPackOldTownDesc =>
      'A warm old-stone hall behind the table with drifting light, a sweeping-light transition across the table, and an opening and closing line with sound. Everyone in the room sees it.';

  @override
  String get cosmeticNarratorStoryteller => 'The Storyteller';

  @override
  String get cosmeticNarratorStorytellerDesc =>
      'A recorded storyteller voice marks every public phase with the same short line for every player. With sound off, the lines stay as text.';

  @override
  String get cosmeticBundleCouncil => 'Council bundle';

  @override
  String get cosmeticBundleCouncilDesc =>
      'Midnight Manor, Old Town and The Storyteller together.';

  @override
  String get cosmeticBundleIdentity => 'Identity bundle';

  @override
  String get cosmeticBundleIdentityDesc =>
      'All three frames and all three nameplates.';

  @override
  String get packManorIntro =>
      'The manor doors are shut. Nobody leaves before the truth does.';

  @override
  String get packManorOutro =>
      'The candles are out, and the manor keeps its secrets.';

  @override
  String get packOldTownIntro => 'The old town wakes to a new secret.';

  @override
  String get packOldTownOutro => 'The streets are quiet. The story is over.';

  @override
  String get narratorNight => 'Night falls. Everyone stays where they are.';

  @override
  String get narratorMorning => 'Morning comes, and something has changed.';

  @override
  String get narratorDiscussion => 'Now we talk. Who has a case?';

  @override
  String get narratorVoting => 'The decision belongs to the table.';

  @override
  String get narratorResult => 'The story ends, and the secrets are out.';

  @override
  String get roomPackLabel => 'Room presentation';

  @override
  String get roomNarratorLabel => 'Narrator';

  @override
  String get previewTransition => 'Play transition';

  @override
  String get previewSound => 'Play sound';

  @override
  String get previewIntro => 'Opening';

  @override
  String get previewOutro => 'Closing';

  @override
  String get previewSampleName => 'Sami';

  @override
  String get onlineRoomRefreshHint =>
      'Updates automatically. Choose a room to join.';

  @override
  String get onlineRoomsAll => 'All rooms';

  @override
  String get onlineRoomsNearlyReady => 'Need 1–2 players';

  @override
  String get onlineRoomsNoFilterMatches =>
      'No rooms need just 1–2 players right now. Browse all rooms or invite your friends.';

  @override
  String get onlineRoomVoiceOn => 'Voice enabled';

  @override
  String get onlineRoomVoiceOff => 'Voice disabled';

  @override
  String get onlineLobbyInviteHint =>
      'Share the room invite to bring your friends to this table.';

  @override
  String get onlineLobbyHostReadyHint =>
      'Your table has enough players. Start when everyone is ready.';

  @override
  String get onlineLobbyGuestReadyHint =>
      'Enough players are here. Your host will start the match.';

  @override
  String get onlineVoteSending => 'Sending your vote…';

  @override
  String get onlineVoteReceived =>
      'Vote received. Waiting for the ballot to close.';

  @override
  String get onlineVoteResolving =>
      'The ballot is closed. Waiting for the result.';

  @override
  String get onlineVoteSelectHint =>
      'Tap a player at the table, then confirm your vote.';

  @override
  String get onlineConfirmSuspicion => 'Confirm suspicion';

  @override
  String get onlineBeginVoting => 'Open voting';

  @override
  String get accountTitle => 'Sign in';

  @override
  String get accountAnonymousHint =>
      'Your purchases and progress stay with you on every phone.';

  @override
  String accountProtected(String email) {
    return 'Signed in with $email';
  }

  @override
  String get accountLink => 'Sign in';

  @override
  String get accountRecover => 'I already have an account';

  @override
  String get accountEmail => 'Email';

  @override
  String get accountSendCode => 'Send code';

  @override
  String get accountCode => 'Code from the email';

  @override
  String get accountConfirm => 'Confirm';

  @override
  String accountCodeSent(String email) {
    return 'We sent an email to $email. It holds either a 6-digit code (type it below) or a link (open it, then tap «I opened the email link»). It can take a minute; check spam if you do not see it.';
  }

  @override
  String get accountRecoverWarning =>
      'You will sign in to your account. Coins on this device without a sign-in will not move to it.';

  @override
  String get accountErrorEmail => 'That email does not look right.';

  @override
  String get accountErrorTaken =>
      'That email belongs to another account. Use «I already have an account».';

  @override
  String get accountErrorCode =>
      'The code is wrong or expired. Ask for a new one.';

  @override
  String get accountErrorRate =>
      'Too many requests. Wait a little and try again.';

  @override
  String get accountErrorUnavailable => 'Not available right now. Try later.';

  @override
  String get accountLinkOpened => 'I opened the email link';

  @override
  String get accountErrorLinkPending =>
      'The email is not confirmed yet. Open the link in the email, then tap again.';

  @override
  String get accountErrorLinkElsewhere =>
      'The link signs in the browser that opened it, not this app. Use the code from the email.';

  @override
  String get accountRecoverLinkNote =>
      'On a new device only the 6-digit code can sign this app in; the email link cannot. If your email has no code, recovery by code will work once our emails are updated.';

  @override
  String get coinPacksUnavailable =>
      'Buying coins is not available right now. Coins are still earned from online matches.';

  @override
  String get coinPacksNeedAccount =>
      'Sign in before paying so purchases and coins stay with you on every phone.';

  @override
  String coinPackCoins(int count) {
    return '$count coins';
  }

  @override
  String coinPackPrice(String amount) {
    return 'EGP $amount';
  }

  @override
  String get coinPayMethod => 'Payment method';

  @override
  String get coinPayInstapay => 'InstaPay';

  @override
  String get coinPayVodafone => 'Vodafone Cash';

  @override
  String get coinPayMethodOff => 'Not available now';

  @override
  String get coinManualNotice =>
      'Transfers are reviewed by hand, and coins are added after the transfer is confirmed';

  @override
  String get coinManualDetail =>
      'The payment page opens outside the game and may switch to your bank or wallet app. Transfer the exact amount shown, then come back and enter the transaction number. Opening or returning from the link adds no coins.';

  @override
  String coinCreateOrder(String amount) {
    return 'Confirm order: EGP $amount';
  }

  @override
  String coinOrderTitle(String reference) {
    return 'Order $reference';
  }

  @override
  String coinOrderSummary(int coins, String amount, String method) {
    return '$coins coins for EGP $amount via $method';
  }

  @override
  String coinOpenPayment(String method) {
    return 'Open $method';
  }

  @override
  String get coinOpenFailed =>
      'The browser did not open the page. Allow pop-ups for this site and try again.';

  @override
  String get coinDesktopHint =>
      'On a computer with the wallet app on your phone, open this site on the phone to complete the transfer.';

  @override
  String get coinSentTransfer => 'I sent the transfer';

  @override
  String get coinTransferReference => 'Transaction number';

  @override
  String get coinPayerHint => 'Sender name (optional)';

  @override
  String get coinClaimNote =>
      'This reports your transfer; it is not a confirmation. Nobody will ask for your PIN or a code.';

  @override
  String get coinCancelOrder => 'Cancel order';

  @override
  String get coinStatusAwaiting => 'Waiting for your transfer';

  @override
  String get coinStatusClaimed =>
      'Under review. Coins are added once the money is confirmed.';

  @override
  String coinStatusNeedsInfo(String note) {
    return 'We need details: $note';
  }

  @override
  String coinStatusPaid(int coins) {
    return '$coins coins added';
  }

  @override
  String coinStatusRejected(String note) {
    return 'Order declined: $note';
  }

  @override
  String get coinStatusCancelled => 'Order cancelled';

  @override
  String get coinStatusExpired =>
      'The order expired. If you already transferred, enter the transaction number and it will be reviewed.';

  @override
  String coinStatusRefunded(String note) {
    return 'Refunded: $note';
  }

  @override
  String get coinOrderFailed =>
      'The order was not recorded. Nothing was charged; try again.';

  @override
  String get adminCoinsTitle => 'Transfer review';

  @override
  String get adminNotAdmin => 'This account is not an admin.';

  @override
  String get adminEmpty => 'No orders waiting for review.';

  @override
  String get adminProviderTxn => 'Transaction ID in your statement';

  @override
  String get adminReceived => 'Amount received (EGP)';

  @override
  String get adminNote => 'Note to player';

  @override
  String get adminApprove => 'Received: add coins';

  @override
  String get adminNeedsInfo => 'Ask for details';

  @override
  String get adminReject => 'Decline';

  @override
  String get adminRefund => 'Money returned';

  @override
  String get adminCheckFirst =>
      'Check your bank or wallet statement yourself and match amount, method and reference before approving. If unsure, leave it under review.';

  @override
  String get adminErrorAmount =>
      'Amount does not match. Ask for details or decline.';

  @override
  String get adminErrorUsed => 'That transaction already funded another order.';

  @override
  String get adminErrorGeneric => 'Not done. Check the fields and try again.';

  @override
  String adminOrderLine(
    String reference,
    String account,
    String amount,
    String method,
    String claim,
  ) {
    return '$reference · $account · EGP $amount · $method · player ref: $claim';
  }

  @override
  String get adminFilterOpen => 'To review';

  @override
  String get adminFilterPaid => 'Paid';

  @override
  String get arrivalIdentityTitle => 'Your seat at the table';

  @override
  String get arrivalIdentityHint =>
      'Choose the name and face your friends will recognise.';

  @override
  String get arrivalWelcomeHint =>
      'A secret role. A room full of suspects. Your story starts here.';

  @override
  String get arrivalPactTitle => 'Before the first night';

  @override
  String arrivalStep(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get arrivalSaving => 'Saving your seat…';

  @override
  String get councilInvitation =>
      'Every voice has a story. Who will you believe?';

  @override
  String get witnessTableLoading => 'Opening the table…';

  @override
  String get witnessTableNoActions => 'Nobody has chosen anything at night yet';

  @override
  String witnessActionKill(String actor, String target) {
    return '$actor chose to kill $target';
  }

  @override
  String witnessActionProtect(String actor, String target) {
    return '$actor is protecting $target';
  }

  @override
  String witnessActionInvestigate(String actor, String target) {
    return '$actor checked $target';
  }

  @override
  String witnessActionSuspect(String actor, String target) {
    return '$actor suspects $target';
  }

  @override
  String get onlineDiscussionLive => 'The discussion is on';

  @override
  String get witnessEventNight => 'Night: everyone chooses in secret';

  @override
  String witnessEventOpening(String name) {
    return '$name is naming a suspect';
  }

  @override
  String get witnessEventDiscussion => 'The players still in are talking';

  @override
  String get witnessEventVoting => 'The vote is on';

  @override
  String get onlineAbandonedTitle => 'Everyone else has left';

  @override
  String get onlineAbandonedBody =>
      'There is nobody left at the table but you, so this match is over. Head home and start a new room.';

  @override
  String get nightCitizenRest => 'You are a Citizen';

  @override
  String get nightCitizenRestSupport =>
      'Nothing to do at night. Wait for the others to finish, and the day will come.';

  @override
  String readyToVote(int ready, int living) {
    return 'Ready to vote ($ready of $living)';
  }

  @override
  String readyToVoteWaiting(int ready, int living) {
    return 'Waiting for the rest ($ready of $living)';
  }

  @override
  String get settingsSectionGeneral => 'General';

  @override
  String get settingsRulesTitle => 'Match rules';

  @override
  String get settingsRulesHint =>
      'Every new match starts from these, and you can still change them before one.';

  @override
  String get settingsSectionMore => 'Help & privacy';

  @override
  String get onlineRoomSettingsHint =>
      'Every change reaches everyone in the room right away.';

  @override
  String get vaultTitle => 'The Black Market';

  @override
  String get vaultSubtitle => 'Your signature. Your council atmosphere.';

  @override
  String get storeFrames => 'Avatar frames';

  @override
  String get storeNameplates => 'Nameplates';

  @override
  String get storeBrowseNext => 'More products';

  @override
  String get storeBrowsePrevious => 'Previous products';

  @override
  String get cosmeticPackArchive => 'Moonlit Archive';

  @override
  String get cosmeticPackArchiveDesc =>
      'A moonlit archive behind the table in quiet silver, a moonlight transition between public phases, and an opening and closing line with sound. Everyone in the room sees it.';

  @override
  String get cosmeticNarratorKeeper => 'Secret Keeper';

  @override
  String get cosmeticNarratorKeeperDesc =>
      'A solemn recorded keeper voice marks each public phase in an archival style, the same for every player.';

  @override
  String get cosmeticNarratorNoir => 'Noir Narrator';

  @override
  String get cosmeticNarratorNoirDesc =>
      'A terse recorded noir voice marks each public phase, the same for every player.';

  @override
  String get cosmeticBundleNocturne => 'Nocturne Collection';

  @override
  String get cosmeticBundleNocturneDesc =>
      'Moonlit Archive, the Moonlit frame, the Noir nameplate and the Secret Keeper together.';

  @override
  String get packArchiveIntro => 'The archive opens its doors under the moon.';

  @override
  String get packArchiveOutro =>
      'The moonlight withdraws, and the files return to their shelves.';

  @override
  String get narratorKeeperNight => 'The ledger closes on the night\'s page.';

  @override
  String get narratorKeeperMorning => 'The day\'s page is open.';

  @override
  String get narratorKeeperDiscussion =>
      'Every word carries weight. Choose yours carefully.';

  @override
  String get narratorKeeperVoting => 'The council records its decision.';

  @override
  String get narratorKeeperResult =>
      'The ledger is closed; the story joins the archive.';

  @override
  String get narratorNoirNight => 'The city sleeps. The streets are empty.';

  @override
  String get narratorNoirMorning =>
      'Morning. Everyone is looking for the truth.';

  @override
  String get narratorNoirDiscussion =>
      'Everyone has a story. Who is telling the truth?';

  @override
  String get narratorNoirVoting => 'Decision time. Every vote has a price.';

  @override
  String get narratorNoirResult => 'Case closed.';

  @override
  String get storeAboutCoins => 'About coins';

  @override
  String get storeInside => 'What\'s inside';

  @override
  String storeBalance(int count) {
    return 'Your balance: $count coins';
  }

  @override
  String get storeRoomArtNote =>
      'The scene shows faintly behind the table in public phases only, never at night.';

  @override
  String get profileAddressLabel => 'Address me as';

  @override
  String get profileAddressHint =>
      'Arabic speaks to men and women differently, so roles and messages are written this way.';

  @override
  String onlinePlayingAs(String name) {
    return 'Playing as $name';
  }

  @override
  String get onlineNoPublicRoomsHint =>
      'Create a room and send your friends the code, or refresh in a moment.';

  @override
  String get lobbyInviteFriends => 'Invite friends';

  @override
  String get adStepsTitle => 'Optional bonus: up to 2 ads';

  @override
  String adStepsDisclosure(int total) {
    return 'Each ad you finish is verified and adds its coins; stopping after the first keeps it. Both ads together add +$total. Your match reward stays yours either way.';
  }

  @override
  String adStepAction(int step, int amount) {
    return 'Ad $step of 2 · +$amount';
  }

  @override
  String adStepDone(int step, int amount) {
    return 'Ad $step of 2 · +$amount added';
  }

  @override
  String adStepsComplete(int total) {
    return '+$total bonus coins added for this match.';
  }

  @override
  String get adRewardCheckAgain => 'Check again';

  @override
  String get adRewardNotConsented =>
      'Ads need your consent first. You can change it in Settings, under “Ad privacy choices”.';

  @override
  String get storeTabRewards => 'Rewards';

  @override
  String get dailyTitle => 'Daily rewards';

  @override
  String get dailyResetNote => 'A new day starts at 00:00 UTC.';

  @override
  String get dailyCofferTitle => 'Daily coffer';

  @override
  String dailyCofferBody(int amount) {
    return 'Free once a day: +$amount Council Coins.';
  }

  @override
  String dailyCofferClaim(int amount) {
    return 'Open · +$amount';
  }

  @override
  String get dailyCofferClaimed => 'Opened today. Come back tomorrow.';

  @override
  String dailyCofferGranted(int amount) {
    return '+$amount added to your coins.';
  }

  @override
  String dailyWeekBonusGranted(int amount) {
    return 'Seventh day! +$amount bonus.';
  }

  @override
  String get dailyWheelTitle => 'Free wheel';

  @override
  String get dailyWheelBody =>
      'One free spin each day. It costs nothing and has no cash value.';

  @override
  String get dailyWheelSpin => 'Spin free';

  @override
  String dailyWheelResult(int amount) {
    return 'The wheel landed on +$amount.';
  }

  @override
  String dailyWheelDone(int amount) {
    return 'Today\'s spin: +$amount. Next spin tomorrow.';
  }

  @override
  String get dailyWheelOdds => 'Exact odds';

  @override
  String dailyWheelOddsRow(int coins) {
    return '+$coins coins';
  }

  @override
  String dailyWheelPercent(String percent) {
    return '$percent%';
  }

  @override
  String get dailyWeekTitle => 'Seven-day card';

  @override
  String dailyWeekBody(int progress, int bonus) {
    return '$progress of 7 opened. Every seventh day you open adds +$bonus. A missed day resets nothing.';
  }

  @override
  String get dailyAdTitle => 'Daily ad (optional)';

  @override
  String dailyAdBody(int amount) {
    return 'One optional ad per day for exactly +$amount coins.';
  }

  @override
  String dailyAdAction(int amount) {
    return 'Watch · +$amount';
  }

  @override
  String get dailyAdDone => 'Today\'s ad reward is collected.';

  @override
  String get dailyAdInMatch => 'Available outside a match.';

  @override
  String get dailyFailed => 'Couldn\'t reach the vault. Try again.';

  @override
  String get dailyDayChanged => 'A new day started. Refreshed.';

  @override
  String get historyAdStep => 'Bonus ad';

  @override
  String get historyDailyCoffer => 'Daily coffer';

  @override
  String get historyDailyWheel => 'Free wheel';

  @override
  String get historyDailyWeek => 'Seventh-day bonus';

  @override
  String get historyDailyAd => 'Daily ad';

  @override
  String get historyPlayCoins => 'Coins bought on Google Play';

  @override
  String get historyPlayReversal => 'Google Play refund';

  @override
  String get storeTabPlay => 'Coins & pass';

  @override
  String get quietPassTitle => 'Quiet Pass';

  @override
  String get quietPassBody =>
      'Permanent. Removes every automatic ad: the app-open ad, the ads before and after matches and between menus, and the waiting-room banners. Optional reward ads stay available if you want them. No gameplay advantage.';

  @override
  String get quietPassOwned => 'Quiet Pass active';

  @override
  String playPackTitle(int coins) {
    return '$coins Council Coins';
  }

  @override
  String playBuy(String price) {
    return 'Buy · $price';
  }

  @override
  String get playUnavailable =>
      'Purchases aren\'t available on this device right now.';

  @override
  String get playPending =>
      'Payment pending. It is added when Google confirms it.';

  @override
  String get playVerified => 'Purchase confirmed.';

  @override
  String get playFailed => 'The purchase was not completed.';

  @override
  String get playAccountMismatch => 'This purchase belongs to another account.';

  @override
  String get playNeedsProtection =>
      'Sign in before buying so your purchases and progress stay with you on every phone.';

  @override
  String get playRestore => 'Restore purchases';

  @override
  String get playCoinsNote =>
      'Council Coins buy cosmetics only. They have no cash value and give no advantage.';

  @override
  String get playRefundRule =>
      'If a coin pack is refunded, its unspent coins are removed. Coins already spent become an amount your next coin pack pays first; earned coins and owned items are never taken.';

  @override
  String playDebtNotice(int coins) {
    return 'An earlier refund is still open: your next $coins purchased coins settle it first.';
  }

  @override
  String get quietPassRefundRule =>
      'If the pass is refunded, it is removed; your coins and items stay.';

  @override
  String get storeTabCouncil => 'Council';

  @override
  String get councilRankTitle => 'Your Council rank';

  @override
  String councilLevel(int level) {
    return 'Level $level';
  }

  @override
  String councilXpProgress(int xp, int next) {
    return '$xp / $next XP';
  }

  @override
  String councilXpTotal(int xp) {
    return '$xp XP';
  }

  @override
  String get councilMaxLevel => 'The top of the Council';

  @override
  String councilNextLevel(int coins) {
    return 'Next level: +$coins';
  }

  @override
  String councilWeekXp(int xp) {
    return '$xp XP this week';
  }

  @override
  String get councilHowXp =>
      'Every finished online match earns XP — a win earns more.';

  @override
  String get councilFailed => 'Couldn\'t reach the Council. Try again.';

  @override
  String get councilAttention => 'Something is waiting for you in the vault';

  @override
  String get contractsTitle => 'Today\'s contracts';

  @override
  String get contractsReset => 'Renews at 00:00 UTC';

  @override
  String get contractFinishOne => 'Finish a match';

  @override
  String contractFinishMany(int count) {
    return 'Finish $count matches';
  }

  @override
  String get contractTown => 'Finish a match on the town side';

  @override
  String get contractMafia => 'Finish a match on the mafia side';

  @override
  String get contractWinOne => 'Win a match';

  @override
  String contractWinMany(int count) {
    return 'Win $count matches';
  }

  @override
  String get contractHost => 'Host a match to the end';

  @override
  String get contractReunion => 'Play again with someone you\'ve played with';

  @override
  String contractProgress(int done, int target) {
    return '$done/$target';
  }

  @override
  String contractClaim(int coins) {
    return 'Claim +$coins';
  }

  @override
  String get contractClaimed => 'Claimed';

  @override
  String contractsBonus(int coins) {
    return 'Complete all three: +$coins';
  }

  @override
  String get contractsBonusDone => 'All three done';

  @override
  String contractBonusGranted(int coins) {
    return 'All three! +$coins bonus.';
  }

  @override
  String get contractIncomplete => 'Not yet — finish the match first.';

  @override
  String get weeklyTitle => 'This week\'s contract';

  @override
  String weeklyBody(int target) {
    return 'Finish $target online matches this week';
  }

  @override
  String weeklyReward(int coins, int xp) {
    return '+$coins coins and $xp XP';
  }

  @override
  String weeklyRewardCoins(int coins) {
    return '+$coins coins';
  }

  @override
  String get weeklyReset => 'Renews Monday 00:00 UTC';

  @override
  String get leaderboardTitle => 'Top this week';

  @override
  String get leaderboardOpen => 'This week\'s board';

  @override
  String leaderboardYou(int position) {
    return 'Your position: $position';
  }

  @override
  String get leaderboardNone => 'Play a match to enter the board';

  @override
  String get leaderboardEmpty => 'Nobody has earned XP this week yet.';

  @override
  String get leaderboardHidden =>
      'You\'re hidden from the board; only you see your position.';

  @override
  String get leaderboardVisibleLabel => 'Show me on the leaderboard';

  @override
  String get leaderboardVisibleBody =>
      'Your name, look and rank appear on the weekly board. Nothing about your matches is shown.';

  @override
  String get inviteTitle => 'Invite a friend';

  @override
  String inviteBody(int inviter, int invitee) {
    return '1. Send your code or room link to a friend who just installed the game (within 7 days).\n2. They open the link, or type the code under «Have an invite code?» in the Council.\n3. When they finish their first online match: you +$inviter, they +$invitee.';
  }

  @override
  String get inviteCopy => 'Copy code';

  @override
  String get inviteCopied => 'Code copied';

  @override
  String get inviteShare => 'Share';

  @override
  String inviteShareText(String code) {
    return 'Join me in Mafia Master! Use my invite code $code in the Council tab of the vault.';
  }

  @override
  String inviteCounters(int rewarded, int cap, int pending) {
    return 'Rewarded: $rewarded/$cap · Waiting: $pending';
  }

  @override
  String get inviteHaveCode => 'Have an invite code?';

  @override
  String get inviteField => 'Invite code';

  @override
  String get inviteRedeem => 'Use code';

  @override
  String get inviteRedeemed =>
      'Invite saved. Finish a match to unlock both rewards.';

  @override
  String get inviteRewarded => 'Invite reward received.';

  @override
  String inviteSettledNoCoinsNotice(String name) {
    return '$name completed the invite conditions — it counts toward your invite progress.';
  }

  @override
  String get inviteNotFound => 'That code doesn\'t exist.';

  @override
  String get inviteSelf => 'You can\'t use your own code.';

  @override
  String get inviteExpired =>
      'Invite codes are for new accounts, within 7 days.';

  @override
  String get inviteNotNew => 'Invite codes work before your first match.';

  @override
  String get inviteAlready => 'You\'ve already used an invite code.';

  @override
  String get inviteLoop =>
      'You invited this player — you can\'t use their code.';

  @override
  String get inviteLimit => 'This code has reached its limit.';

  @override
  String get inviteRateLimit => 'Too many tries. Try again tomorrow.';

  @override
  String resultContractToast(String name, int coins) {
    return 'Contract complete: $name +$coins';
  }

  @override
  String resultWeeklyToast(int coins) {
    return 'Weekly contract complete: +$coins';
  }

  @override
  String resultXpGained(int xp) {
    return '+$xp XP';
  }

  @override
  String get resultClaimHint => 'Claim them in the vault\'s Council tab.';

  @override
  String levelUpTitle(String title) {
    return 'You rose to $title';
  }

  @override
  String levelUpBody(int level, int coins) {
    return 'Level $level · +$coins coins';
  }

  @override
  String get rankTier1 => 'Newcomer';

  @override
  String get rankTier2 => 'Informant';

  @override
  String get rankTier3 => 'Night Watch';

  @override
  String get rankTier4 => 'Investigator';

  @override
  String get rankTier5 => 'Notable';

  @override
  String get rankTier6 => 'Councillor';

  @override
  String get rankTier7 => 'Capo';

  @override
  String get rankTier8 => 'Consigliere';

  @override
  String get rankTier9 => 'Council Elder';

  @override
  String get rankTier10 => 'Godfather';

  @override
  String rankSemantics(String title, int level) {
    return '$title, level $level';
  }

  @override
  String get bundleTitle => 'Starter Bundle';

  @override
  String bundleBody(int coins) {
    return '$coins coins + the Council Seal frame, sold nowhere else. Once per account.';
  }

  @override
  String get bundleOwned => 'You own the Starter Bundle';

  @override
  String get bundleRefundRule =>
      'If it is refunded, its coins are settled like a coin pack and the Council Seal frame is removed.';

  @override
  String get bundleAlreadyOwned =>
      'This account already has the Starter Bundle; the extra purchase is refunded by Google Play.';

  @override
  String get cosmeticFrameSeal => 'Council Seal';

  @override
  String get cosmeticFrameSealDesc =>
      'A wax-red seal ring with eight gold studs — the Starter Bundle\'s own frame.';

  @override
  String get cosmeticFrameInvite => 'Companions Frame';

  @override
  String get cosmeticFrameInviteDesc =>
      'An exclusive frame earned when ten friends complete your invite conditions.';

  @override
  String get coinPayStep =>
      'Choose a pack, then tap a payment method: its page opens. Come back here with the transfer reference.';

  @override
  String coinPayWith(String method) {
    return 'Pay with $method';
  }

  @override
  String get webPassTitle => 'Quiet Pass for the Android app';

  @override
  String get webPassBody =>
      'The website shows no ads. The pass removes every automatic ad in the Android app (app-open, after-match and banners) on this same linked account. Optional reward ads stay available.';

  @override
  String get webPassOwned => 'Quiet Pass active on this account';

  @override
  String coinOrderPassSummary(String price, String method) {
    return 'Quiet Pass · EGP $price · $method';
  }

  @override
  String get awardsTitle => 'Match awards';

  @override
  String get awardMvp => 'MVP';

  @override
  String get awardSharpEye => 'Sharp Eye';

  @override
  String get awardSurvivor => 'Survivor';

  @override
  String get awardSilverTongue => 'Silver Tongue';

  @override
  String get awardLifesaver => 'Lifesaver';

  @override
  String get awardPerfectCrime => 'Perfect Crime';

  @override
  String get awardFirstBlood => 'First Blood';

  @override
  String get awardMvpBody => 'The winning side\'s standout';

  @override
  String get awardSharpEyeBody => 'Most votes on the Mafia';

  @override
  String get awardSurvivorBody => 'Still standing at the end';

  @override
  String get awardSilverTongueBody => 'Brought the table along';

  @override
  String get awardLifesaverBody => 'The Doctor\'s save held';

  @override
  String get awardPerfectCrimeBody => 'The Mafia won untouched';

  @override
  String get awardFirstBloodBody => 'First vote that caught the Mafia';

  @override
  String awardsYouEarned(int coins) {
    return 'Your awards: +$coins coins';
  }

  @override
  String get awardsLoading => 'Counting the awards';

  @override
  String get reactionsLabel => 'Reactions';

  @override
  String get reactionLaugh => 'Laugh';

  @override
  String get reactionShock => 'Shock';

  @override
  String get reactionSuspicious => 'Suspicious';

  @override
  String get reactionApplause => 'Applause';

  @override
  String get reactionRose => 'Rose';

  @override
  String get reactionSkull => 'Skull';

  @override
  String get reactionCoffee => 'Coffee';

  @override
  String get reactionCrown => 'Crown';

  @override
  String reactionFrom(String name, String reaction) {
    return '$name: $reaction';
  }

  @override
  String reactionCount(int count) {
    return '×$count';
  }

  @override
  String get cofferStripReady => 'Today\'s coffer is ready';

  @override
  String get cofferStripBody => 'Claim it right here.';

  @override
  String get cofferStripClaim => 'Claim';

  @override
  String cofferStripGot(int amount) {
    return '+$amount added to your vault';
  }

  @override
  String get cofferStripSpin => 'Spin the wheel';

  @override
  String get cofferStripLater => 'Later';

  @override
  String get welcomeBackTitle => 'We missed you';

  @override
  String get welcomeBackBody => 'Your daily coffer is waiting in the vault.';

  @override
  String get welcomeBackBodyPlain => 'The table is ready when you are.';

  @override
  String get welcomeBackOpen => 'Open the vault';

  @override
  String get welcomeBackDismiss => 'Later';

  @override
  String get founderBadge => 'Founder';

  @override
  String get founderBadgeBody => 'One of the council\'s first players';

  @override
  String shareCardAwards(String awards) {
    return 'Awards: $awards';
  }

  @override
  String get adBannerLabel => 'Advertisement';

  @override
  String get adExtrasTitle => 'Optional extras';

  @override
  String get adExtrasBody =>
      'Each is one optional ad, once a day. Nothing here affects play.';

  @override
  String get adExtraSpinTitle => 'Second spin';

  @override
  String get adExtraSpinBody =>
      'After today\'s free spin: one more, same odds, drawn by the server.';

  @override
  String adExtraSpinOdds(String odds) {
    return 'Odds: $odds';
  }

  @override
  String get adExtraSpinAction => 'Watch · spin again';

  @override
  String get adExtraSpinNotReady => 'Spin today\'s free wheel first.';

  @override
  String adExtraSpinResult(int amount) {
    return 'Second spin: +$amount coins.';
  }

  @override
  String get adExtraCofferTitle => 'Double today\'s coffer';

  @override
  String adExtraCofferAction(int amount) {
    return 'Watch · +$amount';
  }

  @override
  String get adExtraCofferNotReady => 'Open today\'s coffer first.';

  @override
  String adExtraCofferDone(int amount) {
    return 'Coffer doubled: +$amount';
  }

  @override
  String get adExtraSwapTitle => 'Swap a contract';

  @override
  String get adExtraSwapBody =>
      'Replace one of today\'s unclaimed contracts with another.';

  @override
  String get adExtraSwapAction => 'Choose · watch';

  @override
  String get adExtraSwapPick => 'Which contract to swap?';

  @override
  String adExtraSwapSlot(int number) {
    return 'Contract $number';
  }

  @override
  String get adExtraSwapDone => 'Contract swapped';

  @override
  String get adExtraNoneLeft => 'Nothing to swap today.';

  @override
  String get adExtraUsed => 'Used today';

  @override
  String get adPreparing => 'Getting the ad ready…';

  @override
  String get adRewardVerifying => 'Confirming your reward…';

  @override
  String get adRewardLateCheck => 'On its way · check again';

  @override
  String get wheelAgainAd => 'Spin again? Watch an ad';

  @override
  String cofferDoubleAd(int amount) {
    return 'Double today\'s coffer? Watch an ad · +$amount';
  }

  @override
  String dailyAdMore(int amount) {
    return 'Want +$amount more? Watch an ad';
  }

  @override
  String get contractSwapAd => 'Contract not for you? Swap it with an ad';

  @override
  String get vaultOneTime => 'One time only';

  @override
  String get vaultBestValue => 'Best value';

  @override
  String get vaultMostCoins => 'Most coins';

  @override
  String get coinPickPackFirst =>
      'Pick a pack above first, then how you\'ll pay.';

  @override
  String get adDoubleTitle => 'Optional bonus: double or triple this match';

  @override
  String adDoubleAction(int total) {
    return 'Watch an ad · double to $total';
  }

  @override
  String adTripleAction(int total) {
    return 'Another ad · triple to $total';
  }

  @override
  String adDoubleDone(int total) {
    return 'Doubled · $total coins';
  }

  @override
  String adTripleDone(int total) {
    return 'Tripled · $total coins';
  }

  @override
  String adTripleComplete(int total) {
    return 'This match now pays $total coins.';
  }

  @override
  String adDoubleDisclosure(int base, int doubled, int tripled) {
    return 'This match paid $base. One verified ad makes it $doubled; a second makes it $tripled. Stopping after the first keeps the double. Your match reward stays yours either way.';
  }

  @override
  String payWithGoogle(String price) {
    return 'Pay with Google · $price';
  }

  @override
  String get pay2TabTransfer => 'InstaPay / Vodafone Cash';

  @override
  String get pay2AlreadyOwned => 'This account already has it.';

  @override
  String get pay2TooMany =>
      'You have two orders waiting for review. A new one opens when one is reviewed.';

  @override
  String get pay2Duplicate =>
      'This screenshot was already used for an order. Upload the screenshot of this transfer.';

  @override
  String get pay2ProofRequired =>
      'The transfer screenshot and the sender name are both required.';

  @override
  String get pay2StepChoose => 'Choose the item and how to pay';

  @override
  String get pay2StepPayHint =>
      'Tapping a method opens it outside the game. Send the exact amount, then come back here.';

  @override
  String pay2StepPay(String amount, String method) {
    return 'Send exactly EGP $amount with $method';
  }

  @override
  String get pay2StepProof => 'Come back and upload the transfer screenshot';

  @override
  String get pay2PickImage => 'Choose the transfer screenshot';

  @override
  String get pay2ImageChosen => 'Screenshot ready · change';

  @override
  String get pay2ImageFailed =>
      'That image could not be read. Try another screenshot.';

  @override
  String pay2SenderName(String method) {
    return 'Sender name exactly as shown in $method';
  }

  @override
  String get pay2Submit => 'Send for review';

  @override
  String get pay2Sent =>
      'Sent. We review it by hand; coins are added once the money is confirmed.';

  @override
  String pay2OrderSummary(String product, String amount, String method) {
    return '$product · EGP $amount · $method';
  }

  @override
  String get pay2StatusAwaiting => 'Waiting for your transfer screenshot';

  @override
  String get pay2StatusPending => 'Under review';

  @override
  String get pay2StatusApproved => 'Approved';

  @override
  String get pay2StatusExpired =>
      'Expired: not reviewed within 72 hours. If you paid, contact support with the order number.';

  @override
  String get pay2OrdersTitle => 'Your orders';

  @override
  String get pay2ReviewDetail =>
      'Same price as Google Play. Orders are reviewed by hand within 72 hours; a rejected order shows the reason here.';

  @override
  String get pay2ProofPrivacy =>
      'The screenshot and sender name are stored privately, only to verify the order, and the screenshot is deleted 90 days after review. Nobody will ask for a PIN or code.';

  @override
  String get adminPaymentsTitle => 'Payment orders';

  @override
  String get adminSignInHint =>
      'Sign in with the admin email. The email holds a one-time code or a link; opening the link in this browser signs this page in.';

  @override
  String adminSignedInAs(String email) {
    return 'Signed in as $email';
  }

  @override
  String get adminWebOnly => 'The admin page is available on the website only.';

  @override
  String get adminFilterPending => 'Pending';

  @override
  String get adminFilterApproved => 'Approved';

  @override
  String get adminFilterRejected => 'Rejected';

  @override
  String get adminFilterExpired => 'Expired';

  @override
  String get adminTransactionRef =>
      'Transaction reference from the payment app';

  @override
  String get adminRejectReason => 'Reason (shown to the player)';

  @override
  String get adminReasonRequired => 'Write a reason first.';

  @override
  String get adminProofGone => 'Screenshot deleted (retention)';

  @override
  String get adminApproveShort => 'Approve';

  @override
  String get adminRejectShort => 'Reject';

  @override
  String get adminRefundShort => 'Refund';

  @override
  String adminOrderMeta(String product, String amount, String method) {
    return '$product · EGP $amount · $method';
  }

  @override
  String adminSender(String name) {
    return 'Sender: $name';
  }

  @override
  String adminPlayer(String name) {
    return 'Player: $name';
  }

  @override
  String get adminErrorOwned =>
      'The player already owns this. Reject and return the money.';

  @override
  String get adminErrorProof => 'This order has no screenshot.';

  @override
  String get bondDossiersTitle => 'The Four Dossiers';

  @override
  String get bondDossiersHint => 'They remember. You are in it.';

  @override
  String bondCaseCount(int count) {
    return 'Cases $count';
  }

  @override
  String bondVictoryCount(int count) {
    return 'Victories $count';
  }

  @override
  String bondWitnessCount(int count) {
    return 'Witnesses $count';
  }

  @override
  String bondPersonalCount(int count) {
    return 'Personal $count';
  }

  @override
  String get bondLockedLine =>
      'Finish a case with this character at the table.';

  @override
  String get bondMafiaTier1 =>
      'I remember this table. It knew when to keep quiet.';

  @override
  String get bondMafiaTier2 =>
      'A clean story needs fewer words than a nervous one.';

  @override
  String get bondMafiaTier3 =>
      'You have learned that patience can look like innocence.';

  @override
  String get bondMafiaTier4 =>
      'The room changes when you enter. That is influence.';

  @override
  String get bondDoctorTier1 => 'Not every rescue is seen. It still counts.';

  @override
  String get bondDoctorTier2 =>
      'You are beginning to hear danger before it knocks.';

  @override
  String get bondDoctorTier3 =>
      'Saving the right moment matters more than saving face.';

  @override
  String get bondDoctorTier4 =>
      'The table breathes easier when you keep watch.';

  @override
  String get bondDetectiveTier1 =>
      'One case is enough to teach the value of doubt.';

  @override
  String get bondDetectiveTier2 =>
      'A changed story leaves a clearer print than a loud one.';

  @override
  String get bondDetectiveTier3 =>
      'You notice the pause before the answer now.';

  @override
  String get bondDetectiveTier4 =>
      'Nothing escapes you except what has not happened yet.';

  @override
  String get bondCitizenTier1 =>
      'A town survives because somebody keeps listening.';

  @override
  String get bondCitizenTier2 =>
      'You have learned when the simple question is strongest.';

  @override
  String get bondCitizenTier3 =>
      'The table follows facts when you hold your ground.';

  @override
  String get bondCitizenTier4 =>
      'You are the memory of every room you leave behind.';

  @override
  String get bondHomeMafia =>
      'The Mafia remembers a victory nobody could stop.';

  @override
  String get bondHomeDoctor =>
      'The Doctor remembers the night everyone came home.';

  @override
  String get bondHomeDetective =>
      'The Detective has kept your files. It has been a while.';

  @override
  String get bondHomeCitizen =>
      'The Citizen is waiting for the table to gather again.';

  @override
  String get bondMomentMafia =>
      'The Mafia closes this file with a quiet smile.';

  @override
  String get bondMomentDoctor => 'The Doctor counts who remained standing.';

  @override
  String get bondMomentDetective =>
      'The Detective writes the last fact in the margin.';

  @override
  String get bondMomentCitizen =>
      'The Citizen keeps this case for the next gathering.';

  @override
  String get bondTitleMafia => 'Keeper of the Quiet Room';

  @override
  String get bondTitleDoctor => 'Guardian of the Last Lamp';

  @override
  String get bondTitleDetective => 'Reader of the Unsaid';

  @override
  String get bondTitleCitizen => 'Memory of the Table';

  @override
  String get bondScreenSubtitle => 'They remember. You are in it.';

  @override
  String get characterPrevious => 'Previous character';

  @override
  String get characterNext => 'Next character';

  @override
  String bondSealedLetter(int count) {
    return 'Sealed letter · opens in $count cases';
  }

  @override
  String get bondLettersTitle => 'Letters to you';

  @override
  String get bondOpenAll => 'All dossiers';

  @override
  String bondNewLetter(String name) {
    return 'A new letter from $name';
  }

  @override
  String get bondStrangerLine => 'You have not sat at this table yet.';

  @override
  String get warmupTitle => 'Setting the table…';

  @override
  String get warmupOnce => 'Just this once. Instant from now on.';

  @override
  String get rematchHost => 'Another round, same table';

  @override
  String get rematchJoin => 'The host opened the next round · Join';

  @override
  String get rematchWaiting => 'Waiting for the host to open the next round…';

  @override
  String get friendsTitle => 'Friends';

  @override
  String friendsTitleWithOnline(int count) {
    return 'Friends · $count at a table now';
  }

  @override
  String friendsInvitedYou(String name) {
    return '$name invited you · Join';
  }

  @override
  String get friendsInvites => 'Invites for you';

  @override
  String get friendsJoin => 'Join';

  @override
  String get friendsRequests => 'Friend requests';

  @override
  String get friendsWantsYou => 'Wants to be friends';

  @override
  String get friendsDecline => 'Decline';

  @override
  String get friendsAccept => 'Accept';

  @override
  String get friendsYours => 'Your friends';

  @override
  String get friendsNone =>
      'None yet. People you play online with appear below.';

  @override
  String friendsInLobby(int count) {
    return 'In a room · $count at the table';
  }

  @override
  String get friendsPlaying => 'In a match now';

  @override
  String get friendsAway => 'Not around';

  @override
  String get friendsInvited => 'Invited';

  @override
  String get friendsInvite => 'Invite';

  @override
  String get friendsRecent => 'Played with lately';

  @override
  String friendsMatchesTogether(int count) {
    return '$count matches together';
  }

  @override
  String get friendsPending => 'Waiting for reply';

  @override
  String get friendsAdd => 'Add';

  @override
  String get friendsInviteToRoom => 'Invite friends';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Password';

  @override
  String get authPasswordAgain => 'Password again';

  @override
  String get authNewPassword => 'New password';

  @override
  String get authPasswordRule => 'At least 8 characters';

  @override
  String get authShow => 'Show';

  @override
  String get authHide => 'Hide';

  @override
  String get authCode => 'Code';

  @override
  String get authGoogle => 'Continue with Google';

  @override
  String get authGoogleContinue => 'Finish in the browser, then come back.';

  @override
  String get authGoogleTaken =>
      'That Google account already belongs to another player. Signing in to it leaves the guest profile on this device.';

  @override
  String get authGoogleUseExisting => 'Sign in with that Google account';

  @override
  String get authGoogleKeepGuest => 'Stay a guest, keep my coins and items';

  @override
  String get authGuestTitle => 'Sign in';

  @override
  String get authGuestBody =>
      'Your purchases and progress stay with you on every phone.';

  @override
  String get authCreate => 'Continue with email';

  @override
  String get authCreateBody =>
      'Everything you have now moves into the account as it is.';

  @override
  String get authHaveAccount => 'I have an account · Sign in';

  @override
  String get authSendCode => 'Send code';

  @override
  String get authVerifyTitle => 'Confirm your email';

  @override
  String authVerifyBody(String email) {
    return 'We sent a 6-digit code to $email. Type it here or open the link in the email.';
  }

  @override
  String get authVerify => 'Confirm';

  @override
  String get authResend => 'Send the code again';

  @override
  String authResendIn(int seconds) {
    return 'Send again in ${seconds}s';
  }

  @override
  String get authResent => 'Sent again.';

  @override
  String get authWelcome => 'Welcome. Your account is ready.';

  @override
  String get authSignIn => 'Sign in';

  @override
  String get authSignInBody =>
      'You will be in your account; this device\'s guest progress does not move to it.';

  @override
  String get authRemember => 'Remember me';

  @override
  String get authForgot => 'Forgot password?';

  @override
  String get authForgotBody =>
      'Enter your account email and we\'ll send a code to set a new password.';

  @override
  String get authResetTitle => 'New password';

  @override
  String get authResetSave => 'Save';

  @override
  String get authPasswordChanged => 'Password changed.';

  @override
  String get authChangePassword => 'Change password';

  @override
  String get authSetPassword => 'Set a password';

  @override
  String get authSignOut => 'Sign out';

  @override
  String get authVerified => 'Email confirmed';

  @override
  String get authViaGoogle => 'Google';

  @override
  String get authViaPassword => 'Password';

  @override
  String get authSafe =>
      'Your account is saved. On a new phone, sign in and everything comes back.';

  @override
  String get authWeakPassword => 'The password needs at least 8 characters.';

  @override
  String get authWrongPassword => 'Email or password is not right.';

  @override
  String get authNotConfirmed =>
      'That email isn\'t confirmed yet. Check the code we sent.';

  @override
  String get authSamePassword => 'That is the same password as before.';

  @override
  String get authMismatch => 'The two passwords don\'t match.';

  @override
  String get authProviderOff => 'That way in isn\'t available right now.';

  @override
  String get authAccount => 'Account';

  @override
  String get authGuestBadge => 'Guest';

  @override
  String get authManage => 'Manage';

  @override
  String get profileStatMatches => 'Matches';

  @override
  String get profileStatOnline => 'Online';

  @override
  String get profileStatLetters => 'Character letters';

  @override
  String get casebookTitle => 'The Casebook';

  @override
  String get casebookTonight => 'Tonight';

  @override
  String get casebookSeason => 'Season';

  @override
  String get casebookLegacy => 'Legacy';

  @override
  String casebookDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days left in the season',
      one: '1 day left in the season',
      zero: 'The season closes today',
    );
    return '$_temp0';
  }

  @override
  String get casebookWeekly => 'Case of the week';

  @override
  String get casebookBonus => 'Close all three for more';

  @override
  String get casebookBonusTaken => 'Every case closed today';

  @override
  String casebookFrom(String name) {
    return 'From the $name';
  }

  @override
  String get casebookClaim => 'Take it';

  @override
  String get casebookClaimed => 'Closed';

  @override
  String get casebookClaimError => 'That didn\'t go through. Try again';

  @override
  String casebookLevel(int n) {
    return 'Level $n';
  }

  @override
  String casebookXp(int xp, int next) {
    return '$xp / $next';
  }

  @override
  String casebookXpGain(int n) {
    return '+$n XP';
  }

  @override
  String get casebookSeasonDone => 'Season complete';

  @override
  String get casebookTitleReward => 'New title';

  @override
  String get casebookItemReward => 'New cosmetic';

  @override
  String casebookRank(int n) {
    return 'Council rank $n';
  }

  @override
  String get casebookAchievements => 'Achievements';

  @override
  String casebookReady(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rewards to take',
      one: '1 reward to take',
    );
    return '$_temp0';
  }

  @override
  String get casebookFailed => 'The casebook can\'t open right now';

  @override
  String get casebookRetry => 'Try again';

  @override
  String get casebookResult => 'Your casebook moved · open it';

  @override
  String caseFinish(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Finish $n online matches',
      one: 'Finish an online match',
    );
    return '$_temp0';
  }

  @override
  String caseWin(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Win $n matches',
      one: 'Win a match',
    );
    return '$_temp0';
  }

  @override
  String caseHost(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Host $n tables to the end',
      one: 'Host a table to the end',
    );
    return '$_temp0';
  }

  @override
  String caseReunion(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Play again with $n people you\'ve sat with',
      one: 'Play again with someone you\'ve sat with',
    );
    return '$_temp0';
  }

  @override
  String casePublic(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Sit at $n public tables',
      one: 'Sit at a public table',
    );
    return '$_temp0';
  }

  @override
  String caseInvite(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Bring $n friends to play',
      one: 'Bring a friend to play',
    );
    return '$_temp0';
  }

  @override
  String caseStreak(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Play $n days in a row',
      one: 'Play today',
    );
    return '$_temp0';
  }

  @override
  String caseDailies(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Close $n full days of cases',
      one: 'Close a full day of cases',
    );
    return '$_temp0';
  }

  @override
  String caseLevel(int n) {
    return 'Reach season level $n';
  }

  @override
  String casebookProgress(int progress, int target) {
    return '$progress of $target';
  }

  @override
  String get onlineRoomUnavailable => 'This table isn\'t available to you.';

  @override
  String get onlineNameNotAllowed =>
      'That name isn\'t allowed. Pick another one.';

  @override
  String get onlineAccountRestricted =>
      'Your account can\'t join this right now.';

  @override
  String get safetyCategory => 'What happened?';

  @override
  String get safetyCatHarassment => 'Harassment';

  @override
  String get safetyCatHate => 'Hate or racism';

  @override
  String get safetyCatSexual => 'Sexual content';

  @override
  String get safetyCatThreat => 'Threat';

  @override
  String get safetyCatSpam => 'Spam';

  @override
  String get safetyCatCheating => 'Cheating';

  @override
  String get safetyCatName => 'Inappropriate name';

  @override
  String get safetyCatOther => 'Something else';

  @override
  String get safetyLimited => 'You\'ve reached today\'s limit.';

  @override
  String get safetyNoticeWarn =>
      'You were reported and warned. Keep the table fair and kind.';

  @override
  String get safetyNoticeVoice => 'Voice is off for your account.';

  @override
  String get safetyNoticePublic => 'Public tables are closed to your account.';

  @override
  String get safetyNoticeSuspend => 'Online play is closed to your account.';

  @override
  String safetyNoticeUntil(String date) {
    return 'Until $date.';
  }

  @override
  String get safetyNoticeForever => 'Permanently.';

  @override
  String get safetyNoticeOk => 'OK';

  @override
  String get adminSafetyTitle => 'Reports';

  @override
  String get adminSafetyOpen => 'Open';

  @override
  String get adminSafetyActioned => 'Actioned';

  @override
  String get adminSafetyDismissed => 'Dismissed';

  @override
  String get adminSafetyCtxLobby => 'Lobby';

  @override
  String get adminSafetyCtxMatch => 'Match';

  @override
  String get adminSafetyCtxResult => 'Result';

  @override
  String get adminSafetyCtxFriends => 'Friends';

  @override
  String adminSafetyTarget(String name, int open, int actioned) {
    return '$name · $open open · $actioned actioned';
  }

  @override
  String get adminSafetyDismiss => 'Dismiss';

  @override
  String get adminSafetyWarn => 'Warn';

  @override
  String get adminSafetyNoVoice => 'No voice, 7 days';

  @override
  String get adminSafetyNoPublic => 'No public tables, 7 days';

  @override
  String adminSafetySuspendDays(int days) {
    return 'Suspend $days days';
  }

  @override
  String get adminSafetySuspendForever => 'Suspend permanently';

  @override
  String get adminSafetyPurge => 'Apply retention now';

  @override
  String get adminSafetyMore => 'Load more';

  @override
  String get adminSafetyOpenQueue => 'Reports queue';

  @override
  String get witnessWhispersTitle => 'Whispers';

  @override
  String witnessWhisperLine(String from, String to) {
    return '$from to $to';
  }

  @override
  String get witnessWhisperMasked => 'Hidden: you blocked the sender.';

  @override
  String get witnessWhisperReport => 'Report this whisper';

  @override
  String get witnessWhispersDisclosure =>
      'Players who are out can read the whispers.';

  @override
  String get thursdayNight => 'Thursday Night';

  @override
  String thursdayProgress(int count) {
    return 'Matches: $count/2';
  }

  @override
  String get thursdayLine =>
      'Every Thursday from 8 PM: two matches here = 40 season points and a stamp.';

  @override
  String get thursdayOpensLater => 'Opens at 8 PM';

  @override
  String get thursdayOpenRoom => 'Open a Thursday room';

  @override
  String get thursdayJoinRoom => 'Join the Thursday room';

  @override
  String get thursdayDone => 'Thursday stamp earned. Play on as usual.';

  @override
  String get lobbyReadyAction => 'Ready';

  @override
  String get lobbyUnreadyAction => 'Not ready';

  @override
  String lobbyReadyCount(int ready, int total) {
    return '$ready of $total ready';
  }

  @override
  String get witnessSeatQuiet => 'Nothing has touched this seat yet';

  @override
  String get witnessNightTitle => 'At night';

  @override
  String get witnessWhisperReported => 'Report received';

  @override
  String get witnessManageSeat => 'Manage seat';

  @override
  String get witnessLetterOpen => 'Open the whisper';

  @override
  String get onlineWeatherRetry => 'Try now';

  @override
  String get xpUnit => 'XP';

  @override
  String inviteFirstMatchNotice(String name, int coins) {
    return '$name played their first match — you got $coins coins';
  }

  @override
  String inviteProgressNotice(int count) {
    return 'Your friend played $count of 3';
  }

  @override
  String inviteSettledNotice(String name, int coins) {
    return '$name finished three matches — you got $coins coins';
  }

  @override
  String inviteSettledCounter(
    int season,
    int seasonCap,
    int lifetime,
    int lifetimeCap,
  ) {
    return 'Settled invites: $season/$seasonCap this season · $lifetime/$lifetimeCap all time';
  }

  @override
  String get inviteNoticeFriend => 'Your friend';

  @override
  String get partnerDetective => 'Detective';

  @override
  String get partnerDoctor => 'Doctor';

  @override
  String get partnerMafia => 'Mafia';

  @override
  String get partnerCitizen => 'Citizen';

  @override
  String get partnerBusy => 'You can change your partner after the match';

  @override
  String get titlesNone =>
      'No titles yet — they come from the season and invites';

  @override
  String get titlesUnequip => 'No title';

  @override
  String get passInventoryTitle => 'You still have rewards today';

  @override
  String get passInventoryDailyAd => 'Today\'s rewarded ad';

  @override
  String get passInventoryExtraSpin => 'An extra wheel spin';

  @override
  String get passInventoryExtraCoffer => 'An extra coffer';

  @override
  String get passInventoryOpen => 'Open rewards';

  @override
  String get profilePlatePreview => 'Your name shows as:';

  @override
  String get storeRevealTitle => 'It\'s yours';

  @override
  String get storeEquipNow => 'Wear it now';

  @override
  String get storeEquipLater => 'Later';

  @override
  String get storeRevealDone => 'Done';

  @override
  String get storeChangesFrame =>
      'Shows around your portrait at the table, on your profile, for your friends and on the Council board';

  @override
  String get storeChangesPlate =>
      'Your name shows on it at the table, on your profile, for your friends and on the result';

  @override
  String get storeChangesPack =>
      'Dresses rooms you host: the public phases\' backdrop and transitions, online and in pass-and-play';

  @override
  String get storeChangesNarrator =>
      'The narrator\'s recorded voice, lines and look at every public phase, online and in pass-and-play';

  @override
  String get storeChangesBundle =>
      'Everything in it is yours; wear any part from your collection';

  @override
  String get storeTryOn => 'Try it on';

  @override
  String get storeWearing => 'Wearing now';

  @override
  String get titlesHeading => 'Your titles';

  @override
  String partnerCasebookLine(String who) {
    return '$who: every case you close is written here';
  }

  @override
  String lobbyReadyCountdown(int seconds) {
    return '${seconds}s left to confirm you\'re ready';
  }

  @override
  String get inviteSheetTitle => 'Invite players';

  @override
  String get inviteTabFriends => 'Friends';

  @override
  String get inviteTabSearch => 'Search by name';

  @override
  String get inviteTabNearby => 'People near you';

  @override
  String get inviteSend => 'Invite';

  @override
  String get inviteSent => 'Sent';

  @override
  String get inviteFailed => 'Didn\'t go through, try again';

  @override
  String get inviteSearchHint => 'Type a name or @username';

  @override
  String get inviteSearchEmpty => 'Nobody by that name';

  @override
  String get inviteSearchShort => 'Type at least two letters';

  @override
  String get inviteNearbyEmpty => 'Nobody here right now';

  @override
  String get inviteFriendsEmpty => 'No friends yet — search by name';

  @override
  String get inviteFilterNear => 'Near you';

  @override
  String get inviteFilterOnline => 'Online now';

  @override
  String get inviteFilterPlayed => 'Played with';

  @override
  String get inviteFilterLevel => 'Your level';

  @override
  String get inviteStateOnline => 'Online';

  @override
  String get inviteStateLobby => 'In a lobby';

  @override
  String get inviteStatePlaying => 'Playing';

  @override
  String get inviteStateAway => 'Away';

  @override
  String inviteLevel(int level) {
    return 'Level $level';
  }

  @override
  String get inviteMore => 'Load more';

  @override
  String get inviteIncomingTitle => 'Game invite';

  @override
  String inviteIncomingBody(String name) {
    return '$name invites you to play together';
  }

  @override
  String inviteIncomingCode(String code) {
    return 'Room $code';
  }

  @override
  String get inviteEnter => 'Join';

  @override
  String get inviteLater => 'Later';

  @override
  String get inviteRoomGone => 'That room already started or closed';

  @override
  String get profileHandleLabel => 'Username';

  @override
  String get profileHandleHint => '3–20 letters, digits or _';

  @override
  String get profileHandleSave => 'Change';

  @override
  String get profileHandleTaken => 'That username is taken';

  @override
  String get profileHandleWait => 'You can change it again later';

  @override
  String get profileHandleRefused => 'That username isn\'t allowed';

  @override
  String get profileHandleInvalid => 'Letters, digits or _ only, 3 to 20';

  @override
  String get profileHideFromSearch => 'Hide me from search';

  @override
  String get profileMuteStrangers =>
      'No invites from people who aren\'t friends';

  @override
  String get pushChannelInvites => 'Game invites';

  @override
  String get pushChannelInvitesDesc => 'When someone invites you to their room';

  @override
  String get pushChannelSocial => 'Friends';

  @override
  String get pushChannelSocialDesc => 'Friend requests and accepted requests';

  @override
  String get pushChannelGame => 'Room and game';

  @override
  String get pushChannelGameDesc => 'When the room starts or the night falls';

  @override
  String get pushChannelDaily => 'Reminders';

  @override
  String get pushChannelDailyDesc =>
      'The wheel, Thursday night and gentle reminders';

  @override
  String get pushSettingsTitle => 'Notifications';

  @override
  String get pushSettingsHint =>
      'Invites, the room starting and daily rewards. No notification ever names a role or says what happened in the night.';

  @override
  String get pushSettingsIosHint =>
      'On iPhone notifications only work once the site is on your Home Screen: in Safari tap Share, then Add to Home Screen, and open it from the icon.';

  @override
  String get revealWhispersNotice =>
      'In this room, whispers are shown to everyone after the match';

  @override
  String get revealWhispersButton => 'Whispers';

  @override
  String get revealWhispersTitle => 'The match\'s whispers';

  @override
  String get revealWhispersEmpty => 'Nobody whispered this match';

  @override
  String get revealWhispersMasked => 'A whisper from a player you blocked';

  @override
  String get revealWhispersFailed => 'Couldn\'t load the whispers';

  @override
  String get onboardAccountTitle => 'Keep your progress?';

  @override
  String get onboardAccountHint =>
      'Sign in with Google or email so your coins, rank and friends follow you to any phone. Or continue without signing in; you can link an account later from your profile without losing anything.';

  @override
  String get onboardAccountSignIn => 'Sign in (Google or email)';

  @override
  String get onboardAccountGuest => 'Continue without signing in';

  @override
  String onboardAccountSignedIn(String email) {
    return 'Signed in as $email';
  }

  @override
  String get onboardAccountSignedInPlain => 'You are signed in';

  @override
  String get deleteAccountRow => 'Delete my account and data';

  @override
  String get deleteAccountTitle => 'Delete your account?';

  @override
  String get deleteAccountBody =>
      'We will erase your account, coins, items, rank, friends and all your online data from the server, and it cannot be brought back. What is on your phone (old match history) stays there; clear it from the app\'s data in your phone settings.';

  @override
  String get deleteAccountKept =>
      'Abuse reports that are still needed and payment records are kept for a limited time, no longer tied to your account.';

  @override
  String get deleteAccountConfirm => 'I understand this is final';

  @override
  String get deleteAccountAction => 'Delete for good';

  @override
  String get deleteAccountCancel => 'Not now';

  @override
  String get deleteAccountDone => 'Your account and data were deleted';

  @override
  String get deleteAccountDoneHint =>
      'If you go online again you start as a new player.';

  @override
  String get deleteAccountInRoom =>
      'You are still in a room. Leave it first, then delete your account.';

  @override
  String get deleteAccountOrder =>
      'A payment of yours is still under review. Wait until it is closed, then delete your account.';

  @override
  String get deleteAccountWebTitle => 'Or ask for deletion on the website';

  @override
  String get deleteAccountWebOpen => 'Open the data deletion page';

  @override
  String get deleteAccountWebCopied => 'Link copied';

  @override
  String get accountLegalTitle => 'Terms and privacy';

  @override
  String get errOffline =>
      'Cannot reach the server right now. Check your connection and try again.';

  @override
  String get errRetry => 'Try again';

  @override
  String get errRateLimited =>
      'Too many requests too fast. Wait a little and try again.';

  @override
  String get errRoundClosed =>
      'That round is over. Stay in the queue for the next one.';

  @override
  String get errGeneric =>
      'Something went wrong on our side. Try again in a moment.';

  @override
  String get errSession =>
      'Your session ended. Close the game and open it again.';

  @override
  String get errCoins => 'You do not have enough coins.';

  @override
  String get errUnavailable =>
      'This is not available right now. Try again later.';

  @override
  String get errNotAllowed => 'You cannot do that right now.';

  @override
  String get errNotHost => 'Only the host can do that.';

  @override
  String get errAlreadyOwned => 'You already have this.';

  @override
  String get errInRoom => 'You are still in a room. Leave it first.';

  @override
  String get errOrderOpen => 'You still have a payment order open.';

  @override
  String get errPurchaseRequired => 'This needs a purchase first.';

  @override
  String get updateRequiredTitle => 'Update the app';

  @override
  String get updateRequiredBody =>
      'There is a newer version of the game and you need to update to keep playing. This version will not work any more.';

  @override
  String get updateRequiredStore => 'Open Google Play';

  @override
  String get updateRequiredReload => 'Reload the page';

  @override
  String get updateSoftTitle => 'A new version is out';

  @override
  String get updateSoftBody => 'A newer version of the game is on Google Play.';

  @override
  String get updateSoftNow => 'Update now';

  @override
  String get updateSoftLater => 'Later';

  @override
  String get updateStoreFailed =>
      'We could not open Google Play. Open it and update the game.';

  @override
  String get webAdAppCta => 'Download the app — fewer ads';

  @override
  String get webAdPlayCaption => 'Mafia Master on Google Play';

  @override
  String get webAdCouncilTitle => 'The Council and vault await';

  @override
  String get webAdPlayBody => 'Play with friends on Android with fewer ads.';

  @override
  String get webAdCouncilBody =>
      'Collect coins and unlock a new look for the table.';

  @override
  String get webAdOpenPlay => 'Open Google Play';

  @override
  String get webAdContinue => 'Continue playing';

  @override
  String get webAdCountdown => 'You can close this ad in a moment';

  @override
  String get onboardNeedName => 'Type your name to continue.';

  @override
  String get onboardNeedGender => 'Pick how we address you to continue.';

  @override
  String get onboardNeedPact => 'Tick the boxes above to continue.';

  @override
  String get toolExtraMinuteName => 'Extra minute';

  @override
  String get toolExtraMinuteDesc =>
      '45 more seconds on your turn when the talk goes by turns.';

  @override
  String get toolAnonNoteName => 'Anonymous note';

  @override
  String get toolAnonNoteDesc =>
      'A short message to the whole table without your name.';

  @override
  String get toolLastWillName => 'Last will';

  @override
  String get toolLastWillDesc =>
      'Once you are out, leave a short message everyone reads at once.';

  @override
  String get toolSpotlightName => 'Spotlight';

  @override
  String get toolSpotlightDesc =>
      'Pick a player to answer you, in plain sight. When the talk goes by turns, they speak next.';

  @override
  String get toolObjectionName => 'Objection';

  @override
  String get toolObjectionDesc =>
      '30 more seconds on your turn when the talk goes by turns.';

  @override
  String get toolLastWordName => 'Last word';

  @override
  String get toolLastWordDesc =>
      'If voted out, the table learns your pick, and when the talk goes by turns they open tomorrow.';

  @override
  String get toolVoteShieldName => 'Vote shield';

  @override
  String get toolVoteShieldDesc =>
      'Nobody can silence you next night, so your vote tomorrow stands.';

  @override
  String get toolHalfDoorName => 'Half-open door';

  @override
  String get toolHalfDoorDesc =>
      'Next night no silencing or investigation reaches you; a kill still can.';

  @override
  String get toolDoubleVoteName => 'Double vote';

  @override
  String get toolDoubleVoteDesc =>
      'Your vote counts twice in today\'s ballot, in plain sight.';

  @override
  String get toolCamouflageName => 'Camouflage';

  @override
  String get toolCamouflageDesc =>
      'If the detective checks you next night, the result reads «unclear».';

  @override
  String get toolRevoteName => 'Revote';

  @override
  String get toolRevoteDesc =>
      'The vote runs once more between everyone who drew votes, whether someone was out or it tied.';

  @override
  String get toolGraveVoteName => 'Vote from the grave';

  @override
  String get toolGraveVoteDesc =>
      'Once you are out, vote once in the next ballot.';

  @override
  String get toolSenseName => 'Hunch';

  @override
  String get toolSenseDesc =>
      'Pick three players; the narrator whispers whether a mafioso is among them.';

  @override
  String get toolImpersonateName => 'Impersonation';

  @override
  String get toolImpersonateDesc =>
      'Next night the detective sees you as citizen or mafia, as you choose.';

  @override
  String get toolNarratorWhisperName => 'Narrator whisper';

  @override
  String get toolNarratorWhisperDesc =>
      'Pick two players; the narrator tells only you whether a mafioso is among them.';

  @override
  String get toolLockDoorName => 'Locked door';

  @override
  String get toolLockDoorDesc =>
      'Next night nothing reaches you: no kill, silence, shot or check.';

  @override
  String get toolAppealName => 'Appeal';

  @override
  String get toolAppealDesc =>
      'If voted out, you only leave if more than two thirds of the votes are on you.';

  @override
  String get storeTabTools => 'Tools';

  @override
  String get toolsIntro =>
      'Tools that change an online match. Up to 4 per match, 2 of them heavy.';

  @override
  String get toolTierLight => 'Light';

  @override
  String get toolTierMedium => 'Medium';

  @override
  String get toolTierHeavy => 'Heavy';

  @override
  String toolCharges(int count) {
    return 'You have $count';
  }

  @override
  String toolPack(int count, int price) {
    return '$count × $price';
  }

  @override
  String get toolBuyFailed => 'The purchase did not go through. Try again.';

  @override
  String get toolNotEnough => 'Not enough coins.';

  @override
  String get toolsInMatch => 'Your tools';

  @override
  String get toolUse => 'Use';

  @override
  String get toolUsed => 'Used';

  @override
  String get toolNoneOwned => 'No tools yet. Get them in the store.';

  @override
  String toolPickTargets(int count) {
    return 'Pick $count';
  }

  @override
  String get toolNoteHint => 'Write your message (140 characters)';

  @override
  String get toolImpersonateCitizen => 'Appear citizen';

  @override
  String get toolImpersonateMafia => 'Appear mafia';

  @override
  String get toolRefused => 'Not available right now.';

  @override
  String get toolNeedsTurns => 'This tool only works when talk goes by turns';

  @override
  String get toolSilencedToday =>
      'A silenced player can\'t use this tool today';

  @override
  String onlineLastWordLine(String name, String target) {
    return '$name\'s last word goes to $target';
  }

  @override
  String get modeStoriesTitle => 'Stories';

  @override
  String get storiesTitle => 'Stories & cases';

  @override
  String get storiesSubtitle =>
      'Every detail means something. The game never invents a fact.';

  @override
  String get storiesLoadError => 'The case files could not be opened.';

  @override
  String get storiesRetry => 'Try again';

  @override
  String get storiesBestScore => 'Best score';

  @override
  String get storiesNoScore => 'Not solved yet';

  @override
  String get storiesLocked => 'File locked';

  @override
  String get storiesUnlockRule => 'Solve 3 files in this category to unlock it';

  @override
  String get storiesMinutes => 'minutes';

  @override
  String get storiesDifficulty => 'Difficulty';

  @override
  String get storiesStart => 'Open the case';

  @override
  String get storiesPlayerCountTitle => 'How many investigators?';

  @override
  String get storiesPlayers => 'players';

  @override
  String get storiesSolo => 'Solo investigator';

  @override
  String get storiesGroup => 'Pass one phone';

  @override
  String get storiesActionsLeft => 'Action points left';

  @override
  String get storiesClues => 'Revealed clues';

  @override
  String get storiesNoClues => 'No clue has been revealed yet';

  @override
  String get storiesInvestigate => 'Take action';

  @override
  String get storiesAccuse => 'Make accusation';

  @override
  String get storiesRound => 'Round';

  @override
  String get storiesPlayer => 'Player';

  @override
  String get storiesHoldToReveal => 'Hold to reveal your secret card';

  @override
  String get storiesCoverAndPass => 'Cover the card and pass the phone';

  @override
  String get storiesInvolved => 'You are involved in the crime';

  @override
  String get storiesNotInvolved => 'You are not involved';

  @override
  String get storiesPrivateClue => 'Your private clue';

  @override
  String get storiesPersonalObjective => 'Personal objective';

  @override
  String get storiesDiscussion => 'Discussion time';

  @override
  String get storiesEndDiscussion => 'End discussion';

  @override
  String get storiesSharedPick => 'Choose one shared investigation action';

  @override
  String get storiesVoteHandoff => 'Pass the phone for the secret vote';

  @override
  String get storiesVote => 'Vote in secret';

  @override
  String get storiesCulprit => 'Culprit';

  @override
  String get storiesMotive => 'Motive';

  @override
  String get storiesMethod => 'Method';

  @override
  String get storiesChoose => 'Choose';

  @override
  String get storiesConfirmAccusation => 'Lock accusation';

  @override
  String get storiesReenactment => 'Reenactment';

  @override
  String get storiesNextBeat => 'Next step';

  @override
  String get storiesFinishReveal => 'See score';

  @override
  String get storiesScore => 'Score';

  @override
  String get storiesSolved => 'Case solved';

  @override
  String get storiesMissed => 'A thread slipped away';

  @override
  String get storiesBackToFiles => 'Back to files';

  @override
  String get toolAnswerYes =>
      'The narrator whispers: yes, a mafioso is among them.';

  @override
  String get toolAnswerNo => 'The narrator whispers: no mafioso among them.';

  @override
  String get toolAnswerOk => 'OK';

  @override
  String toolFeedUsed(String who, String tool) {
    return '$who used: $tool';
  }

  @override
  String get toolFeedSecret => 'Someone used a secret tool';

  @override
  String toolFeedTargets(String names) {
    return 'on: $names';
  }

  @override
  String toolFeedAnonNote(String text) {
    return 'Unsigned note: $text';
  }

  @override
  String toolFeedLastWill(String text) {
    return 'Last will: $text';
  }

  @override
  String get toolFeedSeparator => ', ';

  @override
  String get toolFeedUnknownTool => 'a tool';

  @override
  String get investigateUnclear => 'Unclear';

  @override
  String get investigateUnreachable => 'Door locked';

  @override
  String get storeRolesTitle => 'New roles';

  @override
  String get storeRolesIntro =>
      'Buy once and it unlocks in your rooms. It is still dealt at random and in secret.';

  @override
  String get roleLockedHint => 'Unlock this role in the store, under Tools.';

  @override
  String get roleLockedPill => 'Locked';

  @override
  String storyRewardGranted(int coins) {
    return 'First solve: +$coins coins';
  }

  @override
  String get elderVoteMark => '×3';

  @override
  String get silencedMark => 'Silenced';

  @override
  String get storiesBonusStep => 'Watch an ad for one more step';

  @override
  String get modeBotsTitle => 'Play against the computer';

  @override
  String get modeBotsBody => 'On your own, any time';

  @override
  String get botSheetPlayers => 'Players';

  @override
  String get botSheetStart => 'Start the match';

  @override
  String get botYou => 'You';

  @override
  String botSaysSuspect(String speaker, String target) {
    return '$speaker: “I suspect $target.”';
  }

  @override
  String botSaysDoubt(String speaker, String target) {
    return '$speaker: “I don’t buy what $target says.”';
  }

  @override
  String botSaysWatch(String speaker, String target) {
    return '$speaker: “Keep an eye on $target today.”';
  }

  @override
  String get botPlayAgain => 'Play again';

  @override
  String botWinReward(int coins) {
    return 'You beat the computer: +$coins coins';
  }

  @override
  String get botSheetLevel => 'Computer level';

  @override
  String get botLevelEasy => 'Easy';

  @override
  String get botLevelNormal => 'Normal';

  @override
  String get botLevelHard => 'Hard';

  @override
  String get botHintOffer => 'Watch an ad to learn if one player is Mafia';

  @override
  String get botHintPick => 'Who do you want to know about?';

  @override
  String botHintMafia(String name) {
    return '$name is Mafia.';
  }

  @override
  String botHintTown(String name) {
    return '$name is not Mafia.';
  }

  @override
  String get storiesListen => 'Listen to the case';

  @override
  String get modeBotsCardTitle => 'Against the computer';

  @override
  String get modeStoriesCardTitle => 'Stories & cases';

  @override
  String get modeMafiaTitle => 'Mafia';

  @override
  String get modeMafiaBody => 'Who is the killer among you?';

  @override
  String get modeHint => 'Tap a card';

  @override
  String get modeMafiaPick => 'How are you playing it?';

  @override
  String get modeStoriesCardBody => 'Crack a case on your own, clue by clue';

  @override
  String get botSheetBody =>
      'A whole match any time: you and players who suspect, accuse and vote. No one to wait for.';

  @override
  String get rolesDeckTitle => 'Roles';

  @override
  String get rolesPresetNormal => 'Normal';

  @override
  String get rolesPresetHard => 'Hard';

  @override
  String get rolesPresetCustom => 'Your way';

  @override
  String rolesBalanceLine(int mafia, int town) {
    return '$mafia Mafia against $town';
  }

  @override
  String get rolesDeal => 'Deal the cards';

  @override
  String get rolesMore => 'More roles';

  @override
  String get rolePowerMafia => 'Kill one player every night';

  @override
  String get rolePowerDetective => 'Asks about one player each night';

  @override
  String get rolePowerDoctor => 'Saves one player each night';

  @override
  String get rolePowerCitizen => 'The rest, counted for you';

  @override
  String get botTableLabel => 'At the table';

  @override
  String get botLevelEasyHint => 'They slip up and believe quickly';

  @override
  String get botLevelNormalHint => 'They suspect and ask like people do';

  @override
  String get botLevelHardHint => 'They lie well and will not let you off';

  @override
  String botRolesLine(String preset) {
    return 'Roles: $preset, narrator on';
  }

  @override
  String botRolesLineMuted(String preset) {
    return 'Roles: $preset, narrator off';
  }

  @override
  String get rolesNoCitizenLeft => 'No citizen left to swap.';

  @override
  String get sheetClose => 'Close';

  @override
  String get firstRunTagline => 'Who is the killer among you?';

  @override
  String get firstRunKindTitle => 'How should we address you?';

  @override
  String get firstRunKindHint => 'So roles and messages read right';

  @override
  String get firstRunBoy => 'Boy';

  @override
  String get firstRunGirl => 'Girl';

  @override
  String get firstRunWelcomeBoy => 'Welcome';

  @override
  String get firstRunWelcomeBoyHint => 'Take a seat, the table is waiting';

  @override
  String get firstRunWelcomeGirl => 'Welcome';

  @override
  String get firstRunWelcomeGirlHint => 'Take a seat, the table is waiting';

  @override
  String get firstRunAgreePrefix => 'I am 18 or older, and I agree to the ';

  @override
  String get firstRunAgreeTerms => 'Terms';

  @override
  String get firstRunAgreeAnd => ' and ';

  @override
  String get firstRunAgreePrivacy => 'Privacy';

  @override
  String get firstRunKindNote => 'You can change this later in your profile';

  @override
  String get firstRunTermsTitle => 'Before we start';

  @override
  String homeOnlineRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count online rooms waiting for players',
      one: '1 online room waiting for players',
    );
    return '$_temp0';
  }

  @override
  String get firstRunLangOther => 'العربي';

  @override
  String get firstRunNameTitle => 'What is your name?';

  @override
  String get firstRunNameHint =>
      'It is written on your card and friends will see it';

  @override
  String get firstRunNamePlate => 'Your name';

  @override
  String get firstRunNameField => 'Type your name';

  @override
  String get firstRunNameNeed => 'At least 2 letters';

  @override
  String get firstRunSaveTitle => 'Keep your game?';

  @override
  String get firstRunSaveHint =>
      'So everything stays with you if you change phones';

  @override
  String get firstRunKeepCoins => 'Your coins and what you bought';

  @override
  String get firstRunKeepLevel => 'Your level, titles and friends';

  @override
  String get firstRunGoogle => 'Continue with Google';

  @override
  String get firstRunEmail => 'Continue with email';

  @override
  String get firstRunGuest => 'Later, play as a guest';

  @override
  String get firstRunLater => 'You can save later from your profile';

  @override
  String homeGreeting(String name) {
    return 'Welcome, $name';
  }

  @override
  String get settingsSaved => 'Saved';

  @override
  String get settingsGroupRules => 'Match rules';

  @override
  String get settingsGroupRulesHint => 'Every new match starts with these';

  @override
  String get settingsDiscussion => 'Discussion time';

  @override
  String get settingsVoteOpen => 'Open';

  @override
  String get settingsVoteSecret => 'Secret';

  @override
  String get settingsVoteLabel => 'Voting';

  @override
  String get settingsRevealDeath => 'Reveal the role on death';

  @override
  String get settingsNarratorOn => 'Narrator voice';

  @override
  String get settingsNarratorOnHint => 'Tells the match out loud';

  @override
  String get settingsAccountLink => 'Your account';

  @override
  String get howIdeaTitle => 'The idea';

  @override
  String get howIdeaBody =>
      'The mafia hide among you. Everyone gets a secret card and the mafia know each other. The town must find them first.';

  @override
  String get howNightTitle => 'Night';

  @override
  String get howNightBody =>
      'Everyone closes their eyes. The mafia pick a victim, the detective asks about someone, the doctor saves someone.';

  @override
  String get howDayTitle => 'Day';

  @override
  String get howDayBody =>
      'Everyone wakes and learns who died. Talk, ask, and chase whoever gets confused.';

  @override
  String get howVoteTitle => 'Voting';

  @override
  String get howVoteBody =>
      'Everyone votes for who they suspect. Most votes leaves the game.';

  @override
  String get howWinTitle => 'Who wins';

  @override
  String get howWinBody =>
      'The town wins by removing all the mafia. The mafia win when they equal the town.';

  @override
  String get howRolesTitle => 'The roles';

  @override
  String get howRolesHint => 'Tap any card to see what it does.';

  @override
  String howPageOf(int n, int total) {
    return '$n of $total';
  }

  @override
  String get howVideo => 'Watch the one-minute video';

  @override
  String get howFaqTitle => 'Got a question?';

  @override
  String get howFaq1Q => 'Can we play without internet?';

  @override
  String get howFaq1A =>
      'Yes, With friends works on one phone with no internet at all.';

  @override
  String get howFaq2Q => 'How many players do we need?';

  @override
  String get howFaq2A =>
      '5 to 15 on one phone, 5 to 10 online, or alone against the computer.';

  @override
  String get howFaq3Q => 'What does the narrator do?';

  @override
  String get howFaq3A =>
      'It tells each phase out loud so nobody has to hold the phone and read.';

  @override
  String get howRoleMafia => 'Mafia';

  @override
  String get howRoleMafiaDo => 'Kill one player each night';

  @override
  String get howRoleDetective => 'Detective';

  @override
  String get howRoleDetectiveDo => 'Learns whether someone is mafia';

  @override
  String get howRoleDoctor => 'Doctor';

  @override
  String get howRoleDoctorDo => 'Saves one player each night';

  @override
  String get howRoleCitizen => 'Citizen';

  @override
  String get howRoleCitizenDo => 'Searches and votes';

  @override
  String get howRoleElder => 'Elder';

  @override
  String get howRoleElderDo => 'Reveals at night; vote counts three';

  @override
  String get howRoleSilencer => 'Silencer';

  @override
  String get howRoleSilencerDo => 'Silences one player by day';

  @override
  String get howRoleSniper => 'Sniper';

  @override
  String get howRoleSniperDo => 'Fires once per match';

  @override
  String get storeSearchHint => 'Search the shop';

  @override
  String get storeOwnedFilter => 'Mine';

  @override
  String get storeNewReceipt => 'New in';

  @override
  String get storeDrawersLabel => 'Drawers';

  @override
  String storeDrawersCount(int count) {
    return '$count drawers';
  }

  @override
  String get storeDrawerNew => 'New';

  @override
  String get storeDrawerThings => 'items';

  @override
  String storeDrawerOwned(int count) {
    return '$count owned';
  }

  @override
  String get storeCatTools => 'Match tools';

  @override
  String get storeCatToolsSub => 'Tools and roles that change a match';

  @override
  String get storeCatNarrator => 'Narrator voice';

  @override
  String get storeCatNarratorSub => 'Who tells the night and the day';

  @override
  String get storeCatRooms => 'Room moods';

  @override
  String get storeCatRoomsSub => 'Backdrop, music and transitions';

  @override
  String get storeCatLook => 'Your look';

  @override
  String get storeCatLookSub => 'Frames and nameplates';

  @override
  String get storeCatBundles => 'Bundles';

  @override
  String get storeCatBundlesSub => 'Several things together';

  @override
  String get storeKindTool => 'Tool';

  @override
  String get storeKindRole => 'Role';

  @override
  String get storeKindNarrator => 'Voice';

  @override
  String get storeKindRoom => 'Mood';

  @override
  String get storeKindLook => 'Look';

  @override
  String get storeKindBundle => 'Bundle';

  @override
  String get storeOnce => 'One use';

  @override
  String get storeSold => 'Sold';

  @override
  String storeLeftAfter(int count) {
    return 'You will keep $count';
  }

  @override
  String get storeToolHint => 'Use it inside an online match from your tools.';

  @override
  String get storeRoleHint =>
      'Switch it on from the extra roles when you set up a match.';

  @override
  String get storeNoMatches => 'Nothing by that name.';

  @override
  String get storeListen => 'Listen';

  @override
  String get resultStampTown => 'Case closed';

  @override
  String get resultStampMafia => 'Nobody stopped them';

  @override
  String resultWasRole(String role) {
    return 'You were the $role';
  }

  @override
  String get resultYouWon => 'You won';

  @override
  String get resultYouLost => 'You lost';

  @override
  String get resultSurvived => 'You made it to the end';

  @override
  String get resultTable => 'The table\'s cards';

  @override
  String get resultDeadLegend => 'Killed or voted out';

  @override
  String get resultCoins => 'Coins';

  @override
  String get resultJesterVotedOut =>
      'The Jester was voted out, and the Mafia won';

  @override
  String get resultCoinBotWin => 'You beat the computer';

  @override
  String resultCasebook(String title) {
    return 'Casebook: “$title”';
  }

  @override
  String get resultLineMafiaWin =>
      'The Mafia smiles in the dark. Tonight was theirs.';

  @override
  String get resultLineMafiaLose =>
      'The Mafia goes quiet. Next time the plan changes.';

  @override
  String get resultLineDoctorWin =>
      'The doctor closes the bag. The town still stands.';

  @override
  String get resultLineDoctorLose =>
      'The doctor remembers everyone he could not reach.';

  @override
  String get resultLineDetectiveWin =>
      'The detective writes the last fact in the margin.';

  @override
  String get resultLineDetectiveLose =>
      'The detective keeps the file. Next time.';

  @override
  String get resultLineCitizenWin =>
      'The citizen turns off the light and goes home. The town is calm.';

  @override
  String get resultLineCitizenLose =>
      'The citizen looks out the window. The town has changed.';

  @override
  String get matchFileTitle => 'Match file';

  @override
  String get matchFileShare => 'Share the file';

  @override
  String matchFileMvp(String name) {
    return 'Best player: $name';
  }

  @override
  String get matchFileNights => 'Night by night';

  @override
  String matchFileKilled(String name) {
    return 'The Mafia killed $name';
  }

  @override
  String matchFileSaved(String name) {
    return 'The Mafia tried to kill $name, who was saved';
  }

  @override
  String get matchFileQuiet => 'The night passed with no victim';

  @override
  String matchFileExpelled(String name, int votes) {
    return 'The table voted out $name with $votes votes';
  }

  @override
  String fileNumber(String n) {
    return 'File no. $n';
  }

  @override
  String get fileTabCharacters => 'My characters';

  @override
  String get fileTabTitles => 'My titles';

  @override
  String get fileTabHistory => 'History';

  @override
  String get fileStampSuspect => 'Suspect';

  @override
  String get fileClosed => 'Closed';

  @override
  String get fileTapToClose => 'Tap to stamp and collect';

  @override
  String fileMostPlayed(String role) {
    return 'Most played: $role';
  }

  @override
  String get storiesArchiveTitle => 'Case archive';

  @override
  String storiesCaseNo(int n) {
    return 'Case $n';
  }

  @override
  String get storiesFilterAll => 'All';

  @override
  String get storiesStampOpen => 'Still open';

  @override
  String get storiesStampSolved => 'Solved';

  @override
  String storiesStampSolvedScore(int score) {
    return 'Solved · $score';
  }

  @override
  String get storiesNarratorTitle => 'Hear the case';

  @override
  String get storiesNarratorPlaying => 'The narrator is telling it';

  @override
  String get storiesNarratorIdle => 'Press play to hear it';

  @override
  String get storiesMoves => 'Your moves';

  @override
  String storiesMovesOf(int left, int total) {
    return '$left of $total';
  }

  @override
  String get storiesFound => 'What you found';

  @override
  String get storiesFoundEmpty => 'Nothing yet. Pick a move below.';

  @override
  String get storiesWhereTo => 'Where to?';

  @override
  String get storiesMoveUnit => 'moves';

  @override
  String get storiesIKnowWho => 'I know who';

  @override
  String get storiesQWho => 'Who did it?';

  @override
  String get storiesQWhy => 'Why?';

  @override
  String get storiesQHow => 'How?';

  @override
  String get storiesCloseCase => 'Close the case';

  @override
  String get storiesStampMissed => 'Closed';

  @override
  String storiesStampScore(int score) {
    return '$score points';
  }

  @override
  String storiesCastTitle(int n) {
    return 'This case is for $n players, each takes a suspect';
  }

  @override
  String get storiesCastRole => 'will play';

  @override
  String get storiesDealFiles => 'Deal the files';

  @override
  String storiesDealLine(int i, int n) {
    return 'Dealing files · $i of $n';
  }

  @override
  String get storiesThisFileFor => 'This file is for';

  @override
  String get storiesOthersLookAway => 'Everyone else look away';

  @override
  String get storiesYourFile => 'Your secret file';

  @override
  String get storiesYouAre => 'You are';

  @override
  String get storiesMustDo => 'What you must do';

  @override
  String get storiesMemorise => 'Memorise it, the file will not show again';

  @override
  String storiesHideIn(int n) {
    return 'You can hide it in $n seconds, same for everyone';
  }

  @override
  String get storiesDiscussionLine => 'Discussion';

  @override
  String get storiesDiscussionHint => 'Each one says where they were';

  @override
  String get storiesHearAgain => 'Hear the case again';

  @override
  String get storiesNarratorTable => 'The narrator tells it to everyone';

  @override
  String get storiesCastOnTable => 'The suspects at the table';

  @override
  String get storiesSearchTogether => 'Search together';

  @override
  String get storiesSearchLine => 'Search';

  @override
  String get storiesTableMoves => 'Table moves';

  @override
  String storiesTurnOf(String name) {
    return '$name, your turn to pick where to go';
  }

  @override
  String storiesVoteLine(int i, int n) {
    return 'Voting · $i of $n';
  }

  @override
  String get storiesSecretVotePass => 'Secret vote: hand the phone to';

  @override
  String get storiesHoldConfirm => 'Press and hold to confirm';

  @override
  String get storiesVoteRecorded => 'Recorded';

  @override
  String get storiesWhatHappened => 'What really happened';

  @override
  String get storiesNarratorActs => 'The narrator acts it out';

  @override
  String get storiesWhoKnew => 'Who knew?';

  @override
  String get storiesKnew => 'Knew';

  @override
  String get storiesConfused => 'Got it wrong';

  @override
  String get storiesHidWell => 'Hid well';

  @override
  String get storiesGotCaught => 'Was caught';

  @override
  String storiesKnewCount(int k, int n) {
    return '$k of $n knew';
  }

  @override
  String storiesCulpritHid(String name, int k) {
    return 'The culprit: $name, hid it from $k';
  }

  @override
  String get storiesAnotherCase => 'Another case';

  @override
  String get storiesHome => 'Home';

  @override
  String get storiesNarratorStop => 'Stop the narrator';

  @override
  String get storiesCoverAndPass2 => 'Saved it, hide the file';

  @override
  String get permissionsTitle => 'Permissions and settings';

  @override
  String get permissionsHint =>
      'Set these how you like. You can change them later in Settings.';

  @override
  String get permissionMicrophone => 'Microphone';

  @override
  String get permissionMicrophoneHint => 'To talk in the online room';

  @override
  String get permissionAllowed => 'Allowed';

  @override
  String get permissionAsk => 'Allow';

  @override
  String get permissionNotificationsHint =>
      'So your friends\' invites reach you';

  @override
  String get permissionDeniedHint =>
      'If access is blocked, enable it in device settings.';

  @override
  String get permissionNotAllowed => 'Not allowed';

  @override
  String get permissionRetry => 'Try again';

  @override
  String get sv2AboutLead =>
      'In every case a crime happened, and one of the characters did it.';

  @override
  String get sv2ModeSoloCount => '1';

  @override
  String get sv2ModeSoloTitle => 'On your own';

  @override
  String get sv2ModeSoloBody =>
      'You are the detective. Read, search, and say who.';

  @override
  String get sv2ModeAllCount => '2–4';

  @override
  String get sv2ModeAllTitle => 'You are all suspects';

  @override
  String get sv2ModeAllBody =>
      'Each of you plays a character, and one of you did it. Nobody knows who, not even them.';

  @override
  String get sv2ModeDetCount => '5–10';

  @override
  String get sv2ModeDetTitle => 'The detective among us';

  @override
  String get sv2ModeDetBody =>
      'One of you is the detective. The killer knows, and the detective decides at the end.';

  @override
  String get sv2AboutChanges =>
      'Every time you play, the story changes: the killer and the evidence.';

  @override
  String get sv2AboutGo => 'Show me the cases';

  @override
  String get sv2HowToPlay => 'How to play?';

  @override
  String sv2Victim(String name, String tag) {
    return 'Victim: $name, $tag';
  }

  @override
  String get sv2PlayerRange => '1 to 10 players';

  @override
  String get sv2NarratorName => 'Ziad narrates';

  @override
  String get sv2Characters => 'The characters';

  @override
  String get sv2PlayFriends => 'Play with friends';

  @override
  String get sv2PlaySolo => 'Play on your own';

  @override
  String get sv2NarrRestart => 'From the start';

  @override
  String get sv2NarrBack => '5 seconds back';

  @override
  String get sv2NarrForward => '5 seconds forward';

  @override
  String get sv2NarrPlay => 'Play';

  @override
  String get sv2NarrPause => 'Pause';

  @override
  String get sv2NarrAgain => 'Listen again';

  @override
  String get sv2NarrBackLabel => '−5';

  @override
  String get sv2NarrForwardLabel => '+5';

  @override
  String get sv2CountTitle => 'How many are playing?';

  @override
  String get sv2CountSolo =>
      'On your own: you are the detective, with four suspects in front of you.';

  @override
  String sv2CountAll(int n) {
    return '$n players · You are all suspects';
  }

  @override
  String get sv2CountAllBody =>
      'Each of you plays a character, and one of you did it. Nobody knows who.';

  @override
  String sv2CountDet(int n) {
    return '$n players · The detective among us';
  }

  @override
  String sv2CountDetBody(int k) {
    return 'One of you will be the detective, $k will be suspects, and one of them is the killer.';
  }

  @override
  String get sv2NamesTitle => 'Write your names';

  @override
  String get sv2YourName => 'Your name';

  @override
  String sv2NameHint(int n) {
    return 'Player $n';
  }

  @override
  String get sv2NamesEmpty => 'Everyone writes a name';

  @override
  String get sv2NamesDuplicate => 'Two names are the same';

  @override
  String get sv2Continue => 'Continue';

  @override
  String get sv2Next => 'Next';

  @override
  String get sv2GotIt => 'Got it';

  @override
  String get sv2LetsPlay => 'Let\'s play';

  @override
  String get sv2HowDet1Title => 'One of you is the detective';

  @override
  String get sv2HowDet1Body =>
      'The game picks one of you to be the detective. The rest play characters from the story, and one of them did it.';

  @override
  String get sv2HowDet2Title => 'Your card and your secret';

  @override
  String get sv2HowDet2Body =>
      'The phone goes round. Each of you reads their card aloud: who they are and what they did. Then they hold and find out whether they are innocent or not.';

  @override
  String get sv2HowDet3Title => 'The detective';

  @override
  String get sv2HowDet3Body =>
      'The detective holds the phone. He questions all of you, runs the turns, and searches the places at his own pace.';

  @override
  String get sv2HowDet4Title => 'The decision';

  @override
  String get sv2HowDet4Body =>
      'Talk as long as you like. Everyone defends themselves with the evidence. At the end the detective picks who did it. Right, and the innocents win. Wrong, and the killer wins.';

  @override
  String get sv2HowAll1Title => 'You are all suspects';

  @override
  String get sv2HowAll1Body =>
      'Each of you takes a character from the story. One of you did it, and nobody knows who, not even them.';

  @override
  String get sv2HowAll2Title => 'Meet the characters';

  @override
  String get sv2HowAll2Body =>
      'Each of you reads their card aloud: who they are and what they did.';

  @override
  String get sv2HowAll3Title => 'Search';

  @override
  String get sv2HowAll3Body =>
      'You have three searches. Choose the places together and read aloud what you find.';

  @override
  String get sv2HowAll4Title => 'Agree';

  @override
  String get sv2HowAll4Body =>
      'Talk as long as you like, then agree on one. If you are right, you all win.';

  @override
  String get sv2HowSolo1Title => 'You are the detective';

  @override
  String get sv2HowSolo1Body =>
      'You play the story\'s detective. Four suspects are in front of you, and one of them did it.';

  @override
  String get sv2HowSolo2Title => 'Search';

  @override
  String get sv2HowSolo2Body =>
      'Read each card, then pick three places to search.';

  @override
  String get sv2HowSolo3Title => 'Your decision';

  @override
  String get sv2HowSolo3Body => 'Pick who did it, why, and how.';

  @override
  String get sv2CastTitle => 'Who plays whom';

  @override
  String get sv2Detective => 'The detective';

  @override
  String get sv2CastDetNote =>
      'Who did it does not show here. Each of you finds out alone.';

  @override
  String get sv2CastAllNote =>
      'One of you did it. Nobody knows who, not even them.';

  @override
  String get sv2CastDetGo => 'Pass the phone';

  @override
  String get sv2CastAllGo => 'Meet the characters';

  @override
  String sv2PassCount(int i, int n) {
    return '$i of $n';
  }

  @override
  String get sv2PassTo => 'The phone goes to';

  @override
  String get sv2LookAway => 'Everyone else looks away until they finish';

  @override
  String sv2IAm(String name) {
    return 'I\'m $name, open';
  }

  @override
  String get sv2ReadAloudM => 'Read this aloud';

  @override
  String get sv2ReadAloudF => 'Read this aloud';

  @override
  String get sv2GoalLabel => 'Goal';

  @override
  String get sv2HoldSecretM => 'Hold to see your secret';

  @override
  String get sv2HoldSecretF => 'Hold to see your secret';

  @override
  String get sv2HoldWhenM => 'when you have finished reading';

  @override
  String get sv2HoldWhenF => 'when you have finished reading';

  @override
  String get sv2InnocentM => 'You are innocent';

  @override
  String get sv2InnocentF => 'You are innocent';

  @override
  String get sv2InnocentSubM => 'Help the detective find who did it';

  @override
  String get sv2InnocentSubF => 'Help the detective find who did it';

  @override
  String get sv2KillerM => 'You are the killer';

  @override
  String get sv2KillerF => 'You are the killer';

  @override
  String get sv2KillerSubM => 'You may twist the truth';

  @override
  String get sv2KillerSubF => 'You may twist the truth';

  @override
  String sv2PartnerIsM(String name) {
    return 'Your partner: $name';
  }

  @override
  String sv2PartnerIsF(String name) {
    return 'Your partner: $name';
  }

  @override
  String get sv2PartnerM => 'You are the partner';

  @override
  String get sv2PartnerF => 'You are the partner';

  @override
  String sv2KillerIsM(String name) {
    return 'The killer: $name';
  }

  @override
  String sv2KillerIsF(String name) {
    return 'The killer: $name';
  }

  @override
  String get sv2SecretDetective => 'You are the detective';

  @override
  String get sv2SecretDetectiveSub => 'No secret for you';

  @override
  String get sv2HidePass => 'Hide and pass the phone';

  @override
  String get sv2HideToDetective => 'Hide and give the phone to the detective';

  @override
  String sv2IntroCount(int i, int n) {
    return 'Meet them · $i of $n';
  }

  @override
  String sv2IntroReader(String name) {
    return '$name reads';
  }

  @override
  String get sv2ToTable => 'To the table';

  @override
  String sv2DeskDetective(String name) {
    return 'Detective\'s desk · $name';
  }

  @override
  String get sv2DeskTable => 'The table';

  @override
  String sv2DeskSolo(String name) {
    return 'You are $name';
  }

  @override
  String get sv2Replay => 'Hear the opening again';

  @override
  String get sv2ReadToAll => 'Read to everyone';

  @override
  String get sv2ReadTogether => 'Read together';

  @override
  String get sv2WhatYouKnow => 'What you know';

  @override
  String get sv2TapToRead => 'Tap anyone to read their card';

  @override
  String sv2SearchesLeft(int left, int total) {
    return 'Searches · $left of $total left';
  }

  @override
  String get sv2Search => 'Search';

  @override
  String get sv2Searched => 'Searched';

  @override
  String get sv2Decide => 'My decision';

  @override
  String get sv2Agree => 'We agree on one';

  @override
  String get sv2BonusSearch => 'One more search (watch an ad)';

  @override
  String get sv2FoundTitle => 'Read what you found aloud';

  @override
  String get sv2Back => 'Back';

  @override
  String get sv2DecisionDetective => 'The detective\'s decision';

  @override
  String get sv2DecisionTable => 'Our decision';

  @override
  String get sv2DecisionSolo => 'Your decision';

  @override
  String get sv2DecisionFree => 'Who did it? Pick freely, no need to say why.';

  @override
  String get sv2Who => 'Who did it?';

  @override
  String get sv2Why => 'Why?';

  @override
  String get sv2How => 'How?';

  @override
  String sv2Confirm(String name) {
    return 'Confirm: $name';
  }

  @override
  String get sv2PickSomeone => 'Pick someone';

  @override
  String sv2RevealWho(String name) {
    return 'Who did it: $name';
  }

  @override
  String sv2RevealPlayedBy(String player) {
    return '$player was playing this character';
  }

  @override
  String sv2RevealWith(String name) {
    return 'With them: $name';
  }

  @override
  String get sv2SeeResult => 'See the result';

  @override
  String get sv2DetectiveWon => 'The detective won';

  @override
  String get sv2KillerEscaped => 'The killer got away';

  @override
  String get sv2TableWon => 'You got it!';

  @override
  String get sv2TableLost => 'It slipped past you';

  @override
  String get sv2SoloWon => 'Solved';

  @override
  String get sv2SoloLost => 'Not this time';

  @override
  String get sv2SoloClose => 'So close';

  @override
  String get sv2Dealing => 'Setting up the table…';

  @override
  String get sv2HubTitle => 'Cases';

  @override
  String get sv2HubOpen => 'Not solved yet';

  @override
  String get sv2HubPlayersAll => '1 to 10';

  @override
  String sv2HubPlayersFrom(String n) {
    return 'Solo, or $n to 10';
  }

  @override
  String get sv2LengthQ1 => 'About a quarter of an hour';

  @override
  String get sv2LengthQ2 => 'About half an hour';

  @override
  String get sv2LengthQ3 => 'About three quarters of an hour';

  @override
  String get sv2LengthQ4 => 'About an hour';

  @override
  String get sv2LengthQ5 => 'About an hour and a quarter';

  @override
  String get sv2LengthQ6 => 'About an hour and a half';

  @override
  String sv2PickRight(String name) {
    return 'The pick was $name, and it was right.';
  }

  @override
  String sv2PickWrong(String name, String culprit) {
    return 'The pick was $name, but it was $culprit.';
  }

  @override
  String sv2ResultMotive(String label) {
    return 'Why: $label';
  }

  @override
  String sv2ResultMethod(String label) {
    return 'How: $label';
  }

  @override
  String get sv2RoleDetective => 'Detective';

  @override
  String get sv2RoleKillerM => 'Killer';

  @override
  String get sv2RoleKillerF => 'Killer';

  @override
  String get sv2RolePartnerM => 'Partner';

  @override
  String get sv2RolePartnerF => 'Partner';

  @override
  String get sv2RoleInnocentM => 'Innocent';

  @override
  String get sv2RoleInnocentF => 'Innocent';

  @override
  String get sv2RoleCulpritM => 'Did it';

  @override
  String get sv2RoleCulpritF => 'Did it';

  @override
  String get sv2PlayAgain => 'Play again (it changes)';

  @override
  String get sv2OtherCase => 'Another case';

  @override
  String get sv2ExitTitle => 'Leave this case?';

  @override
  String get sv2ExitBody => 'This table will be lost.';

  @override
  String get sv2ExitYes => 'Leave';

  @override
  String get sv2ExitNo => 'Stay';

  @override
  String get silencedCannotVoteFemale =>
      'You are silenced today — you cannot vote';

  @override
  String confrontationC1Female(String x, String y) {
    return 'You said you suspected $x, and you voted for $y.';
  }

  @override
  String get confrontationC4Female =>
      'Nobody has suspected you once. Why do you think that is?';

  @override
  String confrontationC5Female(String x, int count) {
    return 'You and $x voted the same way $count times. Coincidence?';
  }

  @override
  String get confrontationC6Female =>
      'You have talked the least of anyone. Anything to say?';

  @override
  String get confrontationC7Female =>
      'The last person to die suspected you. Your answer?';

  @override
  String confrontationC8Female(String x) {
    return 'You whisper to $x every day. Why him in particular?';
  }

  @override
  String get pushEnableFailed =>
      'Couldn\'t turn on notifications on this device';

  @override
  String get friendRemove => 'Remove from friends';

  @override
  String friendRemoveConfirm(String name) {
    return 'Remove $name from your friends?';
  }

  @override
  String get friendRemoveYes => 'Remove';

  @override
  String get inAppBrowserTitle => 'Open the game in your browser';

  @override
  String get inAppBrowserBody =>
      'Google doesn\'t allow signing in inside this app. Open the link in Chrome or Safari and continue there, or use email here.';

  @override
  String get inAppBrowserChrome => 'Open in Chrome';

  @override
  String get inAppBrowserCopy => 'Copy link';

  @override
  String get inAppBrowserCopied => 'Link copied';

  @override
  String get playRibbonText => 'Play it in the app: faster, with notifications';

  @override
  String get playRibbonOpen => 'Google Play';

  @override
  String get playRibbonClose => 'Close';

  @override
  String get addToHomeTitle => 'Keep the game on your screen';

  @override
  String get addToHomeBody =>
      'It opens like an app, without the browser bar, and without hunting for the link.';

  @override
  String get addToHomeStep1 => 'Tap the Share button below';

  @override
  String get addToHomeStep2 => 'Choose \"Add to Home Screen\"';

  @override
  String get addToHomeStep3 => 'Open it from the Mafia Master icon';

  @override
  String get addToHomeDone => 'Got it';

  @override
  String get keyFloor => 'Take the floor';

  @override
  String get keyConfirm => 'Confirm';

  @override
  String get keyMic => 'Mic';

  @override
  String get keyClose => 'Close';

  @override
  String get keyChoose => 'Choose';

  @override
  String get keyBack => 'Back';

  @override
  String get beforeStartTitle => 'Before you start';

  @override
  String get beforeStartLine1 =>
      'Each player holds their name, sees their role alone, and the card closes by itself. Then they hand the phone to the next one.';

  @override
  String get beforeStartLine2 =>
      'At night the phone goes round everyone still in the game, even those with no night action, so nobody can tell who did what.';

  @override
  String get beforeStartLine3 =>
      'The Citizen picks someone they suspect. The pick kills nobody and protects nobody, but if the Citizen dies that night, the morning may say who they suspected.';

  @override
  String get beforeStartLine4 =>
      'In the morning you talk, then vote someone out.';

  @override
  String get beforeStartLine5 =>
      'A player who is out of the game does not vote.';

  @override
  String get beforeStartGo => 'Let\'s start';

  @override
  String get modeStoriesSoonName => 'Stories';

  @override
  String get modeStoriesSoon => 'Soon';

  @override
  String get reactionSlowDown => 'Easy, one at a time';

  @override
  String get profileEditHint => 'Change your name or character';

  @override
  String profileEditHintTitled(String title) {
    return '$title · Change your name or character';
  }

  @override
  String get profileStatHere => 'Matches here';

  @override
  String get profileStatOnlineMatches => 'Online matches';

  @override
  String profileVoteAccuracy(int percent) {
    return 'Your vote accuracy: $percent%';
  }

  @override
  String profileVoteAccuracyDetail(int onMafia, int votes) {
    return '$onMafia of $votes votes you cast as town landed on the mafia';
  }

  @override
  String get profileStatCoins => 'Coins';

  @override
  String profileLevel(int level) {
    return 'Level $level';
  }

  @override
  String profileLevelXp(int xp, int next) {
    return '$xp of $next XP';
  }

  @override
  String profileRecordOnline(int won, int played) {
    return 'Online: won $won of $played';
  }

  @override
  String profileRecordWins(int won, int played) {
    return '$won of $played';
  }

  @override
  String get profileRecordTown => 'With the town';

  @override
  String get profileRecordMafia => 'With the mafia';

  @override
  String profileRecordFavourite(String role) {
    return 'Most played role: $role';
  }

  @override
  String get profileRecordRecent => 'Latest results';

  @override
  String get profileRecordWon => 'Won';

  @override
  String get profileRecordLost => 'Lost';

  @override
  String profileFriendsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count friends',
      one: '1 friend',
      zero: 'None yet',
    );
    return '$_temp0';
  }

  @override
  String get profileLastMatchToday => 'Last match today';

  @override
  String get profileLastMatchYesterday => 'Last match yesterday';

  @override
  String profileLastMatchDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Last match $count days ago',
    );
    return '$_temp0';
  }

  @override
  String get profileNoMatches => 'No matches yet';

  @override
  String get profileAccountGoogle => 'Signed in with Google';

  @override
  String get profileAccountEmail => 'Signed in with email';

  @override
  String get friendsSheetTitle => 'Friends';

  @override
  String get friendsSearchHint => 'Search any player by name or username';

  @override
  String friendsRequestsCount(int count) {
    return 'Friend requests ($count)';
  }

  @override
  String friendsYoursCount(int count) {
    return 'Your friends ($count)';
  }

  @override
  String get friendsEmpty => 'No friends yet';

  @override
  String get titlesEmpty => 'No titles yet';

  @override
  String get accountGuestIntro =>
      'You are playing as a guest. If you sign up, your things and coins stay with you on any phone.';

  @override
  String get accountContinueGoogle => 'Continue with Google';

  @override
  String get accountWithEmail => 'With email';

  @override
  String get accountNotNow => 'Not now';

  @override
  String get nightLineMafia =>
      'Pick a player to kill tonight. If you split, the most-voted dies.';

  @override
  String get nightLineSilencer =>
      'Pick one player to silence. They cannot vote tomorrow.';

  @override
  String get nightLineDoctor =>
      'Pick a player to protect. Not the same one two nights.';

  @override
  String get nightLineDetective =>
      'Pick one player to check tonight. You will see the result.';

  @override
  String get nightLineElder =>
      'Pick one player you doubt, or leave tonight with no pick.';

  @override
  String get nightLineSniper =>
      'You have one bullet. If you pick someone tonight, it fires.';

  @override
  String get nightLineSniperSpent =>
      'The bullet is gone. Tonight\'s pick is only a suspicion.';

  @override
  String get nightLineCitizen =>
      'Nothing to pick tonight. Wait until the day comes.';

  @override
  String voteFor(String name) {
    return 'Vote for $name';
  }

  @override
  String get revoteBanner => 'Revote between the tied players';

  @override
  String revoteSlot(String names) {
    return 'You can only pick $names. If they tie again, nobody goes out.';
  }

  @override
  String get revoteNamesJoiner => ' or ';

  @override
  String lobbyRoomHeader(String code) {
    return 'Room $code';
  }

  @override
  String get lobbyMoreMenu => 'More';

  @override
  String lobbyWaitingForPlayers(int min) {
    return 'Waiting for more players. At least $min needed.';
  }

  @override
  String get rolesRuleOne => 'One only';

  @override
  String rolesRuleFrom(int count) {
    return 'From $count';
  }

  @override
  String get rolesRuleRest => 'The rest';

  @override
  String get rolesOwnedSeal => 'Yours';

  @override
  String rolesTownCount(int count) {
    return 'Town $count';
  }

  @override
  String rolesMafiaCount(int count) {
    return 'Mafia $count';
  }

  @override
  String get roleTeamTown => 'With the town';

  @override
  String get roleTeamMafia => 'With the Mafia';

  @override
  String get rolesSheetMinPlayers => 'players at least';

  @override
  String get rolesSheetMax => 'most in a match';

  @override
  String get rolesSheetNow => 'in this match';

  @override
  String get rolesSheetAdd => 'Add to the match';

  @override
  String get rolesSheetRemove => 'Not this match';

  @override
  String get rolesSheetMore => 'One more';

  @override
  String get rolesSheetLess => 'One less';

  @override
  String rolesOpenCard(String name) {
    return 'Open the $name card';
  }

  @override
  String get lobbyDeckTitle => 'The cards to deal';

  @override
  String get lobbyDeckEdit => 'Edit';

  @override
  String get lobbyDeckDone => 'Done';

  @override
  String get lobbyDeckFollows =>
      'If someone joins or leaves, the citizens adjust by themselves.';

  @override
  String get lobbyDeckReset =>
      'Your split no longer fits this table, so the suggested one is back.';

  @override
  String get vaultMineTitle => 'My vault';

  @override
  String get vaultMineSub => 'Everything you own, and where each one works';

  @override
  String get vaultAllOpen => 'All open';

  @override
  String get vaultRolesTitle => 'My roles';

  @override
  String get vaultRolesWhere =>
      'They join a match from the deal, on one phone and online. Cards are dealt at random like any role.';

  @override
  String get vaultNarratorTitle => 'Narrator';

  @override
  String vaultNarratorNow(Object name) {
    return 'Narrating now: $name';
  }

  @override
  String get vaultNarratorWhereLocal => 'Narrates your one-phone games';

  @override
  String get vaultNarratorWhereRoom =>
      'And narrates for everyone in your online room';

  @override
  String get vaultNarratorPick => 'Make this the narrator';

  @override
  String get vaultNarratorIsNow => 'This one narrates now';

  @override
  String get vaultListenNight => 'The night line';

  @override
  String get vaultRoomTitle => 'Room atmosphere';

  @override
  String get vaultRoomPick => 'Dress my room with it';

  @override
  String get vaultRoomIsNow => 'Your room wears it now';

  @override
  String get vaultRoomWhere =>
      'Everyone in your room sees it, on one phone and online, never at night.';

  @override
  String get vaultLookTitle => 'My look';

  @override
  String get vaultLookSeen => 'This is how people see you';

  @override
  String get vaultLookFrame => 'Frame';

  @override
  String get vaultLookPlate => 'Nameplate';

  @override
  String get vaultLookNone => 'None';

  @override
  String get vaultLookWhere =>
      'Shown at the table, on your profile, to friends and on the result.';

  @override
  String get vaultToolsTitle => 'Tool bag';

  @override
  String vaultToolsCount(int count) {
    return '$count tools';
  }

  @override
  String get vaultToolsUnlimited => 'Unlimited';

  @override
  String get vaultToolsWhere =>
      'Used inside online matches, each tool in its moment.';

  @override
  String vaultToolLeft(int count) {
    return '$count left';
  }

  @override
  String get vaultToolPhaseDiscuss => 'In discussion';

  @override
  String get vaultToolPhaseVote => 'At the vote';

  @override
  String get vaultToolPhaseNight => 'At night';

  @override
  String get vaultToolPhaseDead => 'After you are out';

  @override
  String get vaultNothingHere =>
      'Nothing here yet. You will find it in the shop.';

  @override
  String vaultRolesActive(int count, int total) {
    return '$count of $total owned';
  }

  @override
  String get entranceTonight => 'Tonight, in';

  @override
  String get entranceNarratedBy => 'Told by';

  @override
  String get entranceTapToGo => 'Tap to continue';

  @override
  String get toolBagNow => 'Usable now';

  @override
  String get toolBagLater => 'Opens later';

  @override
  String get toolBagNothingNow =>
      'No tool fits this moment. See below what opens later.';

  @override
  String get adminReviewTitle => 'Owner review';

  @override
  String get adminReviewOverview => 'Overview';

  @override
  String get adminReviewPlayers => 'Players';

  @override
  String get adminReviewRooms => 'Rooms';

  @override
  String get adminReviewStore => 'Store';

  @override
  String get adminReviewConfig => 'Config';

  @override
  String get adminReviewPush => 'Push';

  @override
  String get adminReviewTesters => 'Testers';

  @override
  String get adminReviewUsage => 'Usage';

  @override
  String get adminUsageNewAccounts => 'New accounts';

  @override
  String get adminUsageOnlinePlayers => 'Online players';

  @override
  String get adminUsageOnlineMatches => 'Online matches';

  @override
  String adminUsageAds(int paid, int asked) {
    return 'Rewarded ads: $paid paid of $asked';
  }

  @override
  String get adminUsageEvents => 'From devices';

  @override
  String get adminReviewSearch => 'Search display name';

  @override
  String get adminReviewEmpty => 'Nothing to show';

  @override
  String get adminReviewError => 'Could not load review data';

  @override
  String get adminReviewRetry => 'Retry';

  @override
  String get adminReviewAllAccess => 'All access';

  @override
  String get adminReviewGrants => 'All-access grants';

  @override
  String get adminReviewAccountsTotal => 'Accounts total';

  @override
  String get adminReviewAccountsNew7d => 'New accounts (7 days)';

  @override
  String get adminReviewSignedIn7d => 'Signed in (7 days)';

  @override
  String get adminReviewRoomsOpen => 'Open rooms';

  @override
  String get adminReviewMatches7d => 'Matches (7 days)';

  @override
  String get adminReviewMatchesEver => 'Matches ever';

  @override
  String get adminReviewPushTokens => 'Push tokens';

  @override
  String get adminReviewSafetyOpen => 'Open safety reports';

  @override
  String get adminReviewPendingItems => 'Pending items';

  @override
  String get adminReviewCreated => 'Created';

  @override
  String get adminReviewLastSignIn => 'Last sign in';

  @override
  String get adminReviewLevel => 'Level';

  @override
  String get adminReviewStatus => 'Status';

  @override
  String get adminReviewPhase => 'Phase';

  @override
  String get adminReviewPlayerCount => 'Players';

  @override
  String get adminReviewHost => 'Host';

  @override
  String get adminReviewKind => 'Kind';

  @override
  String get adminReviewPrice => 'Coins';

  @override
  String get adminReviewActive => 'Active';

  @override
  String get adminReviewOwners => 'Owners';

  @override
  String get adminReviewSince => 'Since';

  @override
  String get adminReviewCount => 'Count';

  @override
  String get adminReviewAppConfig => 'App config';

  @override
  String get adminReviewEconomyConfig => 'Economy config';

  @override
  String get adminReviewYes => 'Yes';

  @override
  String get adminReviewNo => 'No';

  @override
  String confrontationC12(String x, String xg) {
    String _temp0 = intl.Intl.selectLogic(xg, {
      'female': 'she was',
      'other': 'he was',
    });
    return 'You named $x on day one, and $_temp0 not Mafia. Do you still see it the same way?';
  }

  @override
  String confrontationC12Female(String x, String xg) {
    String _temp0 = intl.Intl.selectLogic(xg, {
      'female': 'she was',
      'other': 'he was',
    });
    return 'You named $x on day one, and $_temp0 not Mafia. Do you still see it the same way?';
  }

  @override
  String confrontationC13(String x, String xg) {
    String _temp0 = intl.Intl.selectLogic(xg, {
      'female': 'she was',
      'other': 'he was',
    });
    return 'You whispered to $x yesterday, and $_temp0 killed in the night. What did you say?';
  }

  @override
  String confrontationC13Female(String x, String xg) {
    String _temp0 = intl.Intl.selectLogic(xg, {
      'female': 'she was',
      'other': 'he was',
    });
    return 'You whispered to $x yesterday, and $_temp0 killed in the night. What did you say?';
  }

  @override
  String confrontationC14(String x, String xg) {
    String _temp0 = intl.Intl.selectLogic(xg, {
      'female': 'she was',
      'other': 'he was',
    });
    return 'You were whispering to $x, and $_temp0 Mafia. What is between you two?';
  }

  @override
  String confrontationC14Female(String x, String xg) {
    String _temp0 = intl.Intl.selectLogic(xg, {
      'female': 'she was',
      'other': 'he was',
    });
    return 'You were whispering to $x, and $_temp0 Mafia. What is between you two?';
  }

  @override
  String get bugReportTitle => 'Report a problem';

  @override
  String get bugReportIntro => 'Tell us what happened. We’ll reply by email.';

  @override
  String get bugReportDescription => 'What happened?';

  @override
  String get bugReportEmail => 'Your email';

  @override
  String get bugReportMode => 'How were you playing?';

  @override
  String get bugReportModeTable => 'In person';

  @override
  String get bugReportModeOnline => 'Online';

  @override
  String get bugReportPhase => 'Where were you?';

  @override
  String get bugReportPhaseSetup => 'Before the match';

  @override
  String get bugReportPhaseNight => 'Night';

  @override
  String get bugReportPhaseDay => 'Day and discussion';

  @override
  String get bugReportPhaseVote => 'Voting';

  @override
  String get bugReportPhaseEnd => 'End of the match';

  @override
  String get bugReportPhaseStore => 'Store';

  @override
  String get bugReportPhaseSettings => 'Settings';

  @override
  String get bugReportRoomCode => 'Room code (optional)';

  @override
  String get bugReportTooShort =>
      'Describe the problem in at least 10 characters.';

  @override
  String get bugReportTooLong => 'Use up to 1500 characters.';

  @override
  String get bugReportInvalidEmail => 'Enter a valid email address.';

  @override
  String get bugReportRetry =>
      'Couldn’t send the report. Check your connection and try again.';

  @override
  String get bugReportSend => 'Send report';

  @override
  String get bugReportSending => 'Sending…';

  @override
  String get bugReportThanks =>
      'Thanks for letting us know. We’ll reply by email.';

  @override
  String get bugReportNumber => 'Report number';

  @override
  String get feedbackTitle => 'Suggest an improvement';

  @override
  String get feedbackSubtitle => 'Your idea goes straight to the game owner';

  @override
  String get feedbackStep1 => 'Choose the suggestion type from the pictures.';

  @override
  String get feedbackStep2 =>
      'Write what you want changed or added, in your own words.';

  @override
  String get feedbackStep3 =>
      'Tap Send. The game owner reads every suggestion personally.';

  @override
  String get feedbackRoles => 'Roles';

  @override
  String get feedbackOnline => 'Online';

  @override
  String get feedbackStore => 'Store';

  @override
  String get feedbackLook => 'Look';

  @override
  String get feedbackIdea => 'New idea';

  @override
  String get feedbackProblem => 'Problem';

  @override
  String get feedbackHint => 'Write your suggestion here';

  @override
  String get feedbackSend => 'Send';

  @override
  String get feedbackSentTitle => 'Suggestion sent';

  @override
  String get feedbackSentLine =>
      'The game owner reads every suggestion personally.';

  @override
  String get feedbackDone => 'Done';

  @override
  String get feedbackRateLimited =>
      'Send another suggestion in a little while.';

  @override
  String get feedbackError => 'Didn\'t send. Try again.';

  @override
  String get feedbackAdminTitle => 'Suggestions';

  @override
  String get feedbackFilterAll => 'All';

  @override
  String get feedbackFilterNew => 'New';

  @override
  String get feedbackFilterRead => 'Read';

  @override
  String get feedbackFilterPlanned => 'Planned';

  @override
  String get feedbackBuild => 'Build';

  @override
  String get accountMemoryBefore => 'Previously signed in with';

  @override
  String get accountMemoryRemove => 'Remove from this device';

  @override
  String get accountMemoryGoogleFailed =>
      'Could not sign in with Google. Try again.';

  @override
  String get suspectAction => 'I suspect them';

  @override
  String get suspectClear => 'Take it back';

  @override
  String suspectCount(int count) {
    return '$count suspect them';
  }

  @override
  String suspectCountShort(int count) {
    return '$count';
  }

  @override
  String get suspectFailed => 'Your suspicion did not go through. Try again.';

  @override
  String rolesWaitSeats(int count) {
    return 'Joins at $count players';
  }

  @override
  String roomRoleNeedsBiggerRoom(int count) {
    return 'This role needs $count players. Make the room bigger for it to join the match.';
  }

  @override
  String get roomSilencerHint =>
      'One of the Mafia silences instead of killing. A split with one Mafioso gets a second automatically.';

  @override
  String get roomLookSection => 'The look of the room';

  @override
  String get roomLookMore => 'Get more in the store';

  @override
  String get lobbyMyLook => 'My look and tools';

  @override
  String lobbyLookItem(String label, String value) {
    return '$label: $value';
  }

  @override
  String get roomRolesBasic => 'The basic roles only';

  @override
  String get roomVoiceOn => 'On';

  @override
  String get roomVoiceOff => 'Off';

  @override
  String roomInfoOn(int count) {
    return '$count of 4 on';
  }

  @override
  String roomPlaySummary(int seconds, int minutes, String mode) {
    return 'Talk ${seconds}s · discussion $minutes min · $mode';
  }

  @override
  String get onlineRoomClosedByHost => 'The host closed the room.';

  @override
  String get firstRunAccountTitle =>
      'Sign in so your name and coins stay with you';

  @override
  String get firstRunAccountNote =>
      'Had an account before? You come back under your old name, no questions asked.';

  @override
  String get firstRunGuestPlain => 'Play as a guest, no account';

  @override
  String firstRunWelcomeBack(String name) {
    return 'Welcome back, $name';
  }

  @override
  String get firstRunWelcomeBackHint =>
      'We found your account. Your name, coins and level are just as you left them.';

  @override
  String get firstRunLetsPlay => 'Let\'s play';

  @override
  String get firstRunSameName =>
      'The same name on the phone and the website. We will not ask again.';

  @override
  String get firstRunNameVisible => 'The name people see';

  @override
  String get firstRunNameLater => 'You can change it later in your profile.';

  @override
  String get firstRunHandleLabel => 'Your username';

  @override
  String get firstRunHandleHint =>
      'Your username is fixed and only yours. Friends find you by it anywhere.';

  @override
  String get firstRunHandleTaken => 'That username is taken, try another.';

  @override
  String get firstRunHandleInvalid =>
      '3 to 20 letters, digits or _ with no spaces.';

  @override
  String get micOpenSettings => 'Open settings';

  @override
  String get micOffTitle => 'Your mic is off — nobody can hear you';

  @override
  String get micOffBody =>
      'The whole game is talk. Turn on your mic to defend yourself and accuse others.';

  @override
  String get micOffAction => 'Turn on the mic';

  @override
  String get micOffWebHint =>
      'Tap the lock next to the address and allow the microphone.';

  @override
  String get micOffSettingsHint =>
      'The phone will not ask again: open Settings, then Permissions, then Microphone, and choose Allow.';

  @override
  String get feedbackSignInTitle => 'Tell us what you think';

  @override
  String get feedbackSignInLine =>
      'Sign in first so we know who sent it and can reply.';

  @override
  String get feedbackSignedIn => 'Signed in';

  @override
  String get feedbackTooShort =>
      'Write a full sentence, at least 3 words, so we understand the problem.';

  @override
  String get accountSaveGoogle => 'Sign in with Google';

  @override
  String get accountSaveEmail => 'Or with email';

  @override
  String get guestCardTitle => 'Save your name and coins';

  @override
  String get homeRoomReturnTitle => 'Your room is still on';

  @override
  String get homeRoomReturnAction => 'Back to your room';

  @override
  String get guestCardLine =>
      'You are playing as a guest. If you delete the game or change phones you lose everything. Sign in in a second and it all stays with you.';

  @override
  String get guestCardClose => 'Close';

  @override
  String get guestStatusLine => 'Guest — not signed in';

  @override
  String get profileHandleLocked =>
      'Your username is fixed and nobody else can take it.';

  @override
  String get backAgainToExit => 'Press back again to leave the game';

  @override
  String get onlineNobodyWaiting => 'Nobody is waiting right now';

  @override
  String get onlineShareWithFriends => 'Send to your friends';

  @override
  String get onlineRemindMe => 'Remind me when people gather';

  @override
  String get onlineRemindOn => 'We\'ll tell you when people gather';

  @override
  String get ratingTitle => 'What do you think of the game?';

  @override
  String ratingStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stars',
      one: '1 star',
    );
    return '$_temp0';
  }

  @override
  String get ratingHint => 'Anything to add? (optional)';

  @override
  String get ratingThanks => 'Thanks!';

  @override
  String get adminRatingsTitle => 'Star ratings';

  @override
  String get adminRatingsCount => 'Ratings in total';

  @override
  String get adminRatingsAvg7 => 'Average, last 7 days';

  @override
  String get adminRatingsAvg30 => 'Average, last 30 days';

  @override
  String get queueTitle => 'Finding people for you';

  @override
  String queueOf(int total) {
    return 'of $total';
  }

  @override
  String get queueCanClose =>
      'You can close the app. We\'ll notify you as soon as the room is full.';

  @override
  String get queueKeepOpen =>
      'Keep the app open, or turn on notifications so we can tell you when the room is full.';

  @override
  String get queueTurnOnPush => 'Turn on notifications';

  @override
  String get queueInvite => 'Invite your friends';

  @override
  String get queueLeave => 'Leave the queue';

  @override
  String get queueReadyTitle => 'The room is full!';

  @override
  String get queueReadyCount => 'ready';

  @override
  String queueTimeLeft(String time) {
    return '$time left';
  }

  @override
  String get queueReadyYes => 'I\'m ready';

  @override
  String get queueReadyNo => 'Not now';

  @override
  String get queueWaitingOthers => 'You said ready. Waiting for the others.';

  @override
  String get playNightAt => 'Game night at 9';

  @override
  String playNightLeft(String time) {
    return '$time to go';
  }

  @override
  String playNightComing(int count) {
    return '$count said they\'re coming';
  }

  @override
  String get playNightRemind => 'Remind me';

  @override
  String get playNightReminded => 'We\'ll remind you';

  @override
  String get playNightLive => 'Game night is on';

  @override
  String playNightQueue(int count) {
    return '$count in the queue now';
  }

  @override
  String get playNightEnter => 'Join';

  @override
  String get friendHandleLine => 'Send a friend request to this username';

  @override
  String get friendHandleSent => 'Request sent';

  @override
  String get friendHandleRefused =>
      'You can\'t send a request to this username';

  @override
  String get friendLimitReached => 'You\'ve reached today\'s request limit';

  @override
  String get friendPingAction => 'Let\'s play?';

  @override
  String friendPingSent(String name) {
    return '«Let\'s play?» sent to $name';
  }

  @override
  String get friendPingDelivered => 'Sent';

  @override
  String get friendPingLimit => 'You\'ve asked 3 times today. Try tomorrow.';

  @override
  String get friendPingsTitle => 'From your friends';

  @override
  String friendPingAsks(String name) {
    return '$name asks: let\'s play?';
  }

  @override
  String friendPingReply(String name, String answer) {
    return '$name: $answer';
  }

  @override
  String get friendPingComing => 'Coming';

  @override
  String get friendPingFiveMin => '5 minutes';

  @override
  String get friendPingNotNow => 'Not now';

  @override
  String get friendProfileOpen => 'Your history';

  @override
  String get friendTogetherTitle => 'You two';

  @override
  String get friendStatTogether => 'played together';

  @override
  String get friendStatWonTogether => 'won together';

  @override
  String get friendStatFooledMe => 'fooled you';

  @override
  String friendMafiaShare(int percent) {
    return 'Was Mafia in $percent% of their matches';
  }

  @override
  String get friendStatsNote => 'Finished online matches only.';

  @override
  String friendShareHandle(String handle) {
    return 'Add me in Mafia Master: @$handle';
  }

  @override
  String get friendShareHandleAction => 'Share your username';

  @override
  String get friendWhoCanAdd => 'Who can send you a friend request';

  @override
  String get friendWhoEveryone => 'Everyone';

  @override
  String get friendWhoTablemates => 'People I played with';

  @override
  String get friendWhoNobody => 'Nobody';

  @override
  String get friendShowOnline => 'Friends see me online';

  @override
  String get friendsTabList => 'Friends';

  @override
  String get friendsTabNews => 'News';

  @override
  String get friendSuggestions => 'People you may know';

  @override
  String friendMutual(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mutual friends',
      one: '1 mutual friend',
    );
    return '$_temp0';
  }

  @override
  String get crewTitle => 'Crews';

  @override
  String get groupNew => 'New crew';

  @override
  String get groupEdit => 'Edit';

  @override
  String get groupInvite => 'Invite the crew';

  @override
  String get groupName => 'Crew name';

  @override
  String groupMembers(int count) {
    return '$count of your friends';
  }

  @override
  String get groupSave => 'Save crew';

  @override
  String get groupDelete => 'Delete crew';

  @override
  String get groupInvalid => 'Write a name and pick at least one friend';

  @override
  String get feedWeekTitle => 'Your week';

  @override
  String feedWeekLine(int matches, int wins, int mafia) {
    return '$matches matches · $wins wins · $mafia as Mafia';
  }

  @override
  String feedWeekTopFriend(String name, int count) {
    return 'Played most with: $name ($count)';
  }

  @override
  String get feedBoardTitle => 'This week\'s board';

  @override
  String get feedBoardYou => 'You';

  @override
  String feedBoardWins(int count) {
    return '$count wins';
  }

  @override
  String get feedNewsTitle => 'Friends\' news';

  @override
  String get feedEmpty =>
      'No news yet. When a friend wins or reaches a new rank, you\'ll see it here.';

  @override
  String feedWinStreak(String name, int count) {
    return '$name won $count matches in a row';
  }

  @override
  String feedRankUp(String name, String title) {
    return '$name reached the rank «$title»';
  }

  @override
  String get friendShareActivity => 'My news shows to my friends';

  @override
  String get peopleTitle => 'Players';

  @override
  String get peopleMore => 'Show more';

  @override
  String get peopleFailed => 'Search isn\'t working right now, try again';

  @override
  String get peopleOnline => 'Online now';

  @override
  String get peopleInLobby => 'In a room now';

  @override
  String get peopleFriend => 'Friend';

  @override
  String peopleRequestSent(String name) {
    return 'Friend request sent to $name';
  }

  @override
  String peopleNowFriends(String name) {
    return 'You and $name are friends now';
  }

  @override
  String get friendsEmptyHint =>
      'Type a friend\'s name above and send a request';

  @override
  String get crewEmpty =>
      'Make a crew of your friends and invite them all in one tap';

  @override
  String get profileAddFriend => 'Send a friend request';

  @override
  String get profileRequestSent => 'Request sent · waiting for an answer';

  @override
  String get profileAcceptRequest => 'Accept the friend request';

  @override
  String get profileClosed => 'Not taking friend requests right now';

  @override
  String get profileMatches => 'online matches';

  @override
  String get profileWins => 'wins';

  @override
  String get profileUnavailable => 'This profile isn\'t available';
}
