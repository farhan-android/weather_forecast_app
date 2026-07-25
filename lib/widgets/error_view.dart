import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class ErrorView extends StatelessWidget {
  final String message;

  const ErrorView({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 40),
        const Icon(Icons.cloud_off_rounded, size: 64, color: AppColors.steelGray),
        const SizedBox(height: 16),
        Text(
          message,
          textAlign: TextAlign.center,
          style: AppFonts.body(color: AppColors.steelGray),
        ),
      ],
    );
  }
}