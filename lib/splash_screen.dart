import 'dart:async';
import 'package:flutter/material.dart';

class MatchPointSplashScreen extends StatefulWidget {
  final Widget nextScreen;
  final Duration duration;

  const MatchPointSplashScreen({
    super.key,
    required this.nextScreen,
    this.duration = const Duration(seconds: 3),
  });

  @override
  State<MatchPointSplashScreen> createState() => _MatchPointSplashScreenState();
}

class _MatchPointSplashScreenState extends State<MatchPointSplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _fadeAnimation;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 0.94, end: 1.05).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _timer = Timer(widget.duration, _goToNextScreen);
  }

  void _goToNextScreen() {
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 600),
        pageBuilder: (_, __, ___) => widget.nextScreen,
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.15),
            radius: 1.15,
            colors: [
              Color(0xFF6B0F1A),
              Color(0xFF2B060C),
              Color(0xFF120205),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              ScaleTransition(
                scale: _scaleAnimation,
                child: Container(
                  width: 230,
                  height: 230,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFF2E55).withValues(alpha: 0.38),
                        blurRadius: 48,
                        spreadRadius: 8,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(32),
                    child: Image.asset(
                      'assets/images/splash_screen.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const _FallbackHeartBadge(),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              FadeTransition(
                opacity: _fadeAnimation,
                child: RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                    ),
                    children: [
                      TextSpan(text: 'Match', style: TextStyle(color: Colors.white)),
                      TextSpan(text: 'Point', style: TextStyle(color: Color(0xFFFF6B81))),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Find Your Perfect Match',
                style: TextStyle(color: Color(0xFFF3D5DC), fontSize: 15, letterSpacing: 0.4),
              ),
              const Spacer(flex: 2),
              const SizedBox(
                width: 26,
                height: 26,
                child: CircularProgressIndicator(
                  strokeWidth: 2.4,
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFF8FA3)),
                ),
              ),
              const SizedBox(height: 12),
              const Text('Loading...', style: TextStyle(color: Color(0xFFE6C2CA), fontSize: 13)),
              const SizedBox(height: 36),
            ],
          ),
        ),
      ),
    );
  }
}

class _FallbackHeartBadge extends StatelessWidget {
  const _FallbackHeartBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF3A0812),
      alignment: Alignment.center,
      child: const Icon(Icons.favorite, size: 120, color: Color(0xFFD91E4A)),
    );
  }
}
