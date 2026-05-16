import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class SplashScreen extends StatefulWidget {
  final Widget nextScreen;

  const SplashScreen({super.key, required this.nextScreen});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // Controls the visibility and position of the logo/text.
  bool _isVisible = false;

  @override
  void initState() {
    super.initState();
    _startAnimation();
  }

  Future<void> _startAnimation() async {
    // A brief delay before starting the animation for a smoother user experience.
    await Future.delayed(const Duration(milliseconds: 100));
    if (!mounted) return;
    setState(() => _isVisible = true);

    // Displays the splash content for a set duration before navigating to the main app.
    await Future.delayed(const Duration(milliseconds: 2500));
    if (!mounted) return;

    // Smooth transition into the next screen (e.g., MainNavigation).
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => widget.nextScreen,
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.splashBackground,
      body: Center(
        // Provides the fade-in effect.
        child: AnimatedOpacity(
          opacity: _isVisible ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 1200),
          curve: Curves.easeOut,
          // Provides the slide-up effect using a transform.
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 1200),
            curve: Curves.easeOut,
            transform: Matrix4.translationValues(0, _isVisible ? 0 : 30, 0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Application Logo
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: AppColors.splashDot.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.home_outlined,
                      color: AppColors.splashDot,
                      size: 36,
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // App Title
                const Text(
                  'MAISON',
                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.w700,
                    color: AppColors.splashTitle,
                    letterSpacing: 10,
                  ),
                ),

                const SizedBox(height: 10),

                // Divider
                Container(
                  width: 40,
                  height: 1.5,
                  color: AppColors.splashDot,
                ),

                const SizedBox(height: 14),

                // Slogan
                const Text(
                  'Curated living, delivered.',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.splashSlogan,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
