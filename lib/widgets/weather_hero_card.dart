import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../utils/app_theme.dart';
import '../utils/weather_code_mapper.dart';

class WeatherHeroCard extends StatelessWidget {
  final WeatherModel weather;

  const WeatherHeroCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    final codeInfo = WeatherCodeMapper.getInfo(weather.weatherCode);
    final gradientColors = WeatherGradients.forCondition(codeInfo.gradientCategory);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradientColors,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: gradientColors.last.withOpacity(0.35),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            weather.country.isNotEmpty ? '${weather.cityName}, ${weather.country}' : weather.cityName,
            style: AppFonts.cityName(),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            codeInfo.description,
            style: AppFonts.body(color: Colors.white.withOpacity(0.85)),
          ),
          const SizedBox(height: 20),
          Icon(codeInfo.icon, size: 100, color: Colors.white),
          const SizedBox(height: 8),
          Text(
            '${weather.temperature.round()}°',
            style: AppFonts.heroTemp(),
          ),
          const SizedBox(height: 4),
          Text(
            'Feels like ${weather.feelsLike.round()}°',
            style: AppFonts.body(color: Colors.white.withOpacity(0.85)),
          ),
        ],
      ),
    );
  }
}