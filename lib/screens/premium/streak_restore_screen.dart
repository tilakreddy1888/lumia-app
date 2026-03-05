import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../widgets/glassmorphism.dart';

class StreakRestoreScreen extends StatelessWidget {
  const StreakRestoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LumiaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const GradientText('Restore Streaks',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const SizedBox(height: 8),
          // Info banner
          NeonContainer(
            glowColors: [LumiaColors.streakOrange, LumiaColors.accent],
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              const Text('🔥', style: TextStyle(fontSize: 28)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Premium Streak Restore',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15)),
                const SizedBox(height: 4),
                Text('As a Premium member, you can restore any lost streak instantly!',
                    style: TextStyle(color: LumiaColors.grey, fontSize: 12)),
              ])),
            ]),
          ),
          const SizedBox(height: 20),

          const Padding(
            padding: EdgeInsets.only(left: 4, bottom: 12),
            child: Text('Lost Streaks',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16)),
          ),

          // Sample lost streaks
          _LostStreakCard(name: 'Liam Parker', days: 23, emoji: '😢'),
          _LostStreakCard(name: 'Ava Thompson', days: 8, emoji: '💔'),
          _LostStreakCard(name: 'Noah Kim', days: 45, emoji: '😭'),

          const SizedBox(height: 100),
        ],
      ),
    );
  }
}

class _LostStreakCard extends StatelessWidget {
  final String name;
  final int days;
  final String emoji;
  const _LostStreakCard({required this.name, required this.days, required this.emoji});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      opacity: 0.06,
      child: Row(children: [
        Container(
          width: 50, height: 50,
          decoration: BoxDecoration(shape: BoxShape.circle, gradient: LumiaColors.accentGradient),
          child: Center(child: Text(name[0],
              style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700))),
        ),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15)),
          Row(children: [
            Text('$emoji Lost ', style: const TextStyle(fontSize: 12)),
            Text('$days day streak',
                style: TextStyle(color: LumiaColors.streakOrange, fontSize: 12, fontWeight: FontWeight.w600)),
          ]),
        ])),
        GlassButton(
          text: 'Restore',
          onPressed: () {},
          isSmall: true,
          icon: Icons.restore_rounded,
          gradient: LinearGradient(colors: [LumiaColors.streakOrange, LumiaColors.accent]),
        ),
      ]),
    );
  }
}
