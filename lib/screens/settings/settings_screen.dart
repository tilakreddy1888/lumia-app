import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../widgets/glassmorphism.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsOn = true;
  bool _locationSharing = true;
  bool _screenshotAlerts = true;
  bool _endToEndEncryption = true;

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
        title: const GradientText('Settings',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _sectionTitle('Account'),
          _settingsTile(Icons.person_rounded, 'Edit Profile', LumiaColors.primary),
          _settingsTile(Icons.key_rounded, 'Change Password', LumiaColors.secondary),

          _sectionTitle('Privacy'),
          _toggleTile(Icons.screenshot_monitor_rounded, 'Screenshot Alerts', LumiaColors.warning,
              _screenshotAlerts, (v) => setState(() => _screenshotAlerts = v)),
          _toggleTile(Icons.lock_rounded, 'End-to-End Encryption', LumiaColors.success,
              _endToEndEncryption, (v) => setState(() => _endToEndEncryption = v)),
          _settingsTile(Icons.timer_rounded, 'Default Snap Expiry', LumiaColors.accent),

          _sectionTitle('Location'),
          _toggleTile(Icons.location_on_rounded, 'Location Sharing', LumiaColors.secondary,
              _locationSharing, (v) => setState(() => _locationSharing = v)),
          _settingsTile(Icons.visibility_off_rounded, 'Ghost Mode', LumiaColors.grey),

          _sectionTitle('Notifications'),
          _toggleTile(Icons.notifications_rounded, 'Push Notifications', LumiaColors.primary,
              _notificationsOn, (v) => setState(() => _notificationsOn = v)),
          _settingsTile(Icons.local_fire_department_rounded, 'Streak Reminders', LumiaColors.streakOrange),

          _sectionTitle('Subscription'),
          GlassCard(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(14),
            opacity: 0.06,
            child: Row(children: [
              Container(
                width: 42, height: 42,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LumiaColors.accentGradient,
                ),
                child: const Icon(Icons.diamond_rounded, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 14),
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('LUMIA Premium', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15)),
                Text('Active', style: TextStyle(color: LumiaColors.success, fontSize: 12)),
              ])),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  gradient: LumiaColors.accentGradient,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text('Manage', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
              ),
            ]),
          ),

          const SizedBox(height: 20),
          GlassCard(
            padding: const EdgeInsets.all(14),
            opacity: 0.04,
            onTap: () {},
            child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(Icons.logout_rounded, color: LumiaColors.error, size: 20),
              SizedBox(width: 8),
              Text('Log Out', style: TextStyle(color: LumiaColors.error, fontWeight: FontWeight.w600)),
            ]),
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) => Padding(
        padding: const EdgeInsets.fromLTRB(4, 20, 0, 10),
        child: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16)),
      );

  Widget _settingsTile(IconData icon, String title, Color color) => GlassCard(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        opacity: 0.05,
        onTap: () {},
        child: Row(children: [
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: color.withValues(alpha: 0.15)),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(child: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 15))),
          Icon(Icons.arrow_forward_ios_rounded, color: LumiaColors.grey, size: 16),
        ]),
      );

  Widget _toggleTile(IconData icon, String title, Color color, bool value, ValueChanged<bool> onChanged) => GlassCard(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        opacity: 0.05,
        child: Row(children: [
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: color.withValues(alpha: 0.15)),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(child: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 15))),
          Switch(
            value: value, onChanged: onChanged,
            activeThumbColor: color,
            activeTrackColor: color.withValues(alpha: 0.3),
            inactiveThumbColor: LumiaColors.grey,
            inactiveTrackColor: Colors.white.withValues(alpha: 0.1),
          ),
        ]),
      );
}
