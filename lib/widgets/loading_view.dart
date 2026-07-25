import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 60),
        const CircularProgressIndicator(color: AppColors.amberAccent),
        const SizedBox(height: 16),
        Text('Fetching weather...', style: AppFonts.body(color: AppColors.steelGray)),
      ],
    );
  }
}