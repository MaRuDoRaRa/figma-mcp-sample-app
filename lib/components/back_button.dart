import 'package:flutter/material.dart';

class CustomBackButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final double size;
  final Color borderColor;
  final Color iconColor;

  const CustomBackButton({
    super.key,
    this.onPressed,
    this.size = 28,
    this.borderColor = const Color(0xFF4D4D4D),
    this.iconColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(2222),
          border: Border.all(
            color: borderColor,
            width: 1,
          ),
        ),
        child: Center(
          child: Icon(
            Icons.arrow_back,
            color: iconColor,
            size: size * 0.57, // 16px for 28px container
          ),
        ),
      ),
    );
  }
} 