import 'package:flutter/material.dart';
import 'package:super_fit/app/routes/route_names.dart';
import 'package:super_fit/app/theme/app_text_styles.dart';
import 'package:super_fit/core/utils/app_spacing.dart';
import 'package:super_fit/core/widgets/custom_text_field.dart';
import 'package:super_fit/core/widgets/primary_button.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Bienvenido de nuevo', style: AppTextStyles.heading2),
            AppSpacing.h8,
            const Text(
              'Ingresa tu correo electrónico o número de teléfono para iniciar sesión',
              style: AppTextStyles.caption,
            ),
            AppSpacing.h24,
            const CustomTextField(hintText: 'Correo Electrónico o Número de Teléfono'),
            AppSpacing.h16,
            const CustomTextField(hintText: 'Contraseña', obscureText: true),
            AppSpacing.h24,
            PrimaryButton(
              text: 'Iniciar Sesión',
              onPressed: () {
                Navigator.pushNamed(context, RouteNames.home);
              },
            ),
            AppSpacing.h16,
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, RouteNames.signUp);
              },
              child: const Text('Ir a registro'),
            ),
          ],
        ),
      ),
    );
  }
}