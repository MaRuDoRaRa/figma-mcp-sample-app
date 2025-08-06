import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;
  final double height;
  final TextAlign textAlign;

  const SectionTitle({
    super.key,
    required this.text,
    this.fontSize = 20,
    this.fontWeight = FontWeight.w600,
    this.color = const Color(0xFFF7F7F7),
    this.height = 1.2,
    this.textAlign = TextAlign.left,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontFamily: 'Inter',
        fontWeight: fontWeight,
        height: height,
      ),
      textAlign: textAlign,
    );
  }
} 