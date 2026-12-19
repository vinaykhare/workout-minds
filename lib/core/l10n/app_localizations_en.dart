// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Workout Minds';

  @override
  String errorPrefix(Object message) {
    return 'Error: $message';
  }

  @override
  String get aiGenerate => 'AI Generate';

  @override
  String get aiGeneratorTitle => 'What are we hitting today?';

  @override
  String get aiGeneratorHint => 'e.g. Heavy Chest Day';

  @override
  String get cancel => 'Cancel';

  @override
  String get generate => 'Generate';

  @override
  String get workoutStarted => 'Workout started. Let\'s crush it!';

  @override
  String get workoutComplete => 'Workout complete. Fantastic job today!';

  @override
  String get finishSet => 'FINISH SET';

  @override
  String get endWorkout => 'End Workout Early';

  @override
  String get restTime => 'Rest Time';

  @override
  String get genderTitle => 'How do you identify?';

  @override
  String get genderSubtitle =>
      'This helps our AI calculate your baseline metrics.';

  @override
  String get genderMale => 'Male';

  @override
  String get genderFemale => 'Female';

  @override
  String get welcomeSubtitle =>
      'Your AI-powered fitness journey,\nsynced securely with Google Drive.';

  @override
  String get restoreGoogle => 'Restore Existing Backup';

  @override
  String get startFresh => 'Start Fresh';

  @override
  String get chooseLanguageSub => 'How would you like the app to talk to you?';

  @override
  String get goalTitle => 'What is your primary goal?';

  @override
  String get goalSub =>
      'We\'ll tailor your AI-generated workouts to focus on this.';

  @override
  String get goalWeight => 'Lose Weight';

  @override
  String get goalMuscle => 'Build Muscle';

  @override
  String get goalFit => 'Stay Fit & Active';

  @override
  String get assessTitle => 'Let\'s assess your strength';

  @override
  String get assessSub =>
      'Be honest! This helps the AI set your starting difficulty.';

  @override
  String get assessPushups => 'Max Pushups in one go:';

  @override
  String get assessPullups => 'Max Pull-ups in one go:';

  @override
  String get assessSquats => 'Max Bodyweight Squats in one go:';

  @override
  String get metricsTitle => 'Let\'s get your metrics';

  @override
  String get metricsSub => 'Used to calculate your BMI and daily caloric burn.';

  @override
  String get heightLabel => 'Height (cm)';

  @override
  String get weightLabel => 'Weight (kg)';

  @override
  String get genderOther => 'Other / Prefer not to say';

  @override
  String get generatingPlan => 'Generating your first custom plan...';

  @override
  String get settingsStrengthBaseline => 'Strength Baseline';

  @override
  String get settingsMaxPushups => 'Max Pushups';

  @override
  String get settingsMaxPullups => 'Max Pull-ups';

  @override
  String get settingsMaxSquats => 'Max Squats';

  @override
  String get styleTitle => 'Training Style';

  @override
  String get styleGym => 'Full Gym (All Equipment)';

  @override
  String get styleDumbbell => 'Home (Dumbbells & Bands)';

  @override
  String get styleBodyweight => 'Bodyweight Only (No Equipment)';

  @override
  String get styleYoga => 'Yoga & Flexibility';

  @override
  String get aiUsingProfile => 'Using profile:';

  @override
  String get aiEditProfile => 'Edit';

  @override
  String get warningWorkoutDeletion =>
      'This will permanently delete this workout and all its historical execution logs. This cannot be undone!';

  @override
  String get skip => 'Skip';

  @override
  String get generateAiPlan => 'Generate AI Plan';

  @override
  String get skipAi => 'Skip AI & Go to Dashboard';

  @override
  String get themeTitle => 'App Theme';

  @override
  String get themeSystem => 'System Default';

  @override
  String get themeLight => 'Light Mode';

  @override
  String get themeDark => 'Dark Mode';

  @override
  String get builderNameLabel => 'Workout Name';

  @override
  String get builderEmptyMsg => 'Tap + to add your first exercise';

  @override
  String get builderAddBtn => 'Add Exercise';

  @override
  String get exSets => 'Sets:';

  @override
  String get exReps => 'Reps:';

  @override
  String get exDuration => 'Duration:';

  @override
  String get exRestSets => 'Rest Between Sets:';

  @override
  String get exRestNext => 'Rest Before Next:';

  @override
  String get exTimeBased => 'Time-based Exercise';

  @override
  String get exEquipment => 'Equipment (Opt.)';

  @override
  String get exTargetWeight => 'Target Weight';

  @override
  String get exInstructions => 'Exercise Instructions & Tips';

  @override
  String get detailOptimizeBtn => 'Optimize Workout based on Feedback';

  @override
  String get detailOptimizingMsg =>
      'Analyzing your feedback...\nOptimizing this workout...';

  @override
  String get detailOptimizeSuccess => '✨ Workout Optimized Successfully!';

  @override
  String get detailNoExercises => 'No exercises found in this workout.';

  @override
  String detailRestNext(String time) {
    return 'Rest $time before next exercise';
  }

  @override
  String get detailResume => 'Resume Workout';

  @override
  String get detailStart => 'Start Workout';

  @override
  String get detailRestart => 'Restart Workout';

  @override
  String get detailRestartTitle => 'Restart Workout?';

  @override
  String get detailEndActiveTitle => 'End Active Workout?';

  @override
  String detailRestartContent(String workout) {
    return 'Are you sure you want to restart \"$workout\" from the beginning?';
  }

  @override
  String detailEndActiveContent(String active, Object target) {
    return 'Are you sure you want to end your active workout \"$active\" and start \"$target\"?';
  }

  @override
  String get detailEndAndStartBtn => 'End & Start New';

  @override
  String detailStatExercises(int count) {
    return '$count Exercises';
  }

  @override
  String detailStatSets(int count) {
    return '$count Total Sets';
  }

  @override
  String get detailStatEquipment => 'Equipment';

  @override
  String get detailStatVolume => 'Total Volume Lifted';

  @override
  String get detailSummaryTitle => 'Workout Summary';

  @override
  String get detailActionEdit => 'Edit';

  @override
  String get detailActionShare => 'Share';

  @override
  String get detailActionDownload => 'Download';

  @override
  String get detailActionDelete => 'Delete';

  @override
  String get planProgress => 'Plan Progress';

  @override
  String get planConquered => 'Plan Conquered!';

  @override
  String planCompletedOn(String date) {
    return 'Completed on $date';
  }

  @override
  String get planClaimVictory => 'Claim Victory & Reset Plan';

  @override
  String get planStart => 'Start Plan';

  @override
  String get planResume => 'Resume Plan';

  @override
  String get planResetTitle => 'Reset Progress?';

  @override
  String get planResetContent =>
      'This will uncheck all days and stop tracking the calendar dates.';

  @override
  String get planResetBtn => 'Reset';

  @override
  String get planOptimizeBtn => 'Optimize Schedule based on Feedback';

  @override
  String get planSchedule => 'Schedule';

  @override
  String get planRestDay => 'Rest Day';

  @override
  String get planRest => 'Rest';

  @override
  String planDayLabel(int num) {
    return 'Day\n$num';
  }

  @override
  String get planActionShare => 'Share Plan';

  @override
  String get planActionDownload => 'Save to Device';

  @override
  String get planActionEdit => 'Edit Plan';

  @override
  String get planActionDelete => 'Delete Plan';

  @override
  String get planDeleteTitle => 'Delete Plan?';

  @override
  String get planDeleteContent =>
      'Are you sure you want to delete this workout plan? Your individual workouts will NOT be deleted.';

  @override
  String get builderPlanTitle => 'Plan Builder';

  @override
  String get builderPlanName => 'Plan Name';

  @override
  String get builderPlanNameHint => 'E.g., 4-Week Shred';

  @override
  String get builderPlanDuration => 'Duration';

  @override
  String builderPlanWeeks(int w) {
    return '$w Weeks';
  }

  @override
  String get builderPlanTapDay => 'Tap a day to assign a workout:';

  @override
  String builderAssignDay(int num) {
    return 'Assign Day $num';
  }

  @override
  String get searchWorkoutsHint => 'Search workouts...';

  @override
  String countdownDay(int num) {
    return 'Day $num';
  }

  @override
  String get countdownProjectionTitle => 'Plan Projection';

  @override
  String countdownProjectionText(String date) {
    return 'Keep up this pace and you will conquer this plan on:\n$date';
  }

  @override
  String get countdownSeconds => 'Seconds to start...';

  @override
  String get countdownSkip => 'Skip Timer & Start Now';

  @override
  String get countdownCancel => 'Cancel & Go Back';

  @override
  String get countdownEmptyError =>
      'This workout has no exercises! Edit it first.';

  @override
  String get importReviewTitle => 'Review Import';

  @override
  String get importDefaultTitle => 'Imported Plan';

  @override
  String importWeeksGoal(int weeks, String goal) {
    return '$weeks Weeks  •  $goal';
  }

  @override
  String get importEditBtn => 'Edit Plan Details';

  @override
  String get importInstructions =>
      'Tap any workout below to preview or edit it before saving this plan to your device.';

  @override
  String get importIncluded => 'Included Workouts';

  @override
  String importExercisesCount(int count) {
    return '$count Exercises';
  }

  @override
  String get importSaving => 'Saving...';

  @override
  String get importSaveBtn => 'Save Plan & Workouts';

  @override
  String importFailed(String error) {
    return 'Failed to import: $error';
  }

  @override
  String get importEditDialogTitle => 'Edit Plan Details';

  @override
  String get importEditNameLabel => 'Plan Title';

  @override
  String get importEditDescLabel => 'Description';

  @override
  String get importEditGoalLabel => 'Goal (e.g. Build Muscle)';

  @override
  String get importEditSaveBtn => 'Save Details';

  @override
  String get summaryPlanHistory => 'Plan History';

  @override
  String get summaryWorkoutsCompleted => 'Workouts Completed';

  @override
  String get summaryNoLogs => 'No workout logs found for this run.';

  @override
  String summaryWorkoutSession(int vol) {
    return 'Workout Session (Volume: $vol)';
  }

  @override
  String get logDetailSummary => 'Workout Summary';

  @override
  String get logDetailExercises => 'Exercises Completed';

  @override
  String get logDetailNoExercises => 'No exercises found for this log.';

  @override
  String get settingsAndProfile => 'Settings & Profile';

  @override
  String get currentBmi => 'Current BMI';

  @override
  String get bmiUnknown => 'Unknown';

  @override
  String get bmiUnderweight => 'Underweight';

  @override
  String get bmiNormal => 'Normal Weight';

  @override
  String get bmiOverweight => 'Overweight';

  @override
  String get bmiObese => 'Obese';

  @override
  String get appPreferences => 'App Preferences';

  @override
  String get appLanguage => 'App Language';

  @override
  String get langEnglish => 'English';

  @override
  String get langHinglish => 'Hinglish';

  @override
  String get bodyMetrics => 'Body Metrics';

  @override
  String get fitnessJourney => 'Fitness Journey';

  @override
  String get aiConfigTitle => 'AI Configuration (BYOK)';

  @override
  String get aiConfigSubTitle =>
      'To generate your workout plans with AI, enter your own Gemini API key and select a Gemini model.';

  @override
  String get aiConfigGetKey => 'How to get your Gemini API key:';

  @override
  String get geminiAPICreds => 'Gemini  API Credentials';

  @override
  String get customGeminiKey => 'Your Gemini API Key';

  @override
  String get apiKeyDisclaimer =>
      'We do not store your key on our servers. It is kept safe locally on your device.';

  @override
  String get preferredAiModel => 'Preferred AI Model';

  @override
  String get cloudBackup => 'Cloud Backup';

  @override
  String get autoSyncTitle => 'Auto-Sync Workouts';

  @override
  String get autoSyncSub => 'Silently backs up when you finish a workout.';

  @override
  String get autoSyncEnabled => 'Auto-Sync Enabled!';

  @override
  String get autoSyncFailed => 'Could not enable Auto-Sync. Auth failed.';

  @override
  String get backupToDrive => 'Backup to Google Drive';

  @override
  String get restoreFromCloud => 'Restore from Cloud';

  @override
  String get deleteCloudBackup => 'Delete Cloud Backup';

  @override
  String get deleteCloudBackupSub =>
      'Permanently remove your data from Google Drive';

  @override
  String get deleteCloudDataTitle => 'Delete Cloud Data?';

  @override
  String get deleteCloudDataContent =>
      'This will permanently remove your workout history and profile from Google Drive. \n\nYour local data on this phone will NOT be affected.';

  @override
  String get deleteBackupBtn => 'Delete Backup';

  @override
  String get deletingFromDrive => 'Deleting from Google Drive...';

  @override
  String get cloudBackupDeleted => 'Cloud backup permanently deleted.';

  @override
  String get failedToDeleteBackup => 'Failed to delete backup.';

  @override
  String get account => 'Google Drive Sync';

  @override
  String get logOut => 'Disconnect';

  @override
  String get loggedOut => 'Disconnected from Google Drive';

  @override
  String get dangerZone => 'Danger Zone';

  @override
  String get eraseAllData => 'Erase All Data & Restart';

  @override
  String get eraseAllDataSub => 'Wipes all workout history and resets app.';

  @override
  String get factoryReset => 'Factory Reset';

  @override
  String get factoryResetContent =>
      'This will permanently delete all your workout logs, custom routines, and settings. This cannot be undone.';

  @override
  String get typeDeleteToConfirm => 'Type \"DELETE\" to confirm:';

  @override
  String get eraseEverythingBtn => 'ERASE EVERYTHING';

  @override
  String updateTitle(String title) {
    return 'Update $title';
  }

  @override
  String get save => 'Save';

  @override
  String get ok => 'OK';

  @override
  String get starting => 'Starting...';

  @override
  String get backupFailed => 'Backup Failed.';

  @override
  String get restoreComplete => 'Restore Complete!';

  @override
  String get restoreFailed => 'Restore failed.';

  @override
  String get cloudRestoreTitle => 'Cloud Restore';

  @override
  String get cloudBackupTitle => 'Cloud Backup';

  @override
  String get signIn => 'Connect Google Drive';

  @override
  String get signInDesc =>
      'Connect with Google to enable automatic backups and sync your workouts across devices via your personal Google Drive.';

  @override
  String get signInFailed => 'Connection failed. Please try again.';

  @override
  String get signedInAs => 'Drive Connected';

  @override
  String get backupOverwriteTitle => 'Overwrite Cloud Backup?';

  @override
  String get backupOverwriteContent =>
      'This will replace your existing Google Drive backup with the workouts currently on this device. Cloud-only workouts will be lost.';

  @override
  String get backupNowBtn => 'Backup Now';

  @override
  String get restoreOverwriteTitle => 'Overwrite Local Data?';

  @override
  String get restoreOverwriteContent =>
      'Restoring will wipe the workouts currently on this device and replace them with your Google Drive backup. Any un-synced local workouts will be lost.';

  @override
  String get restoreDataBtn => 'Restore Data';

  @override
  String get aiGuardKeyRequired => 'Gemini Key Required';

  @override
  String get aiGuardKeyRequiredDesc =>
      'Workout Minds is completely free and runs local-first!\n\nTo build and optimize routines, please provide your personal free Google Gemini API key in the settings.';

  @override
  String get aiGuardSetUpKey => 'Set Up Key';

  @override
  String get cannotReadFile => 'Workout Minds cannot read this file.';

  @override
  String get activeWorkoutStatus => 'Workout Status';

  @override
  String activeWorkoutExerciseProgress(int currEx, int totalEx) {
    return 'Exercise $currEx of $totalEx';
  }

  @override
  String get activeWorkoutDone => 'Done';

  @override
  String get activeWorkoutStart => 'Start';

  @override
  String activeWorkoutWorkingOnSet(int currSet, int totalSets) {
    return 'Working on Set $currSet of $totalSets';
  }

  @override
  String get close => 'Close';

  @override
  String get feedbackTooEasyTitle => 'Too Easy!';

  @override
  String get feedbackTooHardTitle => 'Too Hard!';

  @override
  String feedbackCapacityInstructions(String exName) {
    return 'Tell the AI your actual capacity for $exName so it can adapt your next plan.';
  }

  @override
  String feedbackMaxCapacityReps(int actualReps) {
    return 'My Max Capacity is: $actualReps Reps';
  }

  @override
  String feedbackMaxCapacityDuration(int actualDuration) {
    return 'My Max Capacity is: $actualDuration Seconds';
  }

  @override
  String feedbackWeightFelt(num targetWeight) {
    return 'The weight ($targetWeight kg) felt:';
  }

  @override
  String get feedbackTooLight => 'Too Light';

  @override
  String get feedbackJustRight => 'Just Right';

  @override
  String get feedbackTooHeavy => 'Too Heavy';

  @override
  String get feedbackSaved => 'Feedback saved for AI review.';

  @override
  String get feedbackSaveBtn => 'Save Feedback';

  @override
  String get restartWorkout => 'Restart Workout';

  @override
  String get goToPlanAndCheckProgress => 'Go to Plan & Check Progress';

  @override
  String get goHomeDashboard => 'Go Home / Dashboard';

  @override
  String targetRepsLabel(String reps) {
    return 'Target: $reps Reps';
  }

  @override
  String timeLeftLabel(int timerValue) {
    return 'Time Left\n$timerValue s';
  }

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Resume';

  @override
  String get skipTime => 'Skip Time';

  @override
  String get tooHard => 'Too Hard';

  @override
  String get tooEasy => 'Too Easy';

  @override
  String get skipRest => 'Skip Rest';

  @override
  String get dashboardRefreshed => 'Dashboard Refreshed';

  @override
  String get dashboardBuildManuallyTooltip => 'Build Manually';

  @override
  String get dashboardBuildWorkout => 'Build Workout';

  @override
  String get dashboardBuildPlan => 'Build Plan';

  @override
  String get dashboardImportWorkoutTooltip => 'Import Workout';

  @override
  String get aiBuildingWorkout => 'AI is building your workout...';

  @override
  String get resumeActiveWorkout => 'Resume Active Workout';

  @override
  String get searchPlansExercisesHint => 'Search plans & exercises...';

  @override
  String get myTrainingPlans => 'My Training Plans';

  @override
  String weeksGoalLabel(int weeks, String goal) {
    return '$weeks Weeks • $goal';
  }

  @override
  String daysCount(int count) {
    return '$count Days';
  }

  @override
  String get connectionInterrupted => 'Connection Interrupted';

  @override
  String failedToReachAi(String error) {
    return 'Failed to reach AI servers.\n\n$error';
  }

  @override
  String get tryAgain => 'Try Again';

  @override
  String get oneWorkoutBtn => '1 Workout';

  @override
  String get fullPlanBtn => 'Full Plan';

  @override
  String get preferences => 'Preferences';

  @override
  String get englishSubtitle => 'Standard English';

  @override
  String get hinglishSubtitle => 'Conversational Indian English';

  @override
  String get next => 'Next';

  @override
  String get styleSubtitle => 'What equipment do you have access to?';

  @override
  String get aiConfigGetKeyStepsDetail =>
      'Tap \"Create API Key\", choose or create a project, and generate a new key.';

  @override
  String get pleaseEnterApiKey => 'Please enter an API Key, or skip this step.';

  @override
  String get aiConfigGetKeyStep3 =>
      'Copy the generated API key and paste it below.';

  @override
  String get openPrefix => 'Open ';

  @override
  String get andSignIn => ' and sign in.';

  @override
  String get refreshModels => 'Refresh Models';

  @override
  String get apiKeySaved => 'API Key Saved Successfully!';

  @override
  String get welcomeNoBackupFresh => 'No backup found. Let\'s start fresh!';

  @override
  String get connectingToDrive => 'Connecting to Google Drive...';

  @override
  String get restoringData => 'Restoring your profile and workouts...';

  @override
  String get skipForNow => 'Skip for now';

  @override
  String get weeklyConsistencyTitle => 'Weekly Consistency';

  @override
  String workoutsCompletedThisWeek(int count) {
    return 'You completed $count workouts this week! 💪';
  }

  @override
  String get readyToCrushGoals => 'Ready to crush some goals this week?';

  @override
  String workoutsCount(int count) {
    return '$count workouts';
  }

  @override
  String get volumeLiftedTitle => 'Volume Lifted (kg)';

  @override
  String volumeMovedThisWeek(int volume) {
    return 'You moved $volume kg this week!';
  }

  @override
  String get connectCloudBackupTitle => 'Connect Cloud Backup';

  @override
  String get connectCloudBackupDesc =>
      'Sign in with Google to enable automatic backups and sync your workouts across devices via your personal Google Drive.';

  @override
  String get connectGoogleDriveBtn => 'Connect Google Drive';

  @override
  String get driveConnectionFailed =>
      'Drive connection failed. Please try again.';

  @override
  String get welcomeBackTitle => 'Welcome Back! 🎉';

  @override
  String get restoreSuccessWeightPrompt =>
      'We successfully restored your workout history. Is your weight still accurate?';

  @override
  String get updateWeightNow => 'Update Weight Now';

  @override
  String get looksGood => 'Looks Good!';

  @override
  String get castPlayOnTv => 'Play on TV';

  @override
  String castCastingTo(String device) {
    return 'Casting to $device';
  }

  @override
  String get castSelectDevice => 'Select Cast Device';

  @override
  String get castSearching => 'Searching for local TVs...';

  @override
  String get castDisconnect => 'Disconnect Cast';

  @override
  String get castTvSimulator => 'Open TV Screen';

  @override
  String get castScanningTitle => 'Scan for smart TVs';

  @override
  String castConnecting(String device) {
    return 'Connecting to $device...';
  }

  @override
  String castConnectedTo(String device) {
    return 'Connected to $device';
  }
}
