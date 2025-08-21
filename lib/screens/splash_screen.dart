import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math' as math;

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // Animation controllers for different screen elements
  late AnimationController _mainController;
  late AnimationController _bagController;
  late AnimationController _textController;
  late AnimationController _shimmerController;
  late AnimationController _breathingController;

  // Specific animations driven by the controllers
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _bagSlideAnimation;
  late Animation<double> _textFadeAnimation;
  late Animation<Offset> _logoSlideAnimation;
  late Animation<double> _shimmerAnimation;
  late Animation<double> _breathingAnimation;

  @override
  void initState() {
    super.initState();

    // Initialization of all animation controllers with their durations
    _mainController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    _bagController = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    );
    _textController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _shimmerController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    );
    _breathingController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    // Linking animations to controllers
    _setupAnimations();
    // Starting the animation sequence
    _startAnimations();

    // Navigate to the home screen after a delay
    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacementNamed(context, '/home');
    });
  }

  /// Sets up the tween and curve for each animation.
  void _setupAnimations() {
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.0, 0.7, curve: Curves.easeOutQuart),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.2, 1.0, curve: Curves.elasticOut),
      ),
    );

    _logoSlideAnimation =
        Tween<Offset>(begin: const Offset(0, -2), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.0, 0.8, curve: Curves.easeOutBack),
      ),
    );

    _bagSlideAnimation = Tween<double>(begin: 150.0, end: 0.0).animate(
      CurvedAnimation(parent: _bagController, curve: Curves.easeOutBack),
    );

    _textFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeInOut),
    );

    _shimmerAnimation = Tween<double>(begin: -1.5, end: 2.5).animate(
      CurvedAnimation(parent: _shimmerController, curve: Curves.easeInOut),
    );

    _breathingAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _breathingController, curve: Curves.easeInOut),
    );
  }

  /// Starts the animations in a choreographed sequence.
  void _startAnimations() async {
    _breathingController.repeat(reverse: true);
    _mainController.forward();

    await Future.delayed(const Duration(milliseconds: 600));
    _bagController.forward();

    await Future.delayed(const Duration(milliseconds: 400));
    _textController.forward();

    await Future.delayed(const Duration(milliseconds: 300));
    _shimmerController.repeat();
  }

  @override
  void dispose() {
    _mainController.dispose();
    _bagController.dispose();
    _textController.dispose();
    _shimmerController.dispose();
    _breathingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          // A deep, luxurious gradient background
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.5,
            colors: [
              Color(0xFF1A0F0A), // Deep coffee center
              Color(0xFF2D1B15), // Rich mocha
              Color(0xFF3D251A), // Warm chocolate
              Color(0xFF1A0F0A), // Back to deep coffee
            ],
            stops: [0.0, 0.4, 0.8, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Main content with a subtle breathing animation
            Center(
              child: AnimatedBuilder(
                animation: _breathingAnimation,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _breathingAnimation.value,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildEnhancedLogo(),
                        const SizedBox(height: 60),
                        _buildBagDisplay(),
                        const SizedBox(height: 50),
                        _buildSubtitle(),
                        const SizedBox(height: 80),
                        _buildPremiumLoader(),
                      ],
                    ),
                  );
                },
              ),
            ),
            // A soft glow overlay that animates with the breathing effect
            _buildOverlayGlow(),
          ],
        ),
      ),
    );
  }

  /// Builds the main logo with enhanced visual effects.
  Widget _buildEnhancedLogo() {
    return AnimatedBuilder(
      animation: _mainController,
      builder: (context, child) {
        return SlideTransition(
          position: _logoSlideAnimation,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Container(
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      Colors.white.withOpacity(0.15),
                      Colors.white.withOpacity(0.05),
                      Colors.transparent,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(40),
                  border: Border.all(
                    color: const Color(0xFFD4AF37).withOpacity(0.4),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFD4AF37).withOpacity(0.3),
                      blurRadius: 40,
                      spreadRadius: 10,
                    ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    AnimatedBuilder(
                      animation: _shimmerController,
                      builder: (context, child) {
                        return ShaderMask(
                          shaderCallback: (bounds) {
                            return LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Colors.white.withOpacity(0.5),
                                const Color(0xFFFFD700),
                                const Color(0xFFD4AF37),
                                Colors.white.withOpacity(0.5),
                              ],
                              stops: [
                                (_shimmerAnimation.value - 0.4).clamp(0.0, 1.0),
                                (_shimmerAnimation.value - 0.2).clamp(0.0, 1.0),
                                _shimmerAnimation.value.clamp(0.0, 1.0),
                                (_shimmerAnimation.value + 0.2).clamp(0.0, 1.0),
                              ],
                            ).createShader(bounds);
                          },
                          child: const Text(
                            'Auréa',
                            style: TextStyle(
                              fontFamily: 'PlayfairDisplay',
                              fontSize: 56,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              letterSpacing: 6,
                              shadows: [
                                Shadow(
                                  color: Colors.black54,
                                  offset: Offset(2, 2),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFFFD700),
                            Color(0xFFD4AF37),
                            Color(0xFFC0B283),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFD4AF37).withOpacity(0.5),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: const Text(
                        'Luxury Bags',
                        style: TextStyle(
                          fontFamily: 'PlayfairDisplay',
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  /// Builds the product display with an entrance animation.
  Widget _buildBagDisplay() {
    return AnimatedBuilder(
      animation: _bagController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _bagSlideAnimation.value),
          child: FadeTransition(
            opacity: _bagController,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFFFFD700).withOpacity(0.2),
                    Colors.transparent,
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFD4AF37).withOpacity(0.4),
                    blurRadius: 50,
                    spreadRadius: 5,
                  ),
                  BoxShadow(
                    color: Colors.black.withOpacity(0.4),
                    blurRadius: 30,
                    offset: const Offset(0, 20),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Stack(
                  children: [
                    Image.asset(
                      'assets/splash_screen.png',
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            const Color(0xFFFFD700).withOpacity(0.1),
                            Colors.transparent,
                            const Color(0xFFD4AF37).withOpacity(0.1),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  /// Builds the animated subtitle text.
  Widget _buildSubtitle() {
    return AnimatedBuilder(
      animation: _textController,
      builder: (context, child) {
        return FadeTransition(
          opacity: _textFadeAnimation,
          child: Column(
            children: [
              ShaderMask(
                shaderCallback: (bounds) {
                  return const LinearGradient(
                    colors: [
                      Color(0xFFFFD700),
                      Color(0xFFD4AF37),
                      Color(0xFFC0B283),
                    ],
                  ).createShader(bounds);
                },
                child: const Text(
                  'Luxury • Elegance • Prestige',
                  style: TextStyle(
                    fontFamily: 'PlayfairDisplay',
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 2,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Experience the Art of Premium Craftsmanship',
                style: TextStyle(
                  fontFamily: 'PlayfairDisplay',
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.8),
                  fontWeight: FontWeight.w300,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Builds the custom loading animation section.
  Widget _buildPremiumLoader() {
    return AnimatedBuilder(
      animation: _textController,
      builder: (context, child) {
        return FadeTransition(
          opacity: _textFadeAnimation,
          child: Column(
            children: [
              const AestheticLoader(),
              const SizedBox(height: 20),
              Text(
                'Curating Excellence...',
                style: TextStyle(
                  fontFamily: 'PlayfairDisplay',
                  fontSize: 14,
                  color: Colors.white.withOpacity(0.6),
                  letterSpacing: 3,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Builds a subtle, animated glow overlay for added depth.
  Widget _buildOverlayGlow() {
    return AnimatedBuilder(
      animation: _breathingController,
      builder: (context, child) {
        return Positioned.fill(
          child: IgnorePointer(
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 1.2,
                  colors: [
                    const Color(0xFFFFD700).withOpacity(
                      0.05 * _breathingAnimation.value,
                    ),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// A custom, aesthetically pleasing loading widget.
class AestheticLoader extends StatefulWidget {
  const AestheticLoader({Key? key}) : super(key: key);

  @override
  _AestheticLoaderState createState() => _AestheticLoaderState();
}

class _AestheticLoaderState extends State<AestheticLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 60,
      height: 60,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          return CustomPaint(
            painter: AestheticLoaderPainter(_animation.value),
          );
        },
      ),
    );
  }
}

/// Custom painter for the [AestheticLoader].
/// It draws a series of rotating and fading shapes to create an intricate pattern.
class AestheticLoaderPainter extends CustomPainter {
  final double animationValue;
  final int numberOfShapes = 4;

  AestheticLoaderPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final path = Path();

    for (int i = 0; i < numberOfShapes; i++) {
      // Calculate opacity based on a sine wave for a pulsing effect
      final opacityFactor =
          (math.sin(animationValue * 2 * math.pi + i * math.pi / 2) + 1) / 2;
      paint.shader = LinearGradient(
        colors: [
          const Color(0xFFD4AF37).withOpacity(opacityFactor),
          const Color(0xFFC0B283).withOpacity(opacityFactor * 0.5),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius));

      // Each shape rotates and moves outwards from the center
      final angle = 2 * math.pi * (animationValue + i / numberOfShapes);
      final shapeRadius = radius * 0.7 * (0.5 + opacityFactor * 0.5);

      final x1 = center.dx + shapeRadius * math.cos(angle);
      final y1 = center.dy + shapeRadius * math.sin(angle);
      final p1 = Offset(x1, y1);

      final x2 = center.dx + shapeRadius * 0.6 * math.cos(angle + 0.5);
      final y2 = center.dy + shapeRadius * 0.6 * math.sin(angle + 0.5);
      final p2 = Offset(x2, y2);

      final x4 = center.dx + shapeRadius * 0.6 * math.cos(angle - 0.5);
      final y4 = center.dy + shapeRadius * 0.6 * math.sin(angle - 0.5);
      final p4 = Offset(x4, y4);

      path.moveTo(p1.dx, p1.dy);
      path.quadraticBezierTo(p2.dx, p2.dy, center.dx, center.dy);
      path.quadraticBezierTo(p4.dx, p4.dy, p1.dx, p1.dy);

      canvas.drawPath(path, paint);
      path.reset();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
