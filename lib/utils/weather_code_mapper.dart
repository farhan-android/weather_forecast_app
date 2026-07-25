import 'package:flutter/material.dart';

class WeatherCodeInfo {
  final String description;
  final IconData icon;
  final String gradientCategory;

  WeatherCodeInfo({
    required this.description,
    required this.icon,
    required this.gradientCategory,
  });
}

class WeatherCodeMapper {
  static WeatherCodeInfo getInfo(int code) {
    if (code == 0) {
      return WeatherCodeInfo(
        description: 'Clear sky',
        icon: Icons.wb_sunny_rounded,
        gradientCategory: 'clear',
      );
    } else if (code >= 1 && code <= 3) {
      return WeatherCodeInfo(
        description: 'Partly cloudy',
        icon: Icons.wb_cloudy_rounded,
        gradientCategory: 'clouds',
      );
    } else if (code == 45 || code == 48) {
      return WeatherCodeInfo(
        description: 'Foggy',
        icon: Icons.cloud_rounded,
        gradientCategory: 'clouds',
      );
    } else if (code >= 51 && code <= 57) {
      return WeatherCodeInfo(
        description: 'Drizzle',
        icon: Icons.grain_rounded,
        gradientCategory: 'rain',
      );
    } else if (code >= 61 && code <= 67) {
      return WeatherCodeInfo(
        description: 'Rain',
        icon: Icons.water_drop_rounded,
        gradientCategory: 'rain',
      );
    } else if (code >= 71 && code <= 77) {
      return WeatherCodeInfo(
        description: 'Snow',
        icon: Icons.ac_unit_rounded,
        gradientCategory: 'snow',
      );
    } else if (code >= 80 && code <= 82) {
      return WeatherCodeInfo(
        description: 'Rain showers',
        icon: Icons.water_drop_rounded,
        gradientCategory: 'rain',
      );
    } else if (code >= 95 && code <= 99) {
      return WeatherCodeInfo(
        description: 'Thunderstorm',
        icon: Icons.thunderstorm_rounded,
        gradientCategory: 'rain',
      );
    } else {
      return WeatherCodeInfo(
        description: 'Unknown',
        icon: Icons.cloud_rounded,
        gradientCategory: 'clear',
      );
    }
  }
}