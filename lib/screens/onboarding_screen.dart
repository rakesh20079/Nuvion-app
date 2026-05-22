import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../utils/glass_style.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentSlide = 0;

  final List<Map<String, dynamic>> _slides = [
    {
      'icon': LucideIcons.camera,
      'title': 'Snap your Thali',
      'description': 'Take a photo of your meal and let AI recognize every dish on your plate.',
      'color': GlassStyle.secondaryIndigo,
    },
    {
      'icon': LucideIcons.mic,
      'title': 'Speak or Type your meal',
      'description': 'Log your food naturally in Hindi, English or your regional language.',
      'color': GlassStyle.primaryGreen,
    },
    {
      'icon': LucideIcons.sparkles,
      'title': 'Personalized Indian Nutrition AI',
      'description': 'Get insights tailored to your diet, festivals, and health goals.',
      'color': GlassStyle.accentTeal,
    },
  ];

  void _handleNext() {
    if (_currentSlide < _slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    } else {
      Navigator.pushReplacementNamed(context, '/signup');
    }
  }

  void _handlePrev() {
    if (_currentSlide > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Ambient Background Gradient
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: GlassStyle.ambientBackgroundDecoration(),
          ),

          // 2. Animated organic glowing blobs
          GlassStyle.buildAmbientBlobs(context),

          // 3. UI elements
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Column(
                children: [
                  // App Header
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.6),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white.withOpacity(0.8)),
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              'assets/images/app_icon.jpeg',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Nuvion AI',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: GlassStyle.textColor,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Carousel
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      onPageChanged: (index) {
                        setState(() {
                          _currentSlide = index;
                        });
                      },
                      itemCount: _slides.length,
                      itemBuilder: (context, index) {
                        final slide = _slides[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 24),
                          child: Center(
                            child: SingleChildScrollView(
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 40,
                                ),
                                decoration: GlassStyle.glassCardDecoration(opacity: 0.65),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // Animated Badge Container
                                    AnimatedContainer(
                                      duration: const Duration(milliseconds: 300),
                                      width: 120,
                                      height: 120,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.85),
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: slide['color'].withOpacity(0.35),
                                          width: 2.0,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: slide['color'].withOpacity(0.12),
                                            offset: const Offset(0, 12),
                                            blurRadius: 24,
                                          ),
                                        ],
                                      ),
                                      child: Icon(
                                        slide['icon'],
                                        size: 54,
                                        color: slide['color'],
                                      ),
                                    ),
                                    const SizedBox(height: 40),
                                    
                                    // Slide Title
                                    Text(
                                      slide['title'],
                                      textAlign: TextAlign.center,
                                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: GlassStyle.textColor,
                                            letterSpacing: 0.2,
                                          ),
                                    ),
                                    const SizedBox(height: 16),
                                    
                                    // Slide Description
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 8),
                                      child: Text(
                                        slide['description'],
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          color: GlassStyle.textLightColor,
                                          fontSize: 15,
                                          height: 1.5,
                                          fontWeight: FontWeight.w500,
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
                    ),
                  ),

                  // Progress Indicator
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _slides.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 7,
                        width: index == _currentSlide ? 28 : 7,
                        decoration: BoxDecoration(
                          gradient: index == _currentSlide
                              ? const LinearGradient(
                                  colors: [
                                    GlassStyle.primaryGreen,
                                    GlassStyle.secondaryIndigo,
                                  ],
                                )
                              : null,
                          color: index == _currentSlide
                              ? null
                              : GlassStyle.textColor.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Navigation Actions
                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            GlassStyle.primaryGreen,
                            GlassStyle.secondaryIndigo,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: GlassStyle.primaryGreen.withOpacity(0.25),
                            offset: const Offset(0, 8),
                            blurRadius: 20,
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: _handleNext,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          foregroundColor: Colors.white,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          elevation: 0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _currentSlide == _slides.length - 1
                                  ? 'Get Started'
                                  : 'Next',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(LucideIcons.chevronRight, size: 20),
                          ],
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 12),
                  
                  // Back option
                  SizedBox(
                    height: 36,
                    child: _currentSlide > 0
                        ? TextButton(
                            onPressed: _handlePrev,
                            style: TextButton.styleFrom(
                              foregroundColor: GlassStyle.textLightColor,
                            ),
                            child: const Text(
                              'Back',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          )
                        : const SizedBox.shrink(),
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
