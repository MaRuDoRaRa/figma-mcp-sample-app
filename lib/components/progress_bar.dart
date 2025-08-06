import 'package:flutter/material.dart';

class ProgressBar extends StatelessWidget {
  final int totalSteps;
  final int currentStep;
  final Color activeColor;
  final Color inactiveColor;
  final double height;
  final double spacing;
  final double borderRadius;

  const ProgressBar({
    super.key,
    required this.totalSteps,
    required this.currentStep,
    this.activeColor = const Color(0xFFF2FF53),
    this.inactiveColor = const Color(0xFF666666),
    this.height = 6,
    this.spacing = 7,
    this.borderRadius = 3,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(totalSteps, (index) {
        return Expanded(
          child: Container(
            height: height,
            margin: EdgeInsets.only(right: index < totalSteps - 1 ? spacing : 0),
            decoration: BoxDecoration(
              color: index < currentStep ? activeColor : inactiveColor,
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          ),
        );
      }),
    );
  }
} 