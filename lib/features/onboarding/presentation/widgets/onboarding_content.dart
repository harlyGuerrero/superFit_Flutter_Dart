import 'package:flutter/material.dart';
import 'package:super_fit/app/theme/app_text_styles.dart';
import 'package:super_fit/core/utils/app_spacing.dart';

class OnboardingContent extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;

  const OnboardingContent({
    super.key,
    required this.imagePath,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 6,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              imagePath,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ),
        AppSpacing.h24,
        Text(
          title,
          style: AppTextStyles.heading2,
        ),
        AppSpacing.h12,
        Text(
          description,
          style: AppTextStyles.caption,
        ),
      ],
    );
  }
}