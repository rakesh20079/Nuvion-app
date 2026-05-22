import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../utils/glass_style.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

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
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const SizedBox(height: 12),
                          
                          // Brand Section
                          Column(
                            children: [
                              // Elegant Floating Logo Container
                              Container(
                                width: 110,
                                height: 110,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.55),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.7),
                                    width: 1.5,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: GlassStyle.primaryGreen.withOpacity(0.1),
                                      offset: const Offset(0, 12),
                                      blurRadius: 24,
                                    ),
                                  ],
                                ),
                                child: ClipOval(
                                  child: Image.asset(
                                    'assets/images/app_icon.jpeg',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 28),
                              
                              // Brand Name / Headline
                              Text(
                                'Welcome to Nuvion',
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: GlassStyle.textColor,
                                      letterSpacing: 0.5,
                                    ),
                              ),
                              const SizedBox(height: 10),
                              
                              // Subtitle
                              const Text(
                                'India\'s Smartest AI Nutritionist 🇮🇳\nSign up to start your health journey',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: GlassStyle.textLightColor,
                                  fontSize: 15,
                                  height: 1.4,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          
                          const SizedBox(height: 36),
                          
                          // Login / Registration Frosted Card
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
                            decoration: GlassStyle.glassCardDecoration(
                              borderRadius: 32.0,
                              opacity: 0.65,
                            ),
                            child: Column(
                              children: [
                                const Text(
                                  'Choose a sign-in method',
                                  style: TextStyle(
                                    color: GlassStyle.textColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                
                                _SocialButton(
                                  icon: LucideIcons.chrome,
                                  label: 'Continue with Google',
                                  color: const Color(0xFFEA4335),
                                  onPressed: () => Navigator.pushReplacementNamed(context, '/setup'),
                                ),
                                const SizedBox(height: 16),
                                
                                _SocialButton(
                                  icon: LucideIcons.apple,
                                  label: 'Continue with Apple',
                                  color: Colors.black,
                                  onPressed: () => Navigator.pushReplacementNamed(context, '/setup'),
                                ),
                                const SizedBox(height: 16),
                                
                                _SocialButton(
                                  icon: LucideIcons.phone,
                                  label: 'Continue with Phone',
                                  color: GlassStyle.primaryGreen,
                                  onPressed: () => Navigator.pushReplacementNamed(context, '/setup'),
                                ),
                              ],
                            ),
                          ),
                          
                          const SizedBox(height: 36),
                          
                          // Footer Terms
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 24),
                            child: Text(
                              'By continuing, you agree to our Terms of Service and Privacy Policy.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: GlassStyle.textLightColor,
                                fontSize: 11,
                                height: 1.4,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          
                          const SizedBox(height: 8),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SocialButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onPressed;

  const _SocialButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onPressed,
  });

  @override
  State<_SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<_SocialButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onPressed,
      child: AnimatedScale(
        scale: _isPressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          height: 56,
          decoration: GlassStyle.socialButtonDecoration(
            borderRadius: 18.0,
            isPressed: _isPressed,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                widget.icon,
                size: 20,
                color: widget.color.withOpacity(0.95),
              ),
              const SizedBox(width: 12),
              Text(
                widget.label,
                style: const TextStyle(
                  color: GlassStyle.textColor,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
