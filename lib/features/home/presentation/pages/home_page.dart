import 'package:flutter/material.dart';
import 'package:super_fit/app/theme/app_text_styles.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'Bienvenido a Super Fit',
          style: AppTextStyles.heading2,
        ),
      ),
    );
  }
}