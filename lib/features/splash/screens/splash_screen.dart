import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:chef_ai/core/constants/app_colors.dart';
import 'package:chef_ai/core/routing/app_router.dart';
import 'package:chef_ai/core/utils/onboarding_prefs.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _pulseController;
  late AnimationController _particleController;
  late AnimationController _textController;

  late Animation<double> _logoScale;
  late Animation<double> _logoRotate;
  late Animation<double> _pulseAnim;
  late Animation<double> _textFade;
  late Animation<Offset> _textSlide;

  @override
  void initState() {
    super.initState();

    // Logo appearance animation
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _logoScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 0.0, end: 1.15)
            .chain(CurveTween(curve: Curves.easeOutBack)),
        weight: 60,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 1.15, end: 1.0)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 40,
      ),
    ]).animate(_logoController);

    _logoRotate = Tween<double>(begin: -0.5, end: 0.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeOutCubic),
    );

    // Continuous pulse animation
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _pulseAnim = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // Particles animation
    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    // Text animation
    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _textFade = CurvedAnimation(
      parent: _textController,
      curve: Curves.easeOut,
    );

    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeOutCubic),
    );

    // Start sequence
    _startAnimations();
  }

  void _startAnimations() async {
    _logoController.forward();
    await Future.delayed(const Duration(milliseconds: 400));
    _textController.forward();

    // Navigate after animations
    await Future.delayed(const Duration(milliseconds: 2400));
    await _handleNavigation();
  }

  Future<void> _handleNavigation() async {
    final isDone = await OnboardingPrefs().isOnboardingComplete();
    if (!mounted) return;

    if (isDone) {
      context.go(AppRouter.login);
    } else {
      context.go(AppRouter.onboarding);
    }
  }

  @override
  void dispose() {
    _logoController.dispose();
    _pulseController.dispose();
    _particleController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Animated gradient background
          _buildAnimatedBackground(),

          // Floating particles
          _buildParticles(),

          // Main content
          _buildMainContent(),
        ],
      ),
    );
  }

  // ============================================
  // 1. ANIMATED GRADIENT BACKGROUND
  // ============================================
  Widget _buildAnimatedBackground() {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, _) {
        return Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.center,
              radius: 1.2 + (_pulseAnim.value * 0.3),
              colors: [
                AppColors.aiAccent.withValues(alpha: 0.15),
                AppColors.foodAccent.withValues(alpha: 0.08),
                AppColors.background,
                AppColors.background,
              ],
              stops: const [0.0, 0.3, 0.7, 1.0],
            ),
          ),
        );
      },
    );
  }

  // ============================================
  // 2. FLOATING PARTICLES
  // ============================================
  Widget _buildParticles() {
    return AnimatedBuilder(
      animation: _particleController,
      builder: (context, _) {
        return CustomPaint(
          size: Size.infinite,
          painter: _ParticlesPainter(_particleController.value),
        );
      },
    );
  }

  // ============================================
  // 3. MAIN CONTENT (Logo + Text)
  // ============================================
  Widget _buildMainContent() {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Animated Logo
            AnimatedBuilder(
              animation: Listenable.merge([_logoController, _pulseController]),
              builder: (context, _) {
                return Transform.rotate(
                  angle: _logoRotate.value,
                  child: Transform.scale(
                    scale: _logoScale.value,
                    child: _buildLogo(),
                  ),
                );
              },
            ),

            const SizedBox(height: 40),

            // Animated Text
            SlideTransition(
              position: _textSlide,
              child: FadeTransition(
                opacity: _textFade,
                child: _buildText(),
              ),
            ),

            const SizedBox(height: 80),

            // Loading indicator
            FadeTransition(
              opacity: _textFade,
              child: _buildLoadingDots(),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================
  // LOGO WITH GLOW
  // ============================================
  Widget _buildLogo() {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, _) {
        final glowIntensity = _pulseAnim.value;

        return Container(
          width: 160,
          height: 160,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                AppColors.elevatedSurface,
                AppColors.surface,
              ],
            ),
            boxShadow: [
              // Cyan glow (AI accent)
              BoxShadow(
                color:
                    AppColors.aiAccent.withValues(alpha: 0.5 * glowIntensity),
                blurRadius: 40 * glowIntensity,
                spreadRadius: 8 * glowIntensity,
              ),
              // Orange glow (food accent)
              BoxShadow(
                color:
                    AppColors.foodAccent.withValues(alpha: 0.3 * glowIntensity),
                blurRadius: 30 * glowIntensity,
                spreadRadius: 4 * glowIntensity,
              ),
            ],
            border: Border.all(
              color: AppColors.aiAccent.withValues(alpha: 0.4),
              width: 2,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Image.asset(
              'assets/icons/splash_screen_icon.png',
              fit: BoxFit.contain,
            ),
          ),
        );
      },
    );
  }

  // ============================================
  // TEXT WITH GRADIENT
  // ============================================
  Widget _buildText() {
    return Column(
      children: [
        // App name with gradient
        ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            colors: [
              AppColors.foodAccent,
              AppColors.warmAccent,
              AppColors.aiAccent,
            ],
          ).createShader(bounds),
          child: const Text(
            'ChefAI',
            style: TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.5,
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Tagline
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.aiAccent.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.aiAccent.withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.auto_awesome_rounded,
                size: 14,
                color: AppColors.aiAccent,
              ),
              const SizedBox(width: 6),
              Text(
                'Cook smarter with AI',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ============================================
  // LOADING DOTS
  // ============================================
  Widget _buildLoadingDots() {
    return SizedBox(
      height: 20,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: List.generate(3, (index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: _LoadingDot(delay: index * 200),
          );
        }),
      ),
    );
  }
}

// ============================================
// LOADING DOT WIDGET
// ============================================
class _LoadingDot extends StatefulWidget {
  final int delay;
  const _LoadingDot({required this.delay});

  @override
  State<_LoadingDot> createState() => _LoadingDotState();
}

class _LoadingDotState extends State<_LoadingDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _animation = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _controller.repeat(reverse: true);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, _) {
        return Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: AppColors.aiAccent.withValues(alpha: _animation.value),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.aiAccent
                    .withValues(alpha: 0.5 * _animation.value),
                blurRadius: 8,
                spreadRadius: 1,
              ),
            ],
          ),
        );
      },
    );
  }
}

// ============================================
// PARTICLES PAINTER
// ============================================
class _ParticlesPainter extends CustomPainter {
  final double animationValue;
  final List<_Particle> particles;

  _ParticlesPainter(this.animationValue)
      : particles = List.generate(25, (i) => _Particle(seed: i));

  @override
  void paint(Canvas canvas, Size size) {
    for (final particle in particles) {
      final progress = (animationValue + particle.offset) % 1.0;

      final x = particle.startX * size.width +
          math.sin(progress * math.pi * 2 + particle.seed) * 30;

      final y = size.height - (progress * size.height * 1.2);

      final opacity = (math.sin(progress * math.pi) * 0.6).clamp(0.0, 1.0);
      final radius = particle.size + math.sin(progress * math.pi * 4) * 0.5;

      // Draw glow
      final glowPaint = Paint()
        ..color = particle.color.withValues(alpha: opacity * 0.3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
      canvas.drawCircle(Offset(x, y), radius * 3, glowPaint);

      // Draw particle
      final paint = Paint()..color = particle.color.withValues(alpha: opacity);
      canvas.drawCircle(Offset(x, y), radius, paint);
    }
  }

  @override
  bool shouldRepaint(_ParticlesPainter oldDelegate) => true;
}

class _Particle {
  final int seed;
  late final double startX;
  late final double offset;
  late final double size;
  late final Color color;

  _Particle({required this.seed}) {
    final random = math.Random(seed);
    startX = random.nextDouble();
    offset = random.nextDouble();
    size = 1.5 + random.nextDouble() * 2;
    color = random.nextBool() ? AppColors.aiAccent : AppColors.foodAccent;
  }
}
