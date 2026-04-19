import 'package:flutter/material.dart';
import 'dart:math';
import 'package:facein_app/core/theme/colors.dart';
import 'package:facein_app/faetures/splash/splash_model.dart';
import 'package:facein_app/faetures/auth/login_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final Random _random = Random();

  late final List<Star> stars;

  // ANIMATION DIRECT TO LOGIN PAGE
  void _goToLogin() {
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 800),
          pageBuilder: (_, _, _) => const LoginScreen(),
          transitionsBuilder: (context, animation, _, child) {
            final fade = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOut,
            );

            final scale = Tween<double>(begin: 1.15, end: 1.0).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
            );

            return FadeTransition(
              opacity: fade,
              child: ScaleTransition(scale: scale, child: child),
            );
          },
        ),
      );
    });
  }

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 14),
    )..repeat();

    _goToLogin();

    stars = List.generate(60, (_) {
      return Star(
        radius: 100 + _random.nextDouble() * 700,
        speed: 0.3 + _random.nextDouble() * 1.5,
        size: 1.5 + _random.nextDouble() * 3.5,
        phase: _random.nextDouble() * 2 * pi,
        reverse: _random.nextBool(),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ORBIT
  Widget orbit({
    required double radius,
    required double opacity,
    required double cx,
    required double cy,
  }) {
    return Positioned(
      left: cx - radius,
      top: cy - radius,
      child: Container(
        width: radius * 2,
        height: radius * 2,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withOpacity(opacity),
            width: 1,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    final cx = w / 2;
    final cy = h / 2;

    final maxOrbit = w * 2.5;
    final step = 90.0;

    final count = (((maxOrbit - step) / step).floor()).clamp(0, 9999);

    return Scaffold(
      backgroundColor: CustomColors.primaryBackground,
      body: Stack(
        children: [
          // ORBIT SYSTEM
          ...List.generate(count, (i) {
            final radius = step + (i * step);
            final opacity = (radius / maxOrbit) * 0.25;
            return orbit(radius: radius, opacity: opacity, cx: cx, cy: cy);
          }),

          // STAR SYSTEM
          AnimatedBuilder(
            animation: _controller,
            builder: (_, _) {
              return Stack(
                children: stars.map((s) {
                  final angle =
                      (_controller.value * 2 * pi * s.speed) +
                      s.phase * (s.reverse ? -1 : 1);

                  final x = cx + s.radius * cos(angle);
                  final y = cy + s.radius * sin(angle);

                  return Positioned(
                    left: x,
                    top: y,
                    child: Container(
                      width: s.size,
                      height: s.size,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.white.withOpacity(0.8),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),

          // CENTER CONTENT
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset('assets/logo-FaceIn.PNG', width: 80, height: 80),
                const SizedBox(height: 14),
                Text.rich(
                  TextSpan(
                    text: "Face",
                    style: TextStyle(
                      color: CustomColors.whiteText,
                      fontSize: 46,
                      fontWeight: FontWeight.bold,
                    ),
                    children: [
                      TextSpan(
                        text: "In",
                        style: TextStyle(color: CustomColors.blue),
                      ),
                    ],
                  ),
                ),
                Text(
                  "Satu tatapan, sudah tercatat.",
                  style: TextStyle(
                    color: CustomColors.grayText,
                    fontSize: 16.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
