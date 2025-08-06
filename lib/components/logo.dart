import 'package:flutter/material.dart';

class Logo extends StatelessWidget {
  final double width;
  final double height;
  final Color backgroundColor;
  final Color textColor;
  final String text;
  final double fontSize;
  final FontWeight fontWeight;

  const Logo({
    super.key,
    this.width = 71,
    this.height = 32,
    this.backgroundColor = const Color(0xFFF2FF53),
    this.textColor = Colors.black,
    this.text = 'LOGO',
    this.fontSize = 12,
    this.fontWeight = FontWeight.bold,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: textColor,
            fontSize: fontSize,
            fontWeight: fontWeight,
          ),
        ),
      ),
    );
  }
} 