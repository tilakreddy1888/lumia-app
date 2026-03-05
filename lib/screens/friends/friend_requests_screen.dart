import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../models/mock_data.dart';
import '../../widgets/glassmorphism.dart';

class FriendRequestsScreen extends StatelessWidget {
  const FriendRequestsScreen({super.key});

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
        title: const GradientText('Friend Requests',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          // Incoming requests
          const Padding(
            padding: EdgeInsets.fromLTRB(4, 8, 0, 12),
            child: Text('Incoming Requests',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16)),
          ),
          ...MockData.friendRequests.map((req) => GlassCard(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                opacity: 0.06,
                child: Row(children: [
                  Container(
                    width: 50, height: 50,
                    decoration: BoxDecoration(shape: BoxShape.circle, gradient: LumiaColors.accentGradient),
                    child: Center(child: Text(req.user.name[0],
                        style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700))),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(req.user.name,
                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: Colors.white)),
                      const SizedBox(height: 3),
                      Text('${req.mutualFriends} mutual friends',
                          style: TextStyle(color: LumiaColors.grey, fontSize: 12)),
                    ]),
                  ),
                  GlassButton(text: 'Accept', onPressed: () {}, isSmall: true),
                  const SizedBox(width: 8),
                  GlassIconButton(icon: Icons.close_rounded, onPressed: () {}, size: 36),
                ]),
              )),

          // Suggestions
          const Padding(
            padding: EdgeInsets.fromLTRB(4, 20, 0, 12),
            child: Text('Suggestions',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16)),
          ),
          ...MockData.suggestions.map((user) => GlassCard(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                opacity: 0.06,
                child: Row(children: [
                  Container(
                    width: 50, height: 50,
                    decoration: BoxDecoration(shape: BoxShape.circle, gradient: LumiaColors.primaryGradient),
                    child: Center(child: Text(user.name[0],
                        style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700))),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(user.name,
                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: Colors.white)),
                      Text(user.username, style: TextStyle(color: LumiaColors.grey, fontSize: 12)),
                    ]),
                  ),
                  GlassButton(
                    text: 'Add',
                    onPressed: () {},
                    isSmall: true,
                    icon: Icons.person_add_rounded,
                  ),
                ]),
              )),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}
