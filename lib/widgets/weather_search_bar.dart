import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class WeatherSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onSubmitted;

  const WeatherSearchBar({
    super.key,
    required this.controller,
    required this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        onSubmitted: onSubmitted,
        textInputAction: TextInputAction.search,
        style: AppFonts.body(color: AppColors.deepSlate),
        decoration: InputDecoration(
          hintText: 'Search for a city...',
          hintStyle: AppFonts.body(color: AppColors.steelGray),
          prefixIcon: const Icon(Icons.search_rounded, color: AppColors.steelGray),
          suffixIcon: IconButton(
            icon: const Icon(Icons.arrow_forward_rounded, color: AppColors.amberAccent),
            onPressed: () => onSubmitted(controller.text),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        ),
      ),
    );
  }
}