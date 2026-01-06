import 'package:flutter/material.dart';
import 'fonts.gen.dart';

class TextManager {
  TextManager._();

  // Headings
  static TextStyle get headingLarge =>
      const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, fontFamily: FontFamily.urbanist);

  static TextStyle get headingMedium =>
      const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, fontFamily: FontFamily.urbanist);

  static TextStyle get headingSmall =>
      const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: FontFamily.urbanist);

  // Body Text
  static TextStyle get bodyLarge =>
      const TextStyle(fontSize: 16, fontWeight: FontWeight.normal, fontFamily: FontFamily.urbanist);

  static TextStyle get bodyMedium =>
      const TextStyle(fontSize: 14, fontWeight: FontWeight.normal, fontFamily: FontFamily.urbanist);

  static TextStyle get bodySmall =>
      const TextStyle(fontSize: 12, fontWeight: FontWeight.normal, fontFamily: FontFamily.urbanist);

  // Labels
  static TextStyle get labelLarge =>
      const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, fontFamily: FontFamily.urbanist);

  static TextStyle get labelMedium =>
      const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, fontFamily: FontFamily.urbanist);

  static TextStyle get labelSmall =>
      const TextStyle(fontSize: 10, fontWeight: FontWeight.w500, fontFamily: FontFamily.urbanist);

  // Subtitle
  static TextStyle get subtitle => const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    fontFamily: FontFamily.urbanist,
    color: Colors.grey,
  );

  static TextStyle withColor(TextStyle style, Color color) {
    return style.copyWith(color: color);
  }

  static TextStyle withSize(TextStyle style, double fontSize) {
    return style.copyWith(fontSize: fontSize);
  }

  static TextStyle withWeight(TextStyle style, FontWeight fontWeight) {
    return style.copyWith(fontWeight: fontWeight);
  }
}
