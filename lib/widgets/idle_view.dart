import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class IdleView extends StatelessWidget {
  const IdleView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 50),
      child: Column(
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.amberAccent.withOpacity(0.1),
            ),
            child: const Icon(
              Icons.wb_cloudy_outlined,
              size: 48,
              color: AppColors.amberAccent,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Check the weather anywhere',
            style: AppFonts.cityName(color: AppColors.deepSlate).copyWith(fontSize: 17),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            'Search for a city above to get started',
            style: AppFonts.body(color: AppColors.steelGray),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}