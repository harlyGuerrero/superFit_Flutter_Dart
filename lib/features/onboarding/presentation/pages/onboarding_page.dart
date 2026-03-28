import 'package:flutter/material.dart';
import 'package:super_fit/app/routes/route_names.dart';
import 'package:super_fit/app/theme/app_colors.dart';
import 'package:super_fit/core/constants/asset_paths.dart';
import 'package:super_fit/core/utils/app_spacing.dart';
import 'package:super_fit/features/onboarding/presentation/widgets/onboarding_content.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<Map<String, String>> _pages = [
    {
      'image': AssetPaths.onboarding1,
      'title': 'Inicia tu camino de entrenamiento',
      'description':
          'Prepárate para transformar tu estilo de vida con la guía de expertos y una comunidad que te apoya en tus objetivos de fitness. ¡Empecemos este viaje juntos!',
    },
    {
      'image': AssetPaths.onboarding2,
      'title': 'Mantente inspirado, mantente activo',
      'description':
          'Recibe motivación diaria y sigue tu progreso. Con nosotros, cada entrenamiento te acerca a una versión más saludable y feliz de ti.',
    },
    {
      'image': AssetPaths.onboarding3,
      'title': '¡Vamos a que entres!',
      'description':
          'Continúa con tu método preferido y comienza tu experiencia fitness con un flujo moderno y sencillo.',
    },
  ];

  void _nextPage() {
    if (_currentIndex < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, RouteNames.signIn);
    }
  }

  Widget _buildIndicator(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.only(right: 6),
      height: 4,
      width: isActive ? 28 : 12,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : AppColors.border,
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLastPage = _currentIndex == _pages.length - 1;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _pages.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final page = _pages[index];
                    return OnboardingContent(
                      imagePath: page['image']!,
                      title: page['title']!,
                      description: page['description']!,
                    );
                  },
                ),
              ),
              AppSpacing.h20,
              Row(
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, RouteNames.signIn);
                    },
                    child: const Text('saltar'),
                  ),
                  const Spacer(),
                  Row(
                    children: List.generate(
                      _pages.length,
                      (index) => _buildIndicator(index == _currentIndex),
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: _nextPage,
                    child: Container(
                      width: 56,
                      height: 56,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isLastPage ? Icons.check : Icons.arrow_forward,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}