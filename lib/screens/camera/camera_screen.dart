import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../widgets/glassmorphism.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  int _selectedFilter = 0;
  int _selectedExpiry = 0;
  bool _isFlashOn = false;
  bool _isFrontCamera = false;

  final List<String> _filters = [
    'None', 'Neon', 'Retro', 'Glow', 'Crystal', 'Vibe', 'Dreamy', 'Aurora',
  ];

  final List<Map<String, dynamic>> _expiryOptions = [
    {'label': '10s', 'icon': Icons.timer},
    {'label': '1h', 'icon': Icons.hourglass_bottom},
    {'label': '24h', 'icon': Icons.today},
    {'label': '∞', 'icon': Icons.all_inclusive},
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Camera preview simulation
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF1A0A2E),
                  Color(0xFF0F0F14),
                  Color(0xFF16213E),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedBuilder(
                    animation: _pulseController,
                    builder: (context, child) {
                      return Container(
                        width: 100 + (_pulseController.value * 10),
                        height: 100 + (_pulseController.value * 10),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: LumiaColors.primary.withValues(
                              alpha: 0.3 + (_pulseController.value * 0.2),
                            ),
                            width: 2,
                          ),
                        ),
                        child: const Icon(
                          Icons.camera_alt_rounded,
                          color: Colors.white24,
                          size: 48,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Camera Preview',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.3),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Top controls
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GlassIconButton(
                    icon: Icons.close,
                    onPressed: () {},
                  ),
                  Row(
                    children: [
                      GlassIconButton(
                        icon: _isFlashOn
                            ? Icons.flash_on_rounded
                            : Icons.flash_off_rounded,
                        onPressed: () =>
                            setState(() => _isFlashOn = !_isFlashOn),
                        color: _isFlashOn ? LumiaColors.warning : null,
                      ),
                      const SizedBox(width: 12),
                      GlassIconButton(
                        icon: Icons.flip_camera_ios_rounded,
                        onPressed: () =>
                            setState(() => _isFrontCamera = !_isFrontCamera),
                      ),
                      const SizedBox(width: 12),
                      GlassIconButton(
                        icon: Icons.music_note_rounded,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Filter carousel
          Positioned(
            top: MediaQuery.of(context).padding.top + 70,
            left: 0,
            right: 0,
            child: SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _filters.length,
                itemBuilder: (context, index) {
                  final isSelected = _selectedFilter == index;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedFilter = index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        gradient:
                            isSelected ? LumiaColors.primaryGradient : null,
                        color: isSelected
                            ? null
                            : Colors.white.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? Colors.transparent
                              : Colors.white.withValues(alpha: 0.1),
                        ),
                      ),
                      child: Text(
                        _filters[index],
                        style: TextStyle(
                          color: isSelected ? Colors.white : LumiaColors.grey,
                          fontSize: 13,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // Expiry time selector
          Positioned(
            right: 16,
            bottom: 180,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      vertical: 8, horizontal: 6),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.1),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(_expiryOptions.length, (index) {
                      final isSelected = _selectedExpiry == index;
                      return GestureDetector(
                        onTap: () =>
                            setState(() => _selectedExpiry = index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: 44,
                          height: 44,
                          margin: const EdgeInsets.symmetric(vertical: 2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: isSelected
                                ? LumiaColors.primaryGradient
                                : null,
                            color: isSelected
                                ? null
                                : Colors.transparent,
                          ),
                          child: Center(
                            child: Text(
                              _expiryOptions[index]['label'] as String,
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : LumiaColors.grey,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),
            ),
          ),

          // Bottom capture area
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.only(
                  bottom: 40, top: 20, left: 30, right: 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Gallery
                  GlassIconButton(
                    icon: Icons.photo_library_rounded,
                    onPressed: () {},
                    size: 48,
                  ),

                  // Capture button
                  GestureDetector(
                    onTap: () {},
                    child: AnimatedBuilder(
                      animation: _pulseController,
                      builder: (context, child) {
                        return Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              width: 4,
                              color: Colors.white,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: LumiaColors.primary.withValues(
                                    alpha: 0.3 +
                                        (_pulseController.value * 0.2)),
                                blurRadius: 20,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Container(
                            margin: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LumiaColors.primaryGradient,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // Send/friends
                  GlassIconButton(
                    icon: Icons.send_rounded,
                    onPressed: () {},
                    size: 48,
                  ),
                ],
              ),
            ),
          ),

          // AR effects bar
          Positioned(
            bottom: 130,
            left: 0,
            right: 0,
            child: SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: 8,
                itemBuilder: (context, index) {
                  final icons = [
                    Icons.face_retouching_natural,
                    Icons.auto_awesome,
                    Icons.blur_on,
                    Icons.palette,
                    Icons.emoji_emotions,
                    Icons.stars,
                    Icons.filter_drama,
                    Icons.animation,
                  ];
                  final labels = [
                    'Beauty', 'Sparkle', 'Blur', 'Color',
                    'Fun', 'Stars', 'Sky', 'Motion',
                  ];
                  return Container(
                    margin: const EdgeInsets.only(right: 12),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withValues(alpha: 0.08),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.15),
                            ),
                          ),
                          child: Icon(
                            icons[index],
                            color: LumiaColors.grey,
                            size: 18,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          labels[index],
                          style: TextStyle(
                            color: LumiaColors.grey,
                            fontSize: 9,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
