// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Workout Minds';

  @override
  String errorPrefix(Object message) {
    return 'Arre error ho gaya: $message';
  }

  @override
  String get aiGenerate => 'AI se banao';

  @override
  String get aiGeneratorTitle => 'Aaj kya hit karna hai?';

  @override
  String get aiGeneratorHint => 'Jaise: Heavy Chest Day';

  @override
  String get cancel => 'Rehne do';

  @override
  String get generate => 'Banao';

  @override
  String get workoutStarted =>
      'Workout shuru ho gaya hai. Chalo shuru karte hain!';

  @override
  String get workoutComplete => 'Workout poora hua. Shabaash!';

  @override
  String get finishSet => 'SET POORA HUA';

  @override
  String get endWorkout => 'Workout band karo';

  @override
  String get restTime => 'Aaraam ka samay';

  @override
  String get genderTitle => 'Aapka gender kya hai?';

  @override
  String get genderSubtitle => 'Isse hamari AI aapke metrics calculate karegi.';

  @override
  String get genderMale => 'Purush (Male)';

  @override
  String get genderFemale => 'Mahila (Female)';

  @override
  String get welcomeSubtitle =>
      'Aapka AI fitness journey,\nGoogle Drive ke saath securely synced.';

  @override
  String get restoreGoogle => 'Maujooda Backup Restore Karein';

  @override
  String get startFresh => 'Nayi Shuruvaat';

  @override
  String get chooseLanguageSub =>
      'Aap app ko kis bhasha mein use karna chahenge?';

  @override
  String get goalTitle => 'Aapka primary goal kya hai?';

  @override
  String get goalSub => 'AI aapke workouts isi goal par focus karegi.';

  @override
  String get goalWeight => 'Wazan Kam Karna (Lose Weight)';

  @override
  String get goalMuscle => 'Muscle Banana (Build Muscle)';

  @override
  String get goalFit => 'Fit Rehna (Stay Fit)';

  @override
  String get assessTitle => 'Aapki strength test karein';

  @override
  String get assessSub =>
      'Sahi batana! Isse AI aapka starting level decide karegi.';

  @override
  String get assessPushups => 'Ek baar mein max Pushups:';

  @override
  String get assessPullups => 'Ek baar mein max Pull-ups:';

  @override
  String get assessSquats => 'Ek baar mein max Squats:';

  @override
  String get metricsTitle => 'Aapke metrics kya hain?';

  @override
  String get metricsSub => 'Aapka BMI calculate karne ke liye.';

  @override
  String get heightLabel => 'Height (Kadd) - cm';

  @override
  String get weightLabel => 'Weight (Wazan) - kg';

  @override
  String get genderOther => 'Anya / Batana nahi chahte';

  @override
  String get generatingPlan => 'Aapka custom plan ban raha hai...';

  @override
  String get settingsStrengthBaseline => 'Strength Baseline (Taakat)';

  @override
  String get settingsMaxPushups => 'Max Pushups';

  @override
  String get settingsMaxPullups => 'Max Pull-ups';

  @override
  String get settingsMaxSquats => 'Max Squats';

  @override
  String get styleTitle => 'Training Style';

  @override
  String get styleGym => 'Full Gym (Saari Machines)';

  @override
  String get styleDumbbell => 'Home (Sirf Dumbbells/Bands)';

  @override
  String get styleBodyweight => 'Bodyweight (Bina Equipment)';

  @override
  String get styleYoga => 'Yoga aur Stretching';

  @override
  String get aiUsingProfile => 'Aapki profile ke mutaabiq:';

  @override
  String get aiEditProfile => 'Badlein';

  @override
  String get warningWorkoutDeletion =>
      'Yah workout aur iske sabhi purane Execution Logs humesha k liye delete ho jayenge. Ise wapas nahi kiya ja sakta!';

  @override
  String get skip => 'Chhodein (Skip)';

  @override
  String get generateAiPlan => 'AI Plan Banao';

  @override
  String get skipAi => 'Skip karein aur Dashboard par jayein';

  @override
  String get themeTitle => 'App Theme (Rang)';

  @override
  String get themeSystem => 'System Default';

  @override
  String get themeLight => 'Light Mode';

  @override
  String get themeDark => 'Dark Mode';

  @override
  String get builderNameLabel => 'Workout ka Naam';

  @override
  String get builderEmptyMsg => '+ dabayein aur pehli exercise jodein';

  @override
  String get builderAddBtn => 'Exercise Jodein';

  @override
  String get exSets => 'Sets:';

  @override
  String get exReps => 'Reps:';

  @override
  String get exDuration => 'Samay (Duration):';

  @override
  String get exRestSets => 'Sets ke beech aaram:';

  @override
  String get exRestNext => 'Agli exercise se pehle aaram:';

  @override
  String get exTimeBased => 'Time-based Exercise';

  @override
  String get exEquipment => 'Equipment (Zaroori nahi)';

  @override
  String get exTargetWeight => 'Target Wazan';

  @override
  String get exInstructions => 'Instructions aur Tips';

  @override
  String get detailOptimizeBtn =>
      'Feedback ke hisaab se Workout behtar banayein';

  @override
  String get detailOptimizingMsg =>
      'Aapka feedback dekha ja raha hai...\nWorkout update ho raha hai...';

  @override
  String get detailOptimizeSuccess => '✨ Workout successfully update ho gaya!';

  @override
  String get detailNoExercises => 'Is workout mein koi exercise nahi mili.';

  @override
  String detailRestNext(String time) {
    return 'Agli exercise se pehle $time aaram karein';
  }

  @override
  String get detailResume => 'Workout Resume Karein';

  @override
  String get detailStart => 'Workout Shuru Karein';

  @override
  String get detailRestart => 'Workout Phir Se Shuru Karein';

  @override
  String get detailRestartTitle => 'Workout wapas shuru karein?';

  @override
  String get detailEndActiveTitle => 'Chalu workout band karein?';

  @override
  String detailRestartContent(String workout) {
    return 'Kya aap sach mein \"$workout\" ko shuruwat se karna chahte hain?';
  }

  @override
  String detailEndActiveContent(String active, Object target) {
    return 'Kya aap apna chalu workout \"$active\" band karke \"$target\" shuru karna chahte hain?';
  }

  @override
  String get detailEndAndStartBtn => 'Band karein aur Naya Shuru karein';

  @override
  String detailStatExercises(int count) {
    return '$count Exercises';
  }

  @override
  String detailStatSets(int count) {
    return 'Kul $count Sets';
  }

  @override
  String get detailStatEquipment => 'Equipment';

  @override
  String get detailStatVolume => 'Kul Wazan Uthaya';

  @override
  String get detailSummaryTitle => 'Workout ka Summary';

  @override
  String get detailActionEdit => 'Badlein (Edit)';

  @override
  String get detailActionShare => 'Share';

  @override
  String get detailActionDownload => 'Download';

  @override
  String get detailActionDelete => 'Hatao (Delete)';

  @override
  String get planProgress => 'Plan ka Progress';

  @override
  String get planConquered => 'Plan Poora Hua!';

  @override
  String planCompletedOn(String date) {
    return '$date ko poora hua';
  }

  @override
  String get planClaimVictory => 'Jeet ka Jashn Manayein aur Reset Karein';

  @override
  String get planStart => 'Plan Shuru Karein';

  @override
  String get planResume => 'Plan Wapas Shuru Karein';

  @override
  String get planResetTitle => 'Progress Reset Karein?';

  @override
  String get planResetContent =>
      'Isse sabhi din uncheck ho jayenge aur calendar tracking ruk jayegi.';

  @override
  String get planResetBtn => 'Reset Karein';

  @override
  String get planOptimizeBtn =>
      'Feedback ke hisaab se Schedule behtar banayein';

  @override
  String get planSchedule => 'Schedule';

  @override
  String get planRestDay => 'Aaram ka Din';

  @override
  String get planRest => 'Aaram';

  @override
  String planDayLabel(int num) {
    return 'Din\n$num';
  }

  @override
  String get planActionShare => 'Plan Share Karein';

  @override
  String get planActionDownload => 'Device mein Save karein';

  @override
  String get planActionEdit => 'Plan Badlein';

  @override
  String get planActionDelete => 'Plan Hatao';

  @override
  String get planDeleteTitle => 'Plan Delete Karein?';

  @override
  String get planDeleteContent =>
      'Kya aap waqai is plan ko delete karna chahte hain? Aapke individual workouts delete NAHI honge.';

  @override
  String get builderPlanTitle => 'Plan Banayein';

  @override
  String get builderPlanName => 'Plan ka Naam';

  @override
  String get builderPlanNameHint => 'Jaise: 4-Week Shred';

  @override
  String get builderPlanDuration => 'Samay (Duration)';

  @override
  String builderPlanWeeks(int w) {
    return '$w Hafte (Weeks)';
  }

  @override
  String get builderPlanTapDay =>
      'Workout assign karne ke liye kisi bhi din par tap karein:';

  @override
  String builderAssignDay(int num) {
    return 'Din $num Assign Karein';
  }

  @override
  String get searchWorkoutsHint => 'Workouts dhoondein...';

  @override
  String countdownDay(int num) {
    return 'Din $num';
  }

  @override
  String get countdownProjectionTitle => 'Plan ka Anuman';

  @override
  String countdownProjectionText(String date) {
    return 'Agar aap aise hi chalte rahe, toh aapka plan is din poora hoga:\n$date';
  }

  @override
  String get countdownSeconds => 'Shuru hone mein seconds...';

  @override
  String get countdownSkip => 'Timer Chhodein aur Shuru Karein';

  @override
  String get countdownCancel => 'Cancel Karein aur Wapas Jayein';

  @override
  String get countdownEmptyError =>
      'Is workout mein koi exercise nahi hai! Pehle ise edit karein.';

  @override
  String get importReviewTitle => 'Import Review Karein';

  @override
  String get importDefaultTitle => 'Import kiya gaya Plan';

  @override
  String importWeeksGoal(int weeks, String goal) {
    return '$weeks Hafte  •  $goal';
  }

  @override
  String get importEditBtn => 'Plan Details Badlein';

  @override
  String get importInstructions =>
      'Device mein save karne se pehle kisi bhi workout par tap karke dekhein ya badlein.';

  @override
  String get importIncluded => 'Shamil Workouts';

  @override
  String importExercisesCount(int count) {
    return '$count Exercises';
  }

  @override
  String get importSaving => 'Save ho raha hai...';

  @override
  String get importSaveBtn => 'Plan aur Workouts Save Karein';

  @override
  String importFailed(String error) {
    return 'Import fail ho gaya: $error';
  }

  @override
  String get importEditDialogTitle => 'Plan Details Badlein';

  @override
  String get importEditNameLabel => 'Plan ka Naam';

  @override
  String get importEditDescLabel => 'Description';

  @override
  String get importEditGoalLabel => 'Goal (Jaise: Muscle Banana)';

  @override
  String get importEditSaveBtn => 'Details Save Karein';

  @override
  String get summaryPlanHistory => 'Plan ki History';

  @override
  String get summaryWorkoutsCompleted => 'Poore kiye gaye Workouts';

  @override
  String get summaryNoLogs => 'Is run ke liye koi workout log nahi mila.';

  @override
  String summaryWorkoutSession(int vol) {
    return 'Workout Session (Volume: $vol)';
  }

  @override
  String get logDetailSummary => 'Workout ka Summary';

  @override
  String get logDetailExercises => 'Poori ki gayi Exercises';

  @override
  String get logDetailNoExercises => 'Is log mein koi exercise nahi mili.';

  @override
  String get settingsAndProfile => 'Settings aur Profile';

  @override
  String get currentBmi => 'Aapka BMI';

  @override
  String get bmiUnknown => 'Agyat';

  @override
  String get bmiUnderweight => 'Kam Wazan';

  @override
  String get bmiNormal => 'Sahi Wazan';

  @override
  String get bmiOverweight => 'Zyada Wazan';

  @override
  String get bmiObese => 'Motapa';

  @override
  String get appPreferences => 'App Preferences';

  @override
  String get appLanguage => 'App ki Bhasha';

  @override
  String get langEnglish => 'English';

  @override
  String get langHinglish => 'Hinglish';

  @override
  String get bodyMetrics => 'Body Metrics';

  @override
  String get fitnessJourney => 'Fitness Journey';

  @override
  String get aiConfigTitle => 'AI ke liye Key Configure karein (BYOK)';

  @override
  String get aiConfigSubTitle =>
      'AI Workout plan banane ke liye aapki apni Gemini API Key daalein aur Gemini Model chunein.';

  @override
  String get aiConfigGetKey => 'Gemini API key kaise paayein:';

  @override
  String get geminiAPICreds => 'Gemini  API Credentials';

  @override
  String get customGeminiKey => 'Aapki Gemini API Key';

  @override
  String get apiKeyDisclaimer =>
      'Hum aapki Key apne servers par store nahi karte. Yeh aapke device par surakshit rakhi jaati hai.';

  @override
  String get preferredAiModel => 'Pusandeeda AI Model';

  @override
  String get cloudBackup => 'Cloud Backup';

  @override
  String get autoSyncTitle => 'Workouts Auto-Sync karein';

  @override
  String get autoSyncSub => 'Workout khatam hone par khud backup banayega.';

  @override
  String get autoSyncEnabled => 'Auto-Sync chalu ho gaya!';

  @override
  String get autoSyncFailed => 'Auto-Sync chalu nahi ho saka. Auth fail.';

  @override
  String get backupToDrive => 'Google Drive par Backup banayein';

  @override
  String get restoreFromCloud => 'Cloud se Restore karein';

  @override
  String get deleteCloudBackup => 'Cloud Backup Delete karein';

  @override
  String get deleteCloudBackupSub =>
      'Google Drive se apna data hamesha ke liye hatayein';

  @override
  String get deleteCloudDataTitle => 'Cloud Data Delete karein?';

  @override
  String get deleteCloudDataContent =>
      'Isse aapka workout history aur profile Google Drive se hamesha ke liye delete ho jayega. \n\nAapke phone ka data safe rahega.';

  @override
  String get deleteBackupBtn => 'Backup Delete karein';

  @override
  String get deletingFromDrive => 'Google Drive se delete ho raha hai...';

  @override
  String get cloudBackupDeleted =>
      'Cloud backup hamesha ke liye delete ho gaya.';

  @override
  String get failedToDeleteBackup => 'Backup delete nahi ho saka.';

  @override
  String get account => 'Google Drive se Jodein';

  @override
  String get logOut => 'Drive se alag Karein';

  @override
  String get loggedOut => 'Ab aap Google Drive se alag ho gaye hain.';

  @override
  String get dangerZone => 'Danger Zone';

  @override
  String get eraseAllData => 'Saara Data Hatayein aur Restart karein';

  @override
  String get eraseAllDataSub => 'Workout history aur settings wipe karega.';

  @override
  String get factoryReset => 'Factory Reset';

  @override
  String get factoryResetContent =>
      'Isse aapke sabhi workout logs, custom routines, aur settings hamesha ke liye delete ho jayenge.';

  @override
  String get typeDeleteToConfirm => 'Confirm karne ke liye \"DELETE\" likhein:';

  @override
  String get eraseEverythingBtn => 'SAB KUCH ERASE KAREIN';

  @override
  String updateTitle(String title) {
    return '$title Update Karein';
  }

  @override
  String get save => 'Save karein';

  @override
  String get ok => 'Theek hai';

  @override
  String get starting => 'Shuru ho raha hai...';

  @override
  String get backupFailed => 'Backup fail ho gaya.';

  @override
  String get restoreComplete => 'Restore poora hua!';

  @override
  String get restoreFailed => 'Restore nahi ho saka.';

  @override
  String get cloudRestoreTitle => 'Cloud Restore';

  @override
  String get cloudBackupTitle => 'Cloud Backup';

  @override
  String get signIn => 'Google Drive se Connect karein';

  @override
  String get signInDesc =>
      'Automatic backups aur apne workouts ko sabhi devices me Sync karne k liye aapke apne Google Drive se connect karein.';

  @override
  String get signInFailed => 'Connect nahi ho paya. Dobara koshish karein.';

  @override
  String get signedInAs => 'Drive se Judey hain';

  @override
  String get backupOverwriteTitle => 'Cloud Backup Overwrite Karein?';

  @override
  String get backupOverwriteContent =>
      'Isse Google Drive ka purana backup is phone ke current workouts se replace ho jayega. Cloud-only workouts delete ho jayenge.';

  @override
  String get backupNowBtn => 'Abhi Backup Karein';

  @override
  String get restoreOverwriteTitle => 'Local Data Overwrite Karein?';

  @override
  String get restoreOverwriteContent =>
      'Restore karne se is phone ke sabhi workouts delete ho jayenge aur Google Drive ke backup se replace ho jayenge. Un-synced local workouts hamesha ke liye chale jayenge.';

  @override
  String get restoreDataBtn => 'Data Restore Karein';

  @override
  String get aiGuardKeyRequired => 'Gemini Key configure karein';

  @override
  String get aiGuardKeyRequiredDesc =>
      'Workout Minds bilkul free hai aur local-first chalta hai!\n\nAI plans banane aur optimize karne ke liye, settings mein apni personal free Google Gemini API key enter karein.';

  @override
  String get aiGuardSetUpKey => 'Key Set Up karein';

  @override
  String get cannotReadFile => 'Workout Minds is file ko nahi padh sakta.';

  @override
  String get activeWorkoutStatus => 'Workout ka Status';

  @override
  String activeWorkoutExerciseProgress(int currEx, int totalEx) {
    return '$currEx of $totalEx Exercise';
  }

  @override
  String get activeWorkoutDone => 'khatam';

  @override
  String get activeWorkoutStart => 'Shuru';

  @override
  String activeWorkoutWorkingOnSet(int currSet, int totalSets) {
    return 'Set $currSet of $totalSets par kaam chal raha hai';
  }

  @override
  String get close => 'Band karein';

  @override
  String get feedbackTooEasyTitle => 'Bahut Aasan!';

  @override
  String get feedbackTooHardTitle => 'Bahut Mushkil!';

  @override
  String feedbackCapacityInstructions(String exName) {
    return 'AI ko $exName ke liye apni sahi capacity batayein taaki agli baar behtar plan ban sake.';
  }

  @override
  String feedbackMaxCapacityReps(int actualReps) {
    return 'Mera Max Capacity hai: $actualReps Reps';
  }

  @override
  String feedbackMaxCapacityDuration(int actualDuration) {
    return 'Mera Max Capacity hai: $actualDuration Seconds';
  }

  @override
  String feedbackWeightFelt(num targetWeight) {
    return 'Yeh wazan ($targetWeight kg) kaisa laga:';
  }

  @override
  String get feedbackTooLight => 'Halka laga (Too Light)';

  @override
  String get feedbackJustRight => 'Sahi laga (Just Right)';

  @override
  String get feedbackTooHeavy => 'Bhari laga (Too Heavy)';

  @override
  String get feedbackSaved => 'Feedback AI review ke liye save ho gaya.';

  @override
  String get feedbackSaveBtn => 'Feedback Save karein';

  @override
  String get restartWorkout => 'Workout wapas shuru karein';

  @override
  String get goToPlanAndCheckProgress => 'Plan par jayein aur Progress dekhein';

  @override
  String get goHomeDashboard => 'Home / Dashboard par jayein';

  @override
  String targetRepsLabel(String reps) {
    return 'Target: $reps Reps';
  }

  @override
  String timeLeftLabel(int timerValue) {
    return 'Bacha hua Samay\n$timerValue s';
  }

  @override
  String get pause => 'Rokein (Pause)';

  @override
  String get resume => 'Chalu karein (Resume)';

  @override
  String get skipTime => 'Timer skip karein';

  @override
  String get tooHard => 'Too Hard (Mushkil)';

  @override
  String get tooEasy => 'Too Easy (Aasan)';

  @override
  String get skipRest => 'Rest khatam karein';

  @override
  String get dashboardRefreshed => 'Dashboard Refresh ho gaya';

  @override
  String get dashboardBuildManuallyTooltip => 'Manually banayein';

  @override
  String get dashboardBuildWorkout => 'Workout banayein';

  @override
  String get dashboardBuildPlan => 'Plan banayein';

  @override
  String get dashboardImportWorkoutTooltip => 'Workout Import karein';

  @override
  String get aiBuildingWorkout => 'AI aapka workout bana raha hai...';

  @override
  String get resumeActiveWorkout => 'Chalu workout wapas shuru karein';

  @override
  String get searchPlansExercisesHint => 'Plans aur exercises dhoondein...';

  @override
  String get myTrainingPlans => 'Mere Training Plans';

  @override
  String weeksGoalLabel(int weeks, String goal) {
    return '$weeks Hafte • $goal';
  }

  @override
  String daysCount(int count) {
    return '$count Din';
  }

  @override
  String get connectionInterrupted => 'Connection Interrupted';

  @override
  String failedToReachAi(String error) {
    return 'AI servers se connect nahi ho saka.\n\n$error';
  }

  @override
  String get tryAgain => 'Dobara koshish karein';

  @override
  String get oneWorkoutBtn => '1 Workout';

  @override
  String get fullPlanBtn => 'Full Plan';

  @override
  String get preferences => 'Preferences (Pasand)';

  @override
  String get englishSubtitle => 'Standard English';

  @override
  String get hinglishSubtitle => 'Aam Bol-chaal ki Hinglish';

  @override
  String get next => 'Aage badhein';

  @override
  String get styleSubtitle => 'Aapke paas kaun-kaun se equipment hain?';

  @override
  String get aiConfigGetKeyStepsDetail =>
      '\"Create API Key\" par tap karein, ek project chunein ya banayein, aur naya key generate karein.';

  @override
  String get pleaseEnterApiKey =>
      'Kripya ek API Key enter karein, ya skip karein.';

  @override
  String get aiConfigGetKeyStep3 =>
      'Copy karein aur yahan neeche paste karein.';

  @override
  String get openPrefix => '';

  @override
  String get andSignIn => ' par jaayein aur sign in karein.';

  @override
  String get refreshModels => 'Models refresh karein';

  @override
  String get apiKeySaved => 'API Key save ho gayi hai!';

  @override
  String get welcomeNoBackupFresh =>
      'Koi backup nahi mila. Nayi shuruvaat karte hain!';

  @override
  String get connectingToDrive => 'Google Drive se connect ho raha hai...';

  @override
  String get restoringData =>
      'Aapka profile aur workouts restore ho rahe hain...';

  @override
  String get skipForNow => 'Abhi ke liye chhodein';

  @override
  String get weeklyConsistencyTitle => 'Weekly Consistency';

  @override
  String workoutsCompletedThisWeek(int count) {
    return 'Aapne is hafte $count workouts poore kiye! 💪';
  }

  @override
  String get readyToCrushGoals =>
      'Kya aap is hafte goals poore karne ke liye taiyaar hain?';

  @override
  String workoutsCount(int count) {
    return '$count workouts';
  }

  @override
  String get volumeLiftedTitle => 'Wazan Uthaya (kg)';

  @override
  String volumeMovedThisWeek(int volume) {
    return 'Aapne is hafte $volume kg wazan uthaya!';
  }

  @override
  String get connectCloudBackupTitle => 'Cloud Backup Connect Karein';

  @override
  String get connectCloudBackupDesc =>
      'Apni personal Google Drive par automatic backup aur sync enable karne ke liye Google se sign in karein.';

  @override
  String get connectGoogleDriveBtn => 'Google Drive Connect Karein';

  @override
  String get driveConnectionFailed =>
      'Drive connection fail ho gaya. Kripya dobara koshish karein.';

  @override
  String get welcomeBackTitle => 'Wapas Swagat Hai! 🎉';

  @override
  String get restoreSuccessWeightPrompt =>
      'Aapki history mil gayi. Kya aapka wazan abhi bhi yahi hai?';

  @override
  String get updateWeightNow => 'Weight Update Karein';

  @override
  String get looksGood => 'Sahi Hai!';

  @override
  String get castPlayOnTv => 'TV par Chalaayein';

  @override
  String castCastingTo(String device) {
    return '$device par cast ho raha hai';
  }

  @override
  String get castSelectDevice => 'Cast Device chunein';

  @override
  String get castSearching => 'Aas-paas ke smart TV dhoond rahe hain...';

  @override
  String get castDisconnect => 'Cast band karein';

  @override
  String get castTvSimulator => 'TV Screen Simulator Kholein';

  @override
  String get castScanningTitle => 'Smart TV dhoondein';

  @override
  String castConnecting(String device) {
    return '$device se connect ho raha hai...';
  }

  @override
  String castConnectedTo(String device) {
    return '$device se connected hai';
  }
}
