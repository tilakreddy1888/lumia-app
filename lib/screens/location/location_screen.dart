import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../models/mock_data.dart';
import '../../widgets/glassmorphism.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  bool _ghostMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LumiaColors.background,
      body: Stack(
        children: [
          // Map background simulation
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0A1628), Color(0xFF0F0F14), Color(0xFF0D1B2A)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: CustomPaint(
              painter: _MapGridPainter(),
              size: Size.infinite,
            ),
          ),

          // Friend avatars on map
          ..._buildFriendMarkers(),

          // Top bar
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const GradientText(
                  'Snap Map',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                ),
                Row(
                  children: [
                    GlassIconButton(
                      icon: Icons.search_rounded,
                      onPressed: () {},
                    ),
                    const SizedBox(width: 8),
                    GlassIconButton(
                      icon: Icons.settings_rounded,
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Ghost mode toggle
          Positioned(
            top: MediaQuery.of(context).padding.top + 64,
            left: 16,
            right: 16,
            child: GlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              opacity: 0.1,
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _ghostMode
                          ? LumiaColors.primary.withValues(alpha: 0.2)
                          : Colors.white.withValues(alpha: 0.06),
                    ),
                    child: Icon(
                      Icons.visibility_off_rounded,
                      color: _ghostMode ? LumiaColors.primary : LumiaColors.grey,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ghost Mode',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          _ghostMode
                              ? 'Your location is hidden'
                              : 'Friends can see you',
                          style: TextStyle(
                            color: LumiaColors.grey,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: _ghostMode,
                    onChanged: (v) => setState(() => _ghostMode = v),
                    activeThumbColor: LumiaColors.primary,
                    activeTrackColor: LumiaColors.primary.withValues(alpha: 0.3),
                    inactiveThumbColor: LumiaColors.grey,
                    inactiveTrackColor: Colors.white.withValues(alpha: 0.1),
                  ),
                ],
              ),
            ),
          ),

          // Bottom panel — nearby friends
          Positioned(
            bottom: 100,
            left: 16,
            right: 16,
            child: GlassCard(
              padding: const EdgeInsets.all(16),
              opacity: 0.1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.near_me_rounded,
                          color: LumiaColors.secondary, size: 18),
                      const SizedBox(width: 8),
                      const Text(
                        'Nearby Friends',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${MockData.friends.where((f) => f.user.isOnline).length} online',
                        style: TextStyle(
                          color: LumiaColors.secondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 72,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: MockData.friends
                          .where((f) => f.user.isOnline)
                          .length,
                      itemBuilder: (context, index) {
                        final friend = MockData.friends
                            .where((f) => f.user.isOnline)
                            .toList()[index];
                        return Container(
                          margin: const EdgeInsets.only(right: 16),
                          child: Column(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LumiaColors.accentGradient,
                                  boxShadow: [
                                    BoxShadow(
                                      color: LumiaColors.primary
                                          .withValues(alpha: 0.4),
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Text(
                                    friend.user.name[0],
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                friend.user.name.split(' ').first,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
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

  List<Widget> _buildFriendMarkers() {
    final markers = <Widget>[];
    final positions = [
      const Offset(0.2, 0.3),
      const Offset(0.6, 0.25),
      const Offset(0.4, 0.5),
      const Offset(0.75, 0.45),
      const Offset(0.3, 0.65),
    ];

    final onlineFriends =
        MockData.friends.where((f) => f.user.isOnline).toList();

    for (var i = 0; i < onlineFriends.length && i < positions.length; i++) {
      final friend = onlineFriends[i];
      final pos = positions[i];

      markers.add(
        Positioned(
          left: MediaQuery.of(context).size.width * pos.dx,
          top: MediaQuery.of(context).size.height * pos.dy,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: LumiaColors.surface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: LumiaColors.primary.withValues(alpha: 0.4),
                  ),
                ),
                child: Text(
                  friend.user.name.split(' ').first,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LumiaColors.accentGradient,
                  boxShadow: [
                    BoxShadow(
                      color: LumiaColors.primary.withValues(alpha: 0.5),
                      blurRadius: 12,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    friend.user.name[0],
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
    return markers;
  }
}

class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.03)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    // Draw grid lines
    const spacing = 40.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }

    // Draw some "road" lines
    final roadPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.06)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(0, size.height * 0.4),
      Offset(size.width, size.height * 0.35),
      roadPaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.3, 0),
      Offset(size.width * 0.35, size.height),
      roadPaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.7, 0),
      Offset(size.width * 0.65, size.height),
      roadPaint,
    );
    canvas.drawLine(
      Offset(0, size.height * 0.7),
      Offset(size.width, size.height * 0.75),
      roadPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
