import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../widgets/glassmorphism.dart';
import 'streak_restore_screen.dart';

class PremiumScreen extends StatelessWidget {
  const PremiumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LumiaColors.background,
      body: SingleChildScrollView(
        child: Column(children: [
          SizedBox(height: MediaQuery.of(context).padding.top + 8),
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(children: [
              GlassIconButton(
                icon: Icons.arrow_back_ios_rounded,
                onPressed: () => Navigator.pop(context),
              ),
              const Spacer(),
              const GradientText('LUMIA Premium',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                  gradient: LumiaColors.accentGradient),
              const Spacer(),
              const SizedBox(width: 44),
            ]),
          ),
          const SizedBox(height: 24),

          // Diamond icon with glow
          Container(
            width: 100, height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LumiaColors.accentGradient,
              boxShadow: [
                BoxShadow(color: LumiaColors.accent.withValues(alpha: 0.5), blurRadius: 30, spreadRadius: 4),
                BoxShadow(color: LumiaColors.primary.withValues(alpha: 0.3), blurRadius: 50, spreadRadius: 8),
              ],
            ),
            child: const Icon(Icons.diamond_rounded, color: Colors.white, size: 48),
          ),
          const SizedBox(height: 20),
          const Text('Unlock Premium', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text('Get exclusive features and stand out',
              style: TextStyle(color: LumiaColors.grey, fontSize: 14)),
          const SizedBox(height: 32),

          // Features
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(children: [
              _FeatureCard(
                icon: Icons.local_fire_department_rounded,
                title: 'Restore Lost Streaks',
                subtitle: 'Bring back broken streaks with one tap',
                color: LumiaColors.streakOrange,
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const StreakRestoreScreen())),
              ),
              const SizedBox(height: 10),
              _FeatureCard(
                icon: Icons.verified_rounded,
                title: 'Exclusive Badges',
                subtitle: 'Show off premium badges on your profile',
                color: LumiaColors.secondary,
              ),
              const SizedBox(height: 10),
              _FeatureCard(
                icon: Icons.auto_awesome_rounded,
                title: 'AI Snap Filters',
                subtitle: 'Access exclusive AI-powered filters',
                color: LumiaColors.accent,
              ),
              const SizedBox(height: 10),
              _FeatureCard(
                icon: Icons.palette_rounded,
                title: 'Profile Customization',
                subtitle: 'Custom themes, fonts, and avatar styles',
                color: LumiaColors.primary,
              ),
              const SizedBox(height: 10),
              _FeatureCard(
                icon: Icons.replay_rounded,
                title: 'Unlimited Replays',
                subtitle: 'Replay snaps as many times as you want',
                color: LumiaColors.success,
              ),
            ]),
          ),
          const SizedBox(height: 32),

          // Pricing
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: NeonContainer(
              glowColors: [LumiaColors.accent, LumiaColors.primary],
              padding: const EdgeInsets.all(20),
              child: Column(children: [
                const Text('Monthly', style: TextStyle(color: Colors.white70, fontSize: 14)),
                const SizedBox(height: 4),
                const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text('\$4.99', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w700)),
                  Text('/mo', style: TextStyle(color: Colors.white54, fontSize: 14)),
                ]),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: GlassButton(
                    text: 'Subscribe Now',
                    onPressed: () {},
                    icon: Icons.diamond_rounded,
                    gradient: LumiaColors.accentGradient,
                  ),
                ),
              ]),
            ),
          ),
          const SizedBox(height: 100),
        ]),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback? onTap;

  const _FeatureCard({required this.icon, required this.title, required this.subtitle, required this.color, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      opacity: 0.06,
      onTap: onTap,
      child: Row(children: [
        Container(
          width: 48, height: 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: color.withValues(alpha: 0.15),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15)),
          const SizedBox(height: 2),
          Text(subtitle, style: TextStyle(color: LumiaColors.grey, fontSize: 12)),
        ])),
        if (onTap != null) Icon(Icons.arrow_forward_ios_rounded, color: LumiaColors.grey, size: 16),
      ]),
    );
  }
}
