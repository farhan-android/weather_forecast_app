import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../utils/app_theme.dart';
import '../utils/weather_code_mapper.dart';

class WeatherDataStrip extends StatelessWidget {
  final WeatherModel weather;

  const WeatherDataStrip({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    final codeInfo = WeatherCodeMapper.getInfo(weather.weatherCode);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _DataItem(
            icon: Icons.water_drop_outlined,
            label: 'HUMIDITY',
            value: '${weather.humidity}%',
          ),
          _verticalDivider(),
          _DataItem(
            icon: Icons.air_rounded,
            label: 'WIND',
            value: '${weather.windSpeed.toStringAsFixed(1)} km/h',
          ),
          _verticalDivider(),
          _DataItem(
            icon: Icons.thermostat_outlined,
            label: 'CONDITION',
            value: codeInfo.description,
          ),
        ],
      ),
    );
  }

  Widget _verticalDivider() {
    return Container(height: 40, width: 1, color: AppColors.steelGray.withOpacity(0.2));
  }
}

class _DataItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DataItem({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.amberAccent, size: 22),
        const SizedBox(height: 8),
        Text(value, style: AppFonts.dataReadout()),
        const SizedBox(height: 2),
        Text(label, style: AppFonts.dataLabel()),
      ],
    );
  }
}