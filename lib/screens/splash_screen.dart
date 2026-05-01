import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class SplashScreen extends StatefulWidget {
  final Widget nextScreen;

  const SplashScreen({super.key, required this.nextScreen});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim; // 0.0 (invisible) → 1.0 (visible)
  late Animation<double> _slideAnim; // slight upward drift

  @override
  void initState() {
    super.initState();

    // Set up controller
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this, // "vsync: this" hooks the animation to screen refresh
    );

    // Fade: starts invisible, ends fully visible
    _fadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
        // Interval(0, 0.7) means: complete the fade in the first 70% of time
      ),
    );

    // Slide: starts 28px below final position, drifts up to 0
    _slideAnim = Tween<double>(begin: 28.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.8, curve: Curves.easeOut),
      ),
    );

    // Start playing the animation
    _controller.forward();

    // Navigate away after animation + short pause
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(milliseconds: 900), () {
          if (!mounted) return; // guard: widget may have been removed
          Navigator.of(context).pushReplacement(
            PageRouteBuilder(
              pageBuilder: (_, __, ___) => widget.nextScreen,
              // Crossfade transition into the main app
              transitionsBuilder: (_, animation, __, child) {
                return FadeTransition(opacity: animation, child: child);
              },
              transitionDuration: const Duration(milliseconds: 500),
            ),
          );
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose(); // dispose controllers to free memory
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.splashBackground,
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Opacity(
              opacity: _fadeAnim.value,
              child: Transform.translate(
                // Shift widget down by slideAnim.value
                offset: Offset(0, _slideAnim.value),
                child: child,
              ),
            );
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Logo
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

              // App name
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

              // Divider line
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
    );
  }
}
