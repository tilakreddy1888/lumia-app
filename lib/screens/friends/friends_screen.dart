import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../models/mock_data.dart';
import '../../models/user.dart';
import '../../widgets/glassmorphism.dart';
import 'friend_requests_screen.dart';

class FriendsScreen extends StatelessWidget {
  const FriendsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bestFriends = MockData.friends.where((f) => f.isBestFriend).toList();
    final allFriends = MockData.friends;

    return Scaffold(
      backgroundColor: LumiaColors.background,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _buildHeader(context)),
          _buildSectionTitle('⭐ Best Friends', bestFriends.length),
          _buildFriendsList(bestFriends),
          _buildSectionTitle('👥 All Friends', allFriends.length),
          _buildFriendsList(allFriends),
          const SliverPadding(padding: EdgeInsets.only(bottom: 100)),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const GradientText('Friends',
                    style:
                        TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
                Row(children: [
                  GlassIconButton(
                    icon: Icons.person_add_alt_1_rounded,
                    onPressed: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const FriendRequestsScreen())),
                  ),
                  const SizedBox(width: 8),
                  Stack(children: [
                    GlassIconButton(icon: Icons.notifications_rounded, onPressed: () {}),
                    Positioned(
                      right: 0, top: 0,
                      child: Container(
                        width: 18, height: 18,
                        decoration: BoxDecoration(
                            gradient: LumiaColors.accentGradient, shape: BoxShape.circle),
                        child: const Center(
                            child: Text('3',
                                style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700))),
                      ),
                    ),
                  ]),
                ]),
              ],
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
                  ),
                  child: Row(children: [
                    Icon(Icons.search_rounded, color: LumiaColors.grey, size: 20),
                    const SizedBox(width: 10),
                    Text('Search friends...', style: TextStyle(color: LumiaColors.grey, fontSize: 14)),
                  ]),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildSectionTitle(String title, int count) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
        child: Row(children: [
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16)),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
                color: LumiaColors.primary.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(10)),
            child: Text('$count',
                style: TextStyle(color: LumiaColors.primary, fontSize: 12, fontWeight: FontWeight.w600)),
          ),
        ]),
      ),
    );
  }

  SliverPadding _buildFriendsList(List<Friend> friends) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) => _FriendTile(friend: friends[index]),
          childCount: friends.length,
        ),
      ),
    );
  }
}

class _FriendTile extends StatelessWidget {
  final Friend friend;
  const _FriendTile({required this.friend});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      opacity: 0.05,
      child: Row(children: [
        Stack(children: [
          Container(
            width: 50, height: 50,
            decoration: BoxDecoration(shape: BoxShape.circle, gradient: LumiaColors.accentGradient),
            child: Center(child: Text(friend.user.name[0],
                style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700))),
          ),
          if (friend.user.isOnline)
            Positioned(
              right: 2, bottom: 2,
              child: Container(
                width: 14, height: 14,
                decoration: BoxDecoration(
                  color: LumiaColors.success, shape: BoxShape.circle,
                  border: Border.all(color: LumiaColors.background, width: 2),
                ),
              ),
            ),
        ]),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Text(friend.user.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: Colors.white)),
              const SizedBox(width: 6),
              Text(_moodEmoji(friend.user.mood), style: const TextStyle(fontSize: 14)),
            ]),
            const SizedBox(height: 3),
            Text(
              friend.user.isOnline ? 'Online now' : 'Last seen ${_timeAgo(friend.user.lastActive)}',
              style: TextStyle(color: friend.user.isOnline ? LumiaColors.success : LumiaColors.grey, fontSize: 12),
            ),
          ]),
        ),
        if (friend.isStreakActive) ...[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [
                LumiaColors.streakOrange.withValues(alpha: 0.2),
                LumiaColors.accent.withValues(alpha: 0.2),
              ]),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: LumiaColors.streakOrange.withValues(alpha: 0.3)),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              const Text('🔥', style: TextStyle(fontSize: 14)),
              const SizedBox(width: 4),
              Text('${friend.streakCount}',
                  style: TextStyle(color: LumiaColors.streakOrange, fontWeight: FontWeight.w700, fontSize: 14)),
            ]),
          ),
          const SizedBox(width: 8),
        ],
        Container(
          width: 38, height: 38,
          decoration: BoxDecoration(
            shape: BoxShape.circle, gradient: LumiaColors.primaryGradient,
            boxShadow: [BoxShadow(color: LumiaColors.primary.withValues(alpha: 0.3), blurRadius: 8)],
          ),
          child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 18),
        ),
      ]),
    );
  }

  String _moodEmoji(String mood) => switch (mood) { 'happy' => '😊', 'busy' => '💻', 'chill' => '😎', _ => '🙂' };
  String _timeAgo(DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }
}
