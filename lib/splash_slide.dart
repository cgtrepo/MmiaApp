import 'package:flutter/material.dart';
import 'theme.dart';

/// First carousel slide: splash / intro visual.
/// No button here anymore — advancing is handled by the carousel itself
/// (auto-advance timer + manual swipe/dot tap in carousel_screen.dart).
class SplashSlide extends StatelessWidget {
  const SplashSlide({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: MmiaColors.creamBackground,
      child: Stack(
        children: [
          // Your real extracted background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/splash_background.png',
              fit: BoxFit.fill,
              errorBuilder: (context, error, stackTrace) =>
                  Container(color: MmiaColors.creamBackground),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: Column(
                children: [
                  const Spacer(flex: 3),

                  // MMIA wordmark
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 64,
                        letterSpacing: 1,
                      ),
                      children: [
                        TextSpan(
                          text: 'MMI',
                          style: TextStyle(color: MmiaColors.darkBrown),
                        ),
                        TextSpan(
                          text: 'A',
                          style: TextStyle(color: MmiaColors.gold),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(width: 22, height: 5, color: MmiaColors.green),
                      const SizedBox(width: 3),
                      Container(width: 22, height: 5, color: MmiaColors.gold),
                      const SizedBox(width: 3),
                      Container(width: 22, height: 5, color: MmiaColors.red),
                    ],
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    'Valorisons le savoir-faire\ndes artisans béninois',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: MmiaColors.darkBrown,
                      height: 1.4,
                    ),
                  ),

                  const Spacer(flex: 3),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
