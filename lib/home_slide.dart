import 'package:flutter/material.dart';
import 'theme.dart';

/// Second carousel slide: the green banner.
/// "Artisans en vedette" section has been removed — this slide is now
/// just the banner visual on its own.
class HomeSlide extends StatelessWidget {
  const HomeSlide({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: MmiaColors.darkGreen,
      child: Stack(
        children: [
          // ===========================================================
          // PHOTO PLACEHOLDER — your banner_background.png still
          // contains a real, identifiable person, so it isn't wired in
          // here. To use your own rights-cleared image instead:
          // 1. Put your file in assets/images/
          // 2. Replace the Container below with:
          Positioned.fill(
            child: Image.asset(
              'assets/images/banner_background.png',
              fit: BoxFit.cover,
            ),
          ),
          // ===========================================================

          // Curved gold/cream swoosh at bottom of banner
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: ClipPath(
              clipper: _BottomCurveClipper(),
              child: Container(height: 90, color: MmiaColors.gold),
            ),
          ),

          // Text content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'MMIA',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 32,
                    ),
                  ),
                  const SizedBox(height: 48),
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        height: 1.3,
                        color: Colors.white,
                      ),
                      children: [
                        TextSpan(text: 'Le talent\ndes '),
                        TextSpan(
                          text: 'artisans\nbéninois',
                          style: TextStyle(color: MmiaColors.gold),
                        ),
                        TextSpan(text: ',\nnotre fierté'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Container(width: 22, height: 4, color: MmiaColors.green),
                      const SizedBox(width: 3),
                      Container(width: 22, height: 4, color: MmiaColors.gold),
                      const SizedBox(width: 3),
                      Container(width: 22, height: 4, color: MmiaColors.red),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Découvrez, soutenez\net valorisez nos artisans\net leurs œuvres.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      height: 1.4,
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
}

/// Creates the gold curved swoosh shape at the bottom of the banner.
class _BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, size.height * 0.6);
    path.quadraticBezierTo(
      size.width * 0.5,
      -size.height * 0.4,
      size.width,
      size.height * 0.5,
    );
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
