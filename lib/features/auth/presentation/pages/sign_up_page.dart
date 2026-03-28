import 'package:flutter/material.dart';
import 'package:super_fit/app/theme/app_text_styles.dart';
import 'package:super_fit/core/utils/app_spacing.dart';
import 'package:super_fit/core/widgets/custom_text_field.dart';
import 'package:super_fit/core/widgets/primary_button.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Únete a Nosotros!', style: AppTextStyles.heading2),
            AppSpacing.h24,
            const CustomTextField(hintText: 'Nombre Completo'),
            AppSpacing.h16,
            const CustomTextField(hintText: 'Correo Electrónico o Número de Teléfono'),
            AppSpacing.h16,
            const CustomTextField(hintText: 'Contraseña', obscureText: true),
            AppSpacing.h16,
            const CustomTextField(
              hintText: 'Confirmar Contraseña',
              obscureText: true,
            ),
            AppSpacing.h24,
            PrimaryButton(
              text: 'Registrarme',
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}