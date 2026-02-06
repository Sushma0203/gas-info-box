import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';

class TypeWriterWidget extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  const TypeWriterWidget({
    super.key,
    required this.text,
    this.fontSize,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedTextKit(
      animatedTexts: [
        TypewriterAnimatedText(
          text,
          textStyle: TextStyle(
            fontSize: fontSize,
            fontWeight: fontWeight,
            color: Colors.white,
          ),
          speed: Duration(milliseconds: 100), // Typing speed
          cursor: '', // Remove blinking cursor
        ),
      ],
      totalRepeatCount: 1, // Runs only once
      isRepeatingAnimation: false,
      displayFullTextOnTap: true, // Ensures full text stays
      stopPauseOnTap: true, // Prevents restart on tap
    );
    ;
  }
}
