import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // Circle expand from center (wipe background)
  late AnimationController _circleController;
  late Animation<double> _circleScale;

  // Logo pop in
  late AnimationController _logoController;
  late Animation<double> _logoFade;
  late Animation<double> _logoScale;

  // Title wipe left→right, subtitle fade
  late AnimationController _textController;
  late Animation<double> _titleWipe;
  late Animation<double> _subtitleFade;

  // Buttons slide up from bottom
  late AnimationController _btnController;
  late Animation<Offset> _btnSlide;
  late Animation<double> _btnFade;

  @override
  void initState() {
    super.initState();

    _circleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _circleScale = CurvedAnimation(
      parent: _circleController,
      curve: Curves.easeOutExpo,
    );

    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _logoFade = CurvedAnimation(parent: _logoController, curve: Curves.easeIn);
    _logoScale = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.elasticOut),
    );

    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _titleWipe =
        CurvedAnimation(parent: _textController, curve: Curves.easeOut);
    _subtitleFade = CurvedAnimation(
      parent: _textController,
      curve: const Interval(0.4, 1.0, curve: Curves.easeIn),
    );

    _btnController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _btnSlide = Tween<Offset>(
      begin: const Offset(0, 1.8),
      end: Offset.zero,
    ).animate(
        CurvedAnimation(parent: _btnController, curve: Curves.easeOutCubic));
    _btnFade = CurvedAnimation(parent: _btnController, curve: Curves.easeIn);

    _runSequence();
  }

  Future<void> _runSequence() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _circleController.forward();

    await Future.delayed(const Duration(milliseconds: 600));
    _logoController.forward();

    await Future.delayed(const Duration(milliseconds: 500));
    _textController.forward();

    await Future.delayed(const Duration(milliseconds: 450));
    _btnController.forward();
  }

  @override
  void dispose() {
    _circleController.dispose();
    _logoController.dispose();
    _textController.dispose();
    _btnController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Stack(
        children: [
          // ── Wipe: radial circle expands from center outward ──
          Center(
            child: ScaleTransition(
              scale: _circleScale,
              child: Container(
                width: size.width * 2.8,
                height: size.width * 2.8,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    center: Alignment.center,
                    radius: 0.5,
                    colors: [
                      Color(0xFF3D0E8E),
                      Color(0xFF1A0845),
                      AppTheme.background,
                    ],
                    stops: [0.0, 0.55, 1.0],
                  ),
                ),
              ),
            ),
          ),

          // ── Main content ──
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(flex: 2),

                  // Logo: scale + fade pop
                  FadeTransition(
                    opacity: _logoFade,
                    child: ScaleTransition(
                      scale: _logoScale,
                      child: Column(
                        children: [
                          Container(
                            width: 110,
                            height: 110,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                colors: [Color(0xFF00C896), Color(0xFF7B2FBE)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.purple.withOpacity(0.55),
                                  blurRadius: 35,
                                  spreadRadius: 4,
                                ),
                              ],
                            ),
                            child: Center(
                              child: Image.asset(
                                  "images/nyx_expense.png",
                                width: 99,
                                height: 190,
                                color: const Color(0xFF00E5CC),
                              ),
                            ),
                            ),
                          const SizedBox(height: 22),

                          // Title wipe left → right
                          AnimatedBuilder(
                            animation: _titleWipe,
                            builder: (context, child) => ClipRect(
                              child: Align(
                                alignment: Alignment.center,
                                widthFactor: _titleWipe.value,
                                child: child,
                              ),
                            ),
                            child: Text(
                              'NYX EXPENSE',
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Subtitle fades in after wipe
                  FadeTransition(
                    opacity: _subtitleFade,
                    child: Text(
                      'Going cashless has never been this easier with the world\'s most leading\nexpense manager.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: AppTheme.textSecondary,
                        fontSize: 14,
                        height: 1.75,
                      ),
                    ),
                  ),

                  const Spacer(flex: 2),

                  // Buttons slide up
                  SlideTransition(
                    position: _btnSlide,
                    child: FadeTransition(
                      opacity: _btnFade,
                      child: Column(
                        children: [
                          ElevatedButton(
                            onPressed: () => Navigator.pushReplacementNamed(
                                context, '/login'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.purple,
                              foregroundColor: Colors.white,
                              minimumSize: const Size(double.infinity, 54),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              textStyle: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            child: const Text('Login'),
                          ),
                          const SizedBox(height: 14),
                          OutlinedButton(
                            onPressed: () => Navigator.pushReplacementNamed(
                                context, '/register'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              minimumSize: const Size(double.infinity, 54),
                              side: const BorderSide(
                                  color: AppTheme.purple, width: 1.5),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              textStyle: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            child: const Text('Register'),
                          ),
                          const SizedBox(height: 36),
                        ],
                      ),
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