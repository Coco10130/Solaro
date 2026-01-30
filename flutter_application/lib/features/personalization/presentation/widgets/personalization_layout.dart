import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:flutter_application/features/personalization/presentation/pages/goals_page.dart';
import 'package:flutter_application/features/personalization/presentation/pages/user_info_page.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class PersonalizationLayout extends StatefulWidget {
  const PersonalizationLayout({super.key});

  @override
  State<PersonalizationLayout> createState() => _PersonalizationLayoutState();
}

class _PersonalizationLayoutState extends State<PersonalizationLayout> {
  final List<Widget> pages = const [
    UserInfoPage(),
    GoalsPage(),
  ];

  int currentIndex = 0;
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: _buildContents(context),
        ),
      ),
    );
  }

  Widget _buildContents(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 24),
        _buildNavigation(),
        const SizedBox(height: 24),
        Expanded(
          child: PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            onPageChanged: (index) {
              setState(() => currentIndex = index);
            },
            children: pages,
          ),
        ),
        PrimaryButton(
          label: currentIndex < pages.length - 1 ? "NEXT" : "FINISH",
          onTap: () {
            if (currentIndex < pages.length - 1) {
              setState(() => currentIndex++);
              _pageController.animateToPage(
                currentIndex,
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeInOut,
              );
            }
          },
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildNavigation() {
    return SizedBox(
      height: 24,
      child: Row(
        children: [
          Expanded(flex: 1, child: _buildBackButton()),
          Expanded(flex: 2, child: _buildProgressDot()),
          Expanded(flex: 1, child: Container()),
        ],
      ),
    );
  }

  Widget _buildBackButton() {
    return Align(
      alignment: Alignment.centerLeft,
      child: AnimatedScale(
        scale: currentIndex > 0 ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        child: AnimatedOpacity(
          opacity: currentIndex > 0 ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: GestureDetector(
            onTap: currentIndex > 0
                ? () {
                    setState(() {
                      currentIndex--;
                      _pageController.animateToPage(
                        currentIndex,
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                    });
                  }
                : null,
            child: Icon(PhosphorIconsRegular.caretLeft),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressDot() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        pages.length,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: currentIndex == index ? 7 : 6,
          height: currentIndex == index ? 7 : 6,
          decoration: BoxDecoration(
            color: currentIndex == index
                ? AppColors.primaryDefault
                : AppColors.primaryDefault.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}
