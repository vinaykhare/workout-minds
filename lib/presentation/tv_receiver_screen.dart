import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:audio_service/audio_service.dart';
import 'package:workout_minds/repositories/providers.dart';
import 'package:workout_minds/services/cast_service.dart';

class TVReceiverScreen extends ConsumerWidget {
  const TVReceiverScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final castState = ref.watch(castProvider);
    final handler = ref.watch(audioHandlerProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF070B19), // Dark futuristic cyber background
      body: StreamBuilder<MediaItem?>(
        stream: handler.mediaItem,
        builder: (context, mediaSnapshot) {
          return StreamBuilder<PlaybackState>(
            stream: handler.playbackState,
            builder: (context, playSnapshot) {
              final mediaItem = mediaSnapshot.data;
              final playbackState = playSnapshot.data;

              // Fallback if no active workout session
              if (mediaItem == null || playbackState == null) {
                return _buildIdleState(context, castState.connectedDevice ?? "TV");
              }

              final extras = mediaItem.extras ?? {};
              final stateType = extras['stateType'] as String? ?? 'intro';
              final exName = extras['exName'] as String? ?? '';
              final timerValue = extras['timerValue'] as int? ?? 0;
              final reps = extras['reps'] as String?;
              final imageUrl = extras['imageUrl'] as String?;
              final localImagePath = extras['localImagePath'] as String?;
              final equipment = extras['equipment'] as String?;
              final targetWeight = extras['targetWeight'] as num?;
              final isPlaying = playbackState.playing;

              final currentEx = extras['currentExerciseIndex'] as int? ?? 1;
              final totalEx = extras['totalExercises'] as int? ?? 1;
              final currentSet = extras['currentSet'] as int? ?? 1;
              final totalSets = extras['totalSets'] as int? ?? 1;

              // Check if we are in resting or outro state
              final isRest = stateType == 'rest';
              final isOutro = stateType == 'outro';
              final isExercise = stateType == 'exercise_rep' || stateType == 'exercise_time';

              return SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 20.0),
                  child: Column(
                    children: [
                      // 1. TOP HEADER STATUS BAR
                      _buildHeader(context, castState.connectedDevice ?? "TV", isPlaying, currentEx, totalEx),
                      const SizedBox(height: 24),

                      // 2. MAIN TV BODY (Split screen layout)
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // LEFT SIDE: Exercise Visual (Image or Rest Timer Illustration)
                            Expanded(
                              flex: 5,
                              child: _buildVisualCard(context, isRest, isOutro, localImagePath, imageUrl, exName),
                            ),
                            const SizedBox(width: 32),

                            // RIGHT SIDE: Exercise Details, Timers and Progress Details
                            Expanded(
                              flex: 6,
                              child: _buildDetailsPanel(
                                context,
                                isRest,
                                isOutro,
                                isExercise,
                                stateType,
                                exName,
                                currentSet,
                                totalSets,
                                timerValue,
                                reps,
                                equipment,
                                targetWeight,
                                isPlaying,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // --- HEADER WIDGET ---
  Widget _buildHeader(BuildContext context, String device, bool isPlaying, int currentEx, int totalEx) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withAlpha(15)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(Icons.cast_connected, color: Colors.cyanAccent.shade400, size: 24),
              const SizedBox(width: 12),
              Text(
                "Workout Casting to $device",
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: isPlaying ? Colors.greenAccent : Colors.amberAccent,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: (isPlaying ? Colors.greenAccent : Colors.amberAccent).withAlpha(150),
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                isPlaying ? "LIVE" : "PAUSED",
                style: TextStyle(
                  color: isPlaying ? Colors.greenAccent : Colors.amberAccent,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(width: 24),
              Text(
                "Exercise $currentEx of $totalEx",
                style: const TextStyle(
                  color: Colors.white60,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- LEFT CARD: VISUAL CARD ---
  Widget _buildVisualCard(
    BuildContext context,
    bool isRest,
    bool isOutro,
    String? local,
    String? network,
    String exName,
  ) {
    DecorationImage image;
    if (isRest) {
      image = const DecorationImage(
        image: AssetImage('assets/images/default_workout.jpg'),
        fit: BoxFit.cover,
        colorFilter: ColorFilter.mode(Colors.black45, BlendMode.darken),
      );
    } else if (local != null && local.isNotEmpty) {
      image = DecorationImage(
        image: FileImage(File(local)),
        fit: BoxFit.contain,
      );
    } else if (network != null && network.isNotEmpty) {
      image = DecorationImage(
        image: NetworkImage(network),
        fit: BoxFit.contain,
      );
    } else {
      image = const DecorationImage(
        image: AssetImage('assets/images/default_workout.jpg'),
        fit: BoxFit.cover,
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF13192E),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isRest ? Colors.orange.withAlpha(80) : Colors.cyan.withAlpha(80),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: (isRest ? Colors.orange : Colors.cyan).withAlpha(30),
            blurRadius: 24,
            spreadRadius: 4,
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: BoxDecoration(
              image: image,
            ),
          ),
          if (isRest)
            Container(
              color: Colors.black.withAlpha(150),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.timer_outlined,
                      size: 96,
                      color: Colors.orange,
                    ),
                    SizedBox(height: 16),
                    Text(
                      "REST BREAK",
                      style: TextStyle(
                        color: Colors.orange,
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else if (isOutro)
            Container(
              color: Colors.black.withAlpha(150),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.emoji_events,
                      size: 110,
                      color: Colors.amber,
                    ),
                    SizedBox(height: 16),
                    Text(
                      "CONGRATULATIONS!",
                      style: TextStyle(
                        color: Colors.amber,
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  // --- RIGHT PANEL: DETAILS & TIMERS ---
  Widget _buildDetailsPanel(
    BuildContext context,
    bool isRest,
    bool isOutro,
    bool isExercise,
    String stateType,
    String exName,
    int currentSet,
    int totalSets,
    int timerValue,
    String? reps,
    String? equipment,
    num? targetWeight,
    bool isPlaying,
  ) {
    if (isOutro) {
      return _buildOutroPanel(context);
    }

    if (isRest) {
      return _buildRestPanel(context, timerValue, exName);
    }

    final isTimeBased = stateType == 'exercise_time';

    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFF13192E).withAlpha(180),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withAlpha(10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 1. Title & Equipment Baseline
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exName.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.5,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  if (equipment != null && equipment.isNotEmpty)
                    _buildTag(equipment, Colors.cyan),
                  if (targetWeight != null && targetWeight > 0) ...[
                    const SizedBox(width: 12),
                    _buildTag("$targetWeight kg", Colors.amber),
                  ],
                ],
              ),
            ],
          ),

          // 2. Center Counter / Timer Display
          Center(
            child: isTimeBased
                ? _buildTimeTimer(timerValue, isPlaying)
                : _buildRepTarget(reps ?? "10"),
          ),

          // 3. Bottom Set Progress Info
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(8),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    const Text(
                      "CURRENT SET",
                      style: TextStyle(color: Colors.white54, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Set $currentSet of $totalSets",
                      style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900),
                    ),
                  ],
                ),
                Container(width: 1, height: 40, color: Colors.white24),
                Column(
                  children: [
                    const Text(
                      "TYPE",
                      style: TextStyle(color: Colors.white54, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isTimeBased ? "TIME BASED" : "REP BASED",
                      style: TextStyle(
                        color: isTimeBased ? Colors.orangeAccent : Colors.greenAccent,
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- SPECIAL PANELS ---

  Widget _buildRestPanel(BuildContext context, int timerValue, String nextEx) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFF13192E).withAlpha(180),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.orange.withAlpha(50)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "REST & RECOVER",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.orange,
              fontSize: 24,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
            ),
          ),
          Center(
            child: Column(
              children: [
                Text(
                  "$timerValue",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 120,
                    fontWeight: FontWeight.w900,
                    height: 1.0,
                  ),
                ),
                const Text(
                  "seconds left",
                  style: TextStyle(color: Colors.white54, fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(8),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withAlpha(10)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "NEXT EXERCISE",
                  style: TextStyle(color: Colors.orangeAccent, fontSize: 14, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 4),
                Text(
                  nextEx,
                  style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOutroPanel(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFF13192E).withAlpha(180),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.amber.withAlpha(50)),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.military_tech, color: Colors.amber, size: 96),
          SizedBox(height: 24),
          Text(
            "WORKOUT COMPLETE!",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.0,
            ),
          ),
          SizedBox(height: 12),
          Text(
            "Fantastic job crushing your routine today.\nYour stats have been logged.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 18,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIdleState(BuildContext context, String device) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(8),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withAlpha(12), width: 3),
            ),
            child: Icon(Icons.cast_connected, color: Colors.cyanAccent.shade400, size: 80),
          ),
          const SizedBox(height: 32),
          Text(
            "Connected to $device",
            style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 12),
          const Text(
            "Start a workout on your app to cast the screen here",
            style: TextStyle(color: Colors.white70, fontSize: 18),
          ),
        ],
      ),
    );
  }

  // --- SUB WIDGETS ---

  Widget _buildTag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withAlpha(30),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withAlpha(80)),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }

  Widget _buildTimeTimer(int seconds, bool isPlaying) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 180,
          height: 180,
          child: CircularProgressIndicator(
            value: seconds > 0 ? 1.0 : 0.0, // Indefinite outline
            strokeWidth: 10,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.orange.withAlpha(50)),
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "$seconds",
              style: const TextStyle(
                color: Colors.orangeAccent,
                fontSize: 64,
                fontWeight: FontWeight.w900,
                height: 1.0,
              ),
            ),
            const Text(
              "SECONDS",
              style: TextStyle(color: Colors.white54, fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRepTarget(String reps) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
      decoration: BoxDecoration(
        color: Colors.greenAccent.withAlpha(20),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.greenAccent.withAlpha(50)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            reps,
            style: const TextStyle(
              color: Colors.greenAccent,
              fontSize: 80,
              fontWeight: FontWeight.w900,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "TARGET REPS",
            style: TextStyle(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1),
          ),
        ],
      ),
    );
  }
}
