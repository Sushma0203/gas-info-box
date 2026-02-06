import 'package:flutter/material.dart';

class ColorModel {
  final Color lightModeColor;
  final Color darkModeColor;

  // Normal constructor
  ColorModel({
    required this.lightModeColor,
    required this.darkModeColor,
  });

  factory ColorModel.fromJson(Map<String, dynamic> json) {
    return ColorModel(
      lightModeColor: Color(json['lightModeColor'] ?? 0xFFFFFFFF),
      darkModeColor: Color(json['darkModeColor'] ?? 0xFF000000),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lightModeColor': lightModeColor.value,
      'darkModeColor': darkModeColor.value,
    };
  }

  ColorModel copyWith({
    Color? lightModeColor,
    Color? darkModeColor,
  }) {
    return ColorModel(
      lightModeColor: lightModeColor ?? this.lightModeColor,
      darkModeColor: darkModeColor ?? this.darkModeColor,
    );
  }
}
