// lib/presentation/welcome_screen.dart
import 'dart:io';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workout_minds/core/l10n/app_localizations.dart';
import 'package:workout_minds/repositories/preferences_provider.dart';
import 'package:workout_minds/repositories/providers.dart';
import 'dashboard_screen.dart';
import 'onboarding_screen.dart';

class WelcomeScreen extends ConsumerStatefulWidget {
  const WelcomeScreen({super.key});

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  bool _isLoading = false;
  String _statusText = '';
  bool _hasSkippedSignIn = false;
  bool _isDriveConnected = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkExistingDriveConnection();
    });
  }

  Future<void> _checkExistingDriveConnection() async {
    final syncService = ref.read(driveSyncProvider);
    final isSignedIn = syncService.isSignedIn;
    if (mounted) {
      setState(() => _isDriveConnected = isSignedIn);
    }
  }

  Future<void> _handleRestore() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _isLoading = true;
      _statusText = l10n.connectingToDrive;
    });

    final syncService = ref.read(driveSyncProvider);
    final backupExists = await syncService.hasBackup();

    if (!mounted) return;

    if (!backupExists) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.welcomeNoBackupFresh),
          backgroundColor: Colors.orange,
        ),
      );
      await ref
          .read(userProfileProvider.notifier)
          .updateField('isAutoSyncEnabled', true);
      _startFresh();
      return;
    }

    setState(() => _statusText = l10n.restoringData);
    final restoredJson = await syncService.restoreFromCloud();

    if (!mounted) return;

    if (restoredJson != null) {
      final restoredProfile = UserProfile.fromJson(
        jsonDecode(restoredJson),
      ).copyWith(isAutoSyncEnabled: true);
      await ref.read(userProfileProvider.notifier).saveProfile(restoredProfile);

      ref.invalidate(databaseProvider);
      ref.invalidate(weeklyStatsProvider);
      ref.invalidate(recentWorkoutsProvider);
      ref.invalidate(workoutsStreamProvider);

      setState(() => _isLoading = false);

      _showWeightConfirmation(restoredProfile.weightKg);
    } else {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.restoreFailed),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  void _showWeightConfirmation(double lastKnownWeight) {
    double currentWeight = lastKnownWeight;
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => Consumer(
          builder: (context, ref, child) {
            final weightChanged = currentWeight != lastKnownWeight;
            final btnText = weightChanged
                ? l10n.updateWeightNow
                : l10n.looksGood;

            return AlertDialog(
              title: Text(l10n.welcomeBackTitle),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.restoreSuccessWeightPrompt,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '${currentWeight.toInt()} kg',
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueAccent,
                    ),
                  ),
                  Slider(
                    value: currentWeight,
                    min: 40,
                    max: 150,
                    onChanged: (val) => setState(() => currentWeight = val),
                  ),
                ],
              ),
              actions: [
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () async {
                      await ref
                          .read(userProfileProvider.notifier)
                          .updateField('weightKg', currentWeight);

                      final finalProfile = ref.read(userProfileProvider);
                      if (finalProfile.isAutoSyncEnabled) {
                        final profileJsonString = jsonEncode(
                          finalProfile.toJson(),
                        );
                        ref
                            .read(driveSyncProvider)
                            .backupToCloud(profileJsonString)
                            .ignore();
                      }

                      if (dialogContext.mounted) {
                        Navigator.of(dialogContext).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (context) => const DashboardScreen(),
                          ),
                          (route) => false,
                        );
                      }
                    },
                    child: Text(btnText),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void _startFresh() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const OnboardingScreen()),
    );
  }

  Widget _buildSignInStep(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Spacer(),
                    const Icon(
                      Icons.cloud_sync,
                      size: 100,
                      color: Colors.blueAccent,
                    ),
                    const SizedBox(height: 24),
                    Text(
                      l10n.connectCloudBackupTitle,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l10n.connectCloudBackupDesc,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                        height: 1.5,
                      ),
                    ),
                    const Spacer(),
                    FilledButton.icon(
                      onPressed: () async {
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (context) =>
                              const Center(child: CircularProgressIndicator()),
                        );
                        bool success = false;
                        try {
                          success = await ref
                              .read(driveSyncProvider)
                              .signIn();
                        } catch (e) {
                          debugPrint('Sign in error: $e');
                        } finally {
                          if (context.mounted) {
                            Navigator.pop(context);
                          }
                        }
                        if (context.mounted) {
                          if (!success) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  l10n.driveConnectionFailed,
                                ),
                                backgroundColor: Colors.redAccent,
                              ),
                            );
                          } else {
                            setState(() => _isDriveConnected = true);
                          }
                        }
                      },
                      icon: const Icon(Icons.login),
                      label: Text(l10n.connectGoogleDriveBtn),
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        padding: const EdgeInsets.all(20),
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: () => setState(() => _hasSkippedSignIn = true),
                      child: Text(
                        l10n.skipForNow,
                        style: const TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRestoreStep(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final onSurface = theme.colorScheme.onSurface;

    final heroSection = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.fitness_center, size: 100, color: Colors.blueAccent),
        const SizedBox(height: 24),
        Text(
          l10n.appTitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: onSurface,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          l10n.welcomeSubtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16, color: Colors.grey, height: 1.5),
        ),
      ],
    );

    final actionSection = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_isLoading) ...[
          const Center(child: CircularProgressIndicator()),
          const SizedBox(height: 16),
          Text(
            _statusText,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.blueAccent,
              fontWeight: FontWeight.bold,
            ),
          ),
        ] else ...[
          FilledButton.icon(
            onPressed: _handleRestore,
            icon: const Icon(Icons.cloud_download),
            label: Text(l10n.restoreGoogle),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              padding: const EdgeInsets.all(20),
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: _startFresh,
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.grey),
              padding: const EdgeInsets.all(20),
            ),
            child: Text(
              l10n.startFresh,
              style: TextStyle(color: onSurface, fontSize: 16),
            ),
          ),
        ],
      ],
    );

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isLandscape = constraints.maxWidth > 600;

            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: isLandscape
                      ? Padding(
                          padding: const EdgeInsets.all(48.0),
                          child: Row(
                            children: [
                              Expanded(child: heroSection),
                              const SizedBox(width: 48),
                              Expanded(
                                child: Center(
                                  child: ConstrainedBox(
                                    constraints: const BoxConstraints(
                                      maxWidth: 400,
                                    ),
                                    child: actionSection,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.all(32.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const Spacer(),
                              heroSection,
                              const Spacer(),
                              actionSection,
                              const SizedBox(height: 24),
                            ],
                          ),
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb || Platform.isWindows || _hasSkippedSignIn) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _startFresh());
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final l10n = AppLocalizations.of(context)!;

    if (!_isDriveConnected && !_hasSkippedSignIn) {
      return _buildSignInStep(context, l10n);
    }

    return _buildRestoreStep(context, l10n);
  }
}
