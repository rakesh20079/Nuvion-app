import 'package:flutter/material.dart';
import 'dart:async';
import '../utils/glass_style.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    // Logo entrance animation (Scale & Fade)
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: Curves.easeOutBack,
      ),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: Curves.easeIn,
      ),
    );

    // Start animations
    _logoController.forward();

    // Redirect after splash complete
    Timer(const Duration(milliseconds: 2600), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/onboarding');
      }
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Ambient fluid background
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: GlassStyle.ambientBackgroundDecoration(),
          ),
          
          // 2. Animated organic glowing blobs in background
          GlassStyle.buildAmbientBlobs(context),

          // 3. Main content column
          SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                // Animated Logo Container
                ScaleTransition(
                  scale: _scaleAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: SizedBox(
                      height: 160,
                      width: 160,
                      child: ClipOval(
                        child: Image.asset(
                          'assets/images/app_icon.jpeg',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(height: 32),
                
                // Brand Name
                Text(
                  'Nuvion',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: GlassStyle.textColor,
                        letterSpacing: 0.8,
                      ),
                ),
                
                const SizedBox(height: 8),
                
                // Subtitle / Tagline
                Text(
                  'Your Bridge to Health',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: GlassStyle.primaryGreen,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                ),
                
                const SizedBox(height: 16),
                
                // Descriptive text
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40),
                  child: Text(
                    'Snap. Eat. Track — India\'s Smart Nutrition.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: GlassStyle.textLightColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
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
