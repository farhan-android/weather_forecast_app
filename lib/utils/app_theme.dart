import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color deepSlate = Color(0xFF16202A);
  static const Color cloudWhite = Color(0xFFF7F9FC);
  static const Color steelGray = Color(0xFF7C8DA6);
  static const Color amberAccent = Color(0xFFF5A623);
}

class WeatherGradients {
  static List<Color> forCondition(String condition) {
    switch (condition.toLowerCase()) {
      case 'clear':
        return [const Color(0xFF4FACFE), const Color(0xFF00C6FB)];
      case 'clouds':
        return [const Color(0xFF757F9A), const Color(0xFFD7DDE8)];
      case 'rain':
      case 'drizzle':
      case 'thunderstorm':
        return [const Color(0xFF4B6CB7), const Color(0xFF182848)];
      case 'snow':
        return [const Color(0xFFE0EAFC), const Color(0xFFCFDEF3)];
      default:
        return [const Color(0xFF4FACFE), const Color(0xFF00C6FB)];
    }
  }
}

class AppFonts {
  static TextStyle heroTemp({Color color = Colors.white}) =>
      GoogleFonts.spaceGrotesk(fontSize: 72, fontWeight: FontWeight.w600, color: color);

  static TextStyle cityName({Color color = Colors.white}) =>
      GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w600, color: color);

  static TextStyle body({Color color = AppColors.deepSlate}) =>
      GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w400, color: color);

  static TextStyle dataReadout({Color color = AppColors.deepSlate}) =>
      GoogleFonts.jetBrainsMono(fontSize: 16, fontWeight: FontWeight.w600, color: color);

  static TextStyle dataLabel({Color color = AppColors.steelGray}) =>
      GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w500, color: color, letterSpacing: 0.5);
}