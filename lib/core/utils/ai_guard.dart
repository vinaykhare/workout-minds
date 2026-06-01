// lib/core/utils/ai_guard.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workout_minds/core/l10n/app_localizations.dart';
import 'package:workout_minds/repositories/preferences_provider.dart';
import 'package:workout_minds/presentation/settings_screen.dart';

class AIGuard {
  /// Runs a pre-flight check before allowing any AI features to execute.
  /// Checks if the user has provided their own Gemini API key.
  static Future<bool> check(BuildContext context, WidgetRef ref) async {
    final profile = ref.read(userProfileProvider);
    final l10n = AppLocalizations.of(context)!;

    // REQUIRE BYOK (Bring Your Own Key)
    if (profile.customApiKey.trim().isEmpty) {
      if (!context.mounted) return false;

      final configureKey = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Row(
            children: [
              const Icon(Icons.key, color: Colors.deepPurpleAccent),
              const SizedBox(width: 8),
              Text(l10n.aiGuardKeyRequired),
            ],
          ),
          content: Text(l10n.aiGuardKeyRequiredDesc),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.cancel, style: const TextStyle(color: Colors.grey)),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.deepPurpleAccent,
              ),
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l10n.aiGuardSetUpKey),
            ),
          ],
        ),
      );

      if (configureKey == true && context.mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const SettingsScreen(scrollToBYOK: true),
          ),
        );
      }
      return false; // Stop execution until they provide a key
    }

    return true; // Key present, proceed!
  }
}
