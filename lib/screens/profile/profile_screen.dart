import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../models/mock_data.dart';
import '../../widgets/glassmorphism.dart';
import '../settings/settings_screen.dart';
import '../premium/premium_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;
    return Scaffold(
      backgroundColor: LumiaColors.background,
      body: SingleChildScrollView(
        child: Column(children: [
          SizedBox(height: MediaQuery.of(context).padding.top + 8),
          // Top bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const GradientText('Profile',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
                GlassIconButton(
                  icon: Icons.settings_rounded,
                  onPressed: () => Navigator.push(
                      context, MaterialPageRoute(builder: (_) => const SettingsScreen())),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Avatar
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LumiaColors.neonGradient,
              boxShadow: [
                BoxShadow(color: LumiaColors.primary.withValues(alpha: 0.5), blurRadius: 24, spreadRadius: 2),
              ],
            ),
            child: Container(
              width: 100, height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle, color: LumiaColors.surface,
              ),
              child: const Icon(Icons.person_rounded, color: Colors.white54, size: 48),
            ),
          ),
          const SizedBox(height: 16),
          Text(user.name, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(user.username, style: TextStyle(color: LumiaColors.grey, fontSize: 14)),
          const SizedBox(height: 6),

          // Premium badge
          if (user.isPremium)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
              decoration: BoxDecoration(
                gradient: LumiaColors.accentGradient,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(Icons.diamond_rounded, color: Colors.white, size: 14),
                SizedBox(width: 4),
                Text('PREMIUM', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1)),
              ]),
            ),
          const SizedBox(height: 6),

          // Mood
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('😊', style: TextStyle(fontSize: 18)),
            const SizedBox(width: 6),
            Text('Feeling ${user.mood}', style: TextStyle(color: LumiaColors.grey, fontSize: 13)),
          ]),
          const SizedBox(height: 24),

          // Stats
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(children: [
              _StatCard(icon: Icons.camera_alt_rounded, label: 'Snap Score', value: _formatNumber(user.snapScore), color: LumiaColors.secondary),
              const SizedBox(width: 10),
              _StatCard(icon: Icons.local_fire_department_rounded, label: 'Active Streaks', value: '${MockData.friends.where((f) => f.isStreakActive).length}', color: LumiaColors.streakOrange),
              const SizedBox(width: 10),
              _StatCard(icon: Icons.people_rounded, label: 'Friends', value: '${MockData.friends.length}', color: LumiaColors.accent),
            ]),
          ),
          const SizedBox(height: 24),

          // Story Highlights
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            child: Row(children: [
              const Text('📸 Story Highlights',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16)),
            ]),
          ),
          SizedBox(
            height: 90,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: 6,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Container(
                    width: 70, height: 90,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.15), width: 1.5),
                      color: Colors.white.withValues(alpha: 0.05),
                    ),
                    child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Icon(Icons.add_rounded, color: Colors.white54, size: 28),
                      SizedBox(height: 4),
                      Text('New', style: TextStyle(color: Colors.white54, fontSize: 11)),
                    ]),
                  );
                }
                final titles = ['Travel', 'Food', 'Vibes', 'Fun', 'Night'];
                return Container(
                  width: 70, height: 90,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      colors: [
                        LumiaColors.primary.withValues(alpha: 0.3 + (index * 0.1)),
                        LumiaColors.secondary.withValues(alpha: 0.2 + (index * 0.05)),
                      ],
                      begin: Alignment.topLeft, end: Alignment.bottomRight,
                    ),
                    border: Border.all(color: LumiaColors.primary.withValues(alpha: 0.3)),
                  ),
                  child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(titles[index - 1],
                          style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w500)),
                    ),
                  ]),
                );
              },
            ),
          ),
          const SizedBox(height: 24),

          // Quick actions
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(children: [
              _ActionTile(icon: Icons.diamond_rounded, title: 'Premium', subtitle: 'Restore streaks & more',
                  color: LumiaColors.accent, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PremiumScreen()))),
              const SizedBox(height: 8),
              _ActionTile(icon: Icons.qr_code_rounded, title: 'My QR Code', subtitle: 'Share to add friends',
                  color: LumiaColors.secondary, onTap: () {}),
              const SizedBox(height: 8),
              _ActionTile(icon: Icons.emoji_emotions_rounded, title: 'Snap Reactions', subtitle: 'Customize your reactions',
                  color: LumiaColors.primary, onTap: () {}),
            ]),
          ),
          const SizedBox(height: 100),
        ]),
      ),
    );
  }

  String _formatNumber(int n) {
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return '$n';
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  const _StatCard({required this.icon, required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: NeonContainer(
        glowColors: [color, color.withValues(alpha: 0.5)],
        padding: const EdgeInsets.all(14),
        child: Column(children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 20)),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(color: LumiaColors.grey, fontSize: 10), textAlign: TextAlign.center),
        ]),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;
  const _ActionTile({required this.icon, required this.title, required this.subtitle, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(14),
      opacity: 0.05,
      onTap: onTap,
      child: Row(children: [
        Container(
          width: 42, height: 42,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: color.withValues(alpha: 0.15),
          ),
          child: Icon(icon, color: color, size: 22),
        ),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15)),
          Text(subtitle, style: TextStyle(color: LumiaColors.grey, fontSize: 12)),
        ])),
        Icon(Icons.arrow_forward_ios_rounded, color: LumiaColors.grey, size: 16),
      ]),
    );
  }
}
