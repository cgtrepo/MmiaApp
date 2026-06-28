import 'dart:async';
import 'package:flutter/material.dart';
import 'splash_slide.dart';
import 'home_slide.dart';
import 'profile_slide.dart';
import 'theme.dart';

/// Hosts all 3 screens as carousel slides.
/// - Auto-advances every [autoAdvanceDuration].
/// - Supports manual swipe (built into PageView).
/// - Supports manual jump via the dot indicators.
/// - Auto-advance pauses briefly after manual interaction so it doesn't
///   fight the user, then resumes.
class CarouselScreen extends StatefulWidget {
  const CarouselScreen({super.key});

  @override
  State<CarouselScreen> createState() => _CarouselScreenState();
}

class _CarouselScreenState extends State<CarouselScreen> {
  static const int slideCount = 3;
  static const Duration autoAdvanceDuration = Duration(seconds: 5);
  static const Duration resumeDelayAfterInteraction = Duration(seconds: 5);

  final PageController _controller = PageController();
  int _currentPage = 0;
  Timer? _autoTimer;

  @override
  void initState() {
    super.initState();
    _startAutoAdvance();
  }

  @override
  void dispose() {
    _autoTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _startAutoAdvance() {
    _autoTimer?.cancel();
    _autoTimer = Timer.periodic(autoAdvanceDuration, (_) {
      final next = (_currentPage + 1) % slideCount;
      _controller.animateToPage(
        next,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  /// Called whenever the user manually swipes or taps a dot.
  /// Pauses auto-advance briefly, then restarts it so the carousel
  /// keeps cycling on its own afterward.
  void _onManualInteraction() {
    _autoTimer?.cancel();
    _autoTimer = Timer(resumeDelayAfterInteraction, _startAutoAdvance);
  }

  void _goToPage(int index) {
    _onManualInteraction();
    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              // Detect manual swipes (drag) to pause auto-advance.
              if (notification is UserScrollNotification ||
                  notification is ScrollStartNotification) {
                _onManualInteraction();
              }
              return false;
            },
            child: PageView(
              controller: _controller,
              onPageChanged: (index) {
                setState(() => _currentPage = index);
              },
              children: const [
                SplashSlide(),
                HomeSlide(),
                ProfileSlide(),
              ],
            ),
          ),

          // Dot indicators, manual navigation
          Positioned(
            bottom: 28,
            left: 0,
            right: 0,
            child: SafeArea(
              top: false,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(slideCount, (index) {
                  final isActive = index == _currentPage;
                  return GestureDetector(
                    onTap: () => _goToPage(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      width: isActive ? 22 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: isActive
                            ? MmiaColors.gold
                            : Colors.white.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(4),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 3,
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
