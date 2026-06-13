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
  List<Widget> _pages = [];
  int get _totalPages => _pages.length;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _initializePages();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _initializePages() async {
    final status = await Permission.notification.status;

    _pages = [
      FirstSlide(),
      SecondSlide(),
      ThirdSlide(),
      if (!status.isGranted) NotificationSlide(),
    ];

    setState(() {});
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
    if (_pages.isEmpty) {
      return const Center(child: CircularProgressIndicator.adaptive());
    }
    return PageView(
      controller: _pageController,
      physics: const BouncingScrollPhysics(),
      onPageChanged: (index) => setState(() => _currentPage = index),
      children: _pages,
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
    final bool hasNotificationPage = _pages.any(
      (page) => page is NotificationSlide,
    );

    return IntrinsicHeight(
      child: Row(
        children: [
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: isLast ? 0 : 1,
              child: isLast
                  ? const SizedBox.shrink()
                  : GestureDetector(
                      onTap: _skipToEnd,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Theme.of(context).dividerColor,
                          ),
                          borderRadius: BorderRadius.circular(500),
                        ),
                        child: Center(
                          child: Text(
                            isLast && hasNotificationPage
                                ? "Maybe Later"
                                : 'Skip',
                            style: AppTextStyles.bodyMedium(context),
                          ),
                        ),
                      ),
                    ),
            ),
          ),
          SizedBox(width: isLast ? 0 : 16),
          Expanded(
            child: AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: PrimaryButton(
                key: ValueKey(isLast),
                label: isLast && hasNotificationPage
                    ? 'Enable Notifications'
                    : isLast
                    ? 'Get Started'
                    : 'Continue',
                onTap: isLast
                    ? () async {
                        if (hasNotificationPage) {
                          await requestNotificationPermission();
                        }

                        if (context.mounted) {
                          context.go('/auth-layout');
                        }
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
