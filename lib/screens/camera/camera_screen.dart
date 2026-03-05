import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import '../../core/theme.dart';
import '../../widgets/glassmorphism.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  CameraController? _controller;
  List<CameraDescription> _cameras = [];
  bool _isInitialized = false;
  bool _isFrontCamera = false;
  bool _isFlashOn = false;
  bool _isRecording = false;
  int _selectedFilter = 0;
  int _selectedExpiry = 0;
  String? _errorMessage;
  late AnimationController _pulseController;

  final List<String> _filters = [
    'None', 'Neon', 'Retro', 'Glow', 'Crystal', 'Vibe', 'Dreamy', 'Aurora',
  ];

  final List<String> _expiryLabels = ['10s', '1h', '24h', '∞'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras.isEmpty) {
        setState(() => _errorMessage = 'No cameras found');
        return;
      }
      await _setupCamera(_isFrontCamera ? 1 : 0);
    } catch (e) {
      setState(() => _errorMessage = 'Camera error: $e');
    }
  }

  Future<void> _setupCamera(int cameraIndex) async {
    if (_cameras.isEmpty) return;
    final idx = cameraIndex.clamp(0, _cameras.length - 1);

    final prevController = _controller;
    final newController = CameraController(
      _cameras[idx],
      ResolutionPreset.high,
      enableAudio: true,
      imageFormatGroup: ImageFormatGroup.jpeg,
    );

    // Dispose old controller
    await prevController?.dispose();

    try {
      await newController.initialize();
      if (!mounted) return;
      setState(() {
        _controller = newController;
        _isInitialized = true;
        _errorMessage = null;
      });
    } catch (e) {
      setState(() => _errorMessage = 'Failed to initialize camera');
    }
  }

  void _toggleCamera() async {
    if (_cameras.length < 2) return;
    setState(() {
      _isFrontCamera = !_isFrontCamera;
      _isInitialized = false;
    });
    await _setupCamera(_isFrontCamera ? 1 : 0);
  }

  void _toggleFlash() async {
    if (_controller == null || !_isInitialized) return;
    setState(() => _isFlashOn = !_isFlashOn);
    await _controller!.setFlashMode(
      _isFlashOn ? FlashMode.torch : FlashMode.off,
    );
  }

  Future<void> _capturePhoto() async {
    if (_controller == null || !_isInitialized) return;
    try {
      await _controller!.takePicture();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(children: [
            const Icon(Icons.check_circle, color: LumiaColors.success),
            const SizedBox(width: 8),
            const Expanded(child: Text('Snap captured! 📸', style: TextStyle(color: Colors.white))),
          ]),
          backgroundColor: LumiaColors.surface,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    } catch (e) {
      debugPrint('Capture error: $e');
    }
  }

  Future<void> _toggleRecording() async {
    if (_controller == null || !_isInitialized) return;
    if (_isRecording) {
      try {
        await _controller!.stopVideoRecording();
        setState(() => _isRecording = false);
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(children: [
              Icon(Icons.videocam, color: LumiaColors.accent),
              SizedBox(width: 8),
              Text('Video recorded! 🎬', style: TextStyle(color: Colors.white)),
            ]),
            backgroundColor: LumiaColors.surface,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
      } catch (e) {
        debugPrint('Stop recording error: $e');
      }
    } else {
      try {
        await _controller!.startVideoRecording();
        setState(() => _isRecording = true);
      } catch (e) {
        debugPrint('Start recording error: $e');
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_controller == null || !_controller!.value.isInitialized) return;
    if (state == AppLifecycleState.inactive) {
      _controller?.dispose();
    } else if (state == AppLifecycleState.resumed) {
      _setupCamera(_isFrontCamera ? 1 : 0);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LumiaColors.background,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Camera preview or fallback
          _buildCameraPreview(),

          // Color filter overlay
          if (_selectedFilter > 0) _buildFilterOverlay(),

          // Top controls
          _buildTopControls(),

          // Filter carousel
          _buildFilterCarousel(),

          // Expiry time selector
          _buildExpirySelector(),

          // AR effects bar
          _buildArEffectsBar(),

          // Bottom capture area
          _buildCaptureArea(),
        ],
      ),
    );
  }

  Widget _buildCameraPreview() {
    if (_errorMessage != null) {
      return Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1A0A2E), Color(0xFF0F0F14), Color(0xFF16213E)],
            begin: Alignment.topLeft, end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.camera_alt_rounded, color: Colors.white24, size: 48),
            const SizedBox(height: 16),
            Text(_errorMessage!, style: TextStyle(color: LumiaColors.grey, fontSize: 14)),
            const SizedBox(height: 16),
            GlassButton(text: 'Retry', onPressed: _initCamera, isSmall: true),
          ]),
        ),
      );
    }

    if (!_isInitialized || _controller == null) {
      return Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1A0A2E), Color(0xFF0F0F14), Color(0xFF16213E)],
            begin: Alignment.topLeft, end: Alignment.bottomRight,
          ),
        ),
        child: const Center(
          child: CircularProgressIndicator(color: LumiaColors.primary),
        ),
      );
    }

    return ClipRect(
      child: FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: _controller!.value.previewSize!.height,
          height: _controller!.value.previewSize!.width,
          child: CameraPreview(_controller!),
        ),
      ),
    );
  }

  Widget _buildFilterOverlay() {
    final filterColors = [
      Colors.transparent,
      LumiaColors.primary.withValues(alpha: 0.15),    // Neon
      Colors.amber.withValues(alpha: 0.12),            // Retro
      LumiaColors.secondary.withValues(alpha: 0.12),   // Glow
      Colors.cyan.withValues(alpha: 0.1),              // Crystal
      LumiaColors.accent.withValues(alpha: 0.12),      // Vibe
      Colors.indigo.withValues(alpha: 0.15),           // Dreamy
      const Color(0xFF00E676).withValues(alpha: 0.08), // Aurora
    ];
    return Container(
      color: filterColors[_selectedFilter.clamp(0, filterColors.length - 1)],
    );
  }

  Widget _buildTopControls() {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 8,
      left: 0, right: 0,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GlassIconButton(icon: Icons.close, onPressed: () {}),
            Row(children: [
              GlassIconButton(
                icon: _isFlashOn ? Icons.flash_on_rounded : Icons.flash_off_rounded,
                onPressed: _toggleFlash,
                color: _isFlashOn ? LumiaColors.warning : null,
              ),
              const SizedBox(width: 12),
              GlassIconButton(
                icon: Icons.flip_camera_ios_rounded,
                onPressed: _toggleCamera,
              ),
              const SizedBox(width: 12),
              GlassIconButton(icon: Icons.music_note_rounded, onPressed: () {}),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterCarousel() {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 70,
      left: 0, right: 0,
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
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  gradient: isSelected ? LumiaColors.primaryGradient : null,
                  color: isSelected ? null : Colors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? Colors.transparent : Colors.white.withValues(alpha: 0.1),
                  ),
                ),
                child: Text(
                  _filters[index],
                  style: TextStyle(
                    color: isSelected ? Colors.white : LumiaColors.grey,
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildExpirySelector() {
    return Positioned(
      right: 16, bottom: 180,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(_expiryLabels.length, (index) {
                final isSelected = _selectedExpiry == index;
                return GestureDetector(
                  onTap: () => setState(() => _selectedExpiry = index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 44, height: 44,
                    margin: const EdgeInsets.symmetric(vertical: 2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: isSelected ? LumiaColors.primaryGradient : null,
                    ),
                    child: Center(
                      child: Text(
                        _expiryLabels[index],
                        style: TextStyle(
                          color: isSelected ? Colors.white : LumiaColors.grey,
                          fontSize: 11, fontWeight: FontWeight.w600,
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
    );
  }

  Widget _buildArEffectsBar() {
    final icons = [
      Icons.face_retouching_natural, Icons.auto_awesome, Icons.blur_on,
      Icons.palette, Icons.emoji_emotions, Icons.stars, Icons.filter_drama, Icons.animation,
    ];
    final labels = ['Beauty', 'Sparkle', 'Blur', 'Color', 'Fun', 'Stars', 'Sky', 'Motion'];

    return Positioned(
      bottom: 130, left: 0, right: 0,
      child: SizedBox(
        height: 50,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: 8,
          itemBuilder: (context, index) => Container(
            margin: const EdgeInsets.only(right: 12),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Container(
                width: 36, height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.08),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
                ),
                child: Icon(icons[index], color: LumiaColors.grey, size: 18),
              ),
              const SizedBox(height: 2),
              Text(labels[index], style: TextStyle(color: LumiaColors.grey, fontSize: 9)),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _buildCaptureArea() {
    return Positioned(
      bottom: 0, left: 0, right: 0,
      child: Container(
        padding: const EdgeInsets.only(bottom: 40, top: 20, left: 30, right: 30),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Gallery
            GlassIconButton(icon: Icons.photo_library_rounded, onPressed: () {}, size: 48),

            // Capture button — tap for photo, long press for video
            GestureDetector(
              onTap: _capturePhoto,
              onLongPress: _toggleRecording,
              onLongPressUp: () {
                if (_isRecording) _toggleRecording();
              },
              child: AnimatedBuilder(
                animation: _pulseController,
                builder: (context, child) {
                  return Container(
                    width: 80, height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        width: 4,
                        color: _isRecording ? LumiaColors.error : Colors.white,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: (_isRecording ? LumiaColors.error : LumiaColors.primary)
                              .withValues(alpha: 0.3 + (_pulseController.value * 0.2)),
                          blurRadius: 20, spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Container(
                      margin: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: _isRecording
                            ? const LinearGradient(colors: [LumiaColors.error, Color(0xFFFF1744)])
                            : LumiaColors.primaryGradient,
                      ),
                      child: _isRecording
                          ? const Icon(Icons.stop_rounded, color: Colors.white, size: 32)
                          : null,
                    ),
                  );
                },
              ),
            ),

            // Send
            GlassIconButton(icon: Icons.send_rounded, onPressed: () {}, size: 48),
          ],
        ),
      ),
    );
  }
}
