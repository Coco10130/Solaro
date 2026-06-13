import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:flutter_application/features/auth/presentation/widgets/first_slide.dart';
import 'package:flutter_application/features/auth/presentation/widgets/second_slide.dart';
import 'package:flutter_application/features/auth/presentation/widgets/third_slide.dart';
import 'package:go_router/go_router.dart';

import 'package:permission_handler/permission_handler.dart';
import '../widgets/cosmic_background.dart';
import '../widgets/notification_slide.dart';

class OnboardingLayout extends StatefulWidget {
  const OnboardingLayout({super.key});

  @override
  State<OnboardingLayout> createState() => _OnboardingLayoutState();
}

class _OnboardingLayoutState extends State<OnboardingLayout>
    with TickerProviderStateMixin {
  int _currentPage = 0;
  final int _totalPages = 4;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _skipToEnd() {
    _pageController.animateToPage(
      _totalPages - 1,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
    );
  }

  Future<void> requestNotificationPermission() async {
    final status = await Permission.notification.status;

    debugPrint("CURRENT STATUS: $status");

    final result = await Permission.notification.request();

    debugPrint("AFTER REQUEST: $result");
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        if (_currentPage > 0) {
          _pageController.previousPage(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOutCubic,
          );
        }
      },
      child: Scaffold(
        body: CosmicBackground(
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildPageContent()),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    children: [
                      _buildSlider(),
                      const SizedBox(height: 24),
                      _buildButtons(context),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPageContent() {
    return PageView(
      controller: _pageController,
      physics: const BouncingScrollPhysics(),
      onPageChanged: (index) => setState(() => _currentPage = index),
      children: [
        FirstSlide(),
        SecondSlide(),
        ThirdSlide(),
        NotificationSlide(),
      ],
    );
  }

  Widget _buildSlider() {
    return Row(
      children: List.generate(_totalPages, (index) {
        final bool isActive = index == _currentPage;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOutCubic,
          margin: const EdgeInsets.symmetric(horizontal: 2),
          width: isActive ? 24 : 6,
          height: 6,
          decoration: BoxDecoration(
            color: isActive
                ? Theme.of(context).colorScheme.primary
                : Theme.of(
                    context,
                  ).colorScheme.onPrimary.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }

  Widget _buildButtons(BuildContext context) {
    final bool isLast = _currentPage == _totalPages - 1;

    return IntrinsicHeight(
      child: Row(
        children: [
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: 1,
              child: GestureDetector(
                onTap: _skipToEnd,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Theme.of(context).dividerColor),
                    borderRadius: BorderRadius.circular(500),
                  ),
                  child: Center(
                    child: Text(
                      isLast ? 'Maybe Later' : 'Skip',
                      style: AppTextStyles.bodyMedium(context),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: PrimaryButton(
                key: ValueKey(isLast),
                label: isLast ? 'Enable Notifications' : 'Continue',
                onTap: isLast
                    ? () async {
                        await requestNotificationPermission();
                        if (context.mounted) context.go('/auth-layout');
                      }
                    : _nextPage,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
