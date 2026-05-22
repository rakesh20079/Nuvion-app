import 'dart:ui';
import 'package:flutter/material.dart';

class GlassStyle {
  // Vibrant, harmonious palette
  static const Color primaryGreen = Color(0xFF10B981); // Premium Emerald Green
  static const Color secondaryIndigo = Color(0xFF6366F1); // Modern Indigo
  static const Color accentTeal = Color(0xFF0D9488); // Deep Teal
  static const Color textColor = Color(0xFF1E293B); // Slate-800 for readability
  static const Color textLightColor = Color(0xFF64748B); // Slate-500 for captions

  // 1. Sleek Pastel Ambient Gradient Background
  static BoxDecoration ambientBackgroundDecoration() {
    return const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFF1F5F9), // Slate 50
          Color(0xFFE6FFFA), // Soft Mint/Green tint
          Color(0xFFEEF2FF), // Soft Indigo tint
        ],
        stops: [0.0, 0.5, 1.0],
      ),
    );
  }

  // 2. Beautiful Glassmorphic Card Container Decoration
  static BoxDecoration glassCardDecoration({
    double borderRadius = 28.0,
    double opacity = 0.55,
  }) {
    return BoxDecoration(
      color: Colors.white.withOpacity(opacity),
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(
        color: Colors.white.withOpacity(0.6),
        width: 1.5,
      ),
      boxShadow: [
        BoxShadow(
          color: const Color(0xFF6366F1).withOpacity(0.04),
          offset: const Offset(0, 12),
          blurRadius: 32,
          spreadRadius: -4,
        ),
        BoxShadow(
          color: Colors.black.withOpacity(0.02),
          offset: const Offset(0, 4),
          blurRadius: 12,
          spreadRadius: -2,
        ),
      ],
    );
  }

  // 3. Ambient Glowing Blobs to place inside the background Stack
  static Widget buildAmbientBlobs(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Stack(
      children: [
        // Top Right Emerald Glow
        Positioned(
          top: -100,
          right: -80,
          child: Container(
            width: width * 0.8,
            height: width * 0.8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: primaryGreen.withOpacity(0.12),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
              child: Container(color: Colors.transparent),
            ),
          ),
        ),
        // Middle Left Indigo Glow
        Positioned(
          bottom: 100,
          left: -120,
          child: Container(
            width: width * 0.9,
            height: width * 0.9,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: secondaryIndigo.withOpacity(0.08),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 90, sigmaY: 90),
              child: Container(color: Colors.transparent),
            ),
          ),
        ),
      ],
    );
  }

  // 4. Custom Glowing Social Buttons
  static BoxDecoration socialButtonDecoration({
    double borderRadius = 20.0,
    required bool isPressed,
  }) {
    return BoxDecoration(
      color: isPressed ? Colors.white.withOpacity(0.9) : Colors.white.withOpacity(0.7),
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(
        color: isPressed 
            ? primaryGreen.withOpacity(0.4) 
            : Colors.white.withOpacity(0.8),
        width: 1.5,
      ),
      boxShadow: [
        BoxShadow(
          color: isPressed 
              ? primaryGreen.withOpacity(0.08) 
              : const Color(0xFF6366F1).withOpacity(0.03),
          offset: const Offset(0, 8),
          blurRadius: 16,
        ),
      ],
    );
  }
}
