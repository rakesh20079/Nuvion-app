import 'package:flutter/material.dart';

class NeumorphicStyle {
  static const Color bgColor = Color(0xFFE0E5EC);
  static const Color lightShadowColor = Colors.white;
  static const Color darkShadowColor = Color(0xFFA3B1C6);
  
  static BoxDecoration containerDecoration({
    double borderRadius = 24.0,
    bool isPressed = false,
  }) {
    return BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(borderRadius),
      boxShadow: isPressed 
        ? [
            const BoxShadow(
              color: darkShadowColor,
              offset: Offset(4, 4),
              blurRadius: 8,
              spreadRadius: 1,
            ),
            const BoxShadow(
              color: lightShadowColor,
              offset: Offset(-4, -4),
              blurRadius: 8,
              spreadRadius: 1,
            ),
          ]
        : [
            const BoxShadow(
              color: darkShadowColor,
              offset: Offset(8, 8),
              blurRadius: 16,
              spreadRadius: 1,
            ),
            const BoxShadow(
              color: lightShadowColor,
              offset: Offset(-8, -8),
              blurRadius: 16,
              spreadRadius: 1,
            ),
          ],
    );
  }

  static BoxDecoration innerDecoration({
    double borderRadius = 24.0,
  }) {
    return BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(color: darkShadowColor.withOpacity(0.5), width: 1),
    );
  }
}
