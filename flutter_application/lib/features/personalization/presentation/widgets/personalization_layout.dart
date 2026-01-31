import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:flutter_application/features/personalization/domain/entity/user_details_entity.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_event.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_state.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/place/place_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/pages/goals_page.dart';
import 'package:flutter_application/features/personalization/presentation/pages/user_info_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../bloc/place/place_state.dart';
import 'personalization_validator.dart';

class PersonalizationLayout extends StatefulWidget {
  const PersonalizationLayout({super.key});

  @override
  State<PersonalizationLayout> createState() => _PersonalizationLayoutState();
}

class _PersonalizationLayoutState extends State<PersonalizationLayout> {
  final List<Widget> pages = const [UserInfoPage(), GoalsPage()];

  int currentIndex = 0;
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<PlaceBloc>()),
        BlocProvider(create: (context) => getIt<PersonalizationBloc>()),
      ],
      child: BlocConsumer<PlaceBloc, PlaceState>(
        listener: (context, placeState) {},
        builder: (context, placeState) {
          return Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _buildContents(context),
              ),
            ),
          );
        },
      ),
    );
  }

  ValidationResult _validateCurrentPage(PersonalizationState state) {
    if (currentIndex == 0) {
      return PersonalizationValidator.validateUserInfo(state);
    } else if (currentIndex == 1) {
      return PersonalizationValidator.validateGoals(state);
    }
    return ValidationResult.success();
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
        BlocBuilder<PersonalizationBloc, PersonalizationState>(
          builder: (context, state) {
            return PrimaryButton(
              label: currentIndex < pages.length - 1 ? "NEXT" : "FINISH",
              onTap: () {
                // Validate current page
                final validationResult = _validateCurrentPage(state);

                if (!validationResult.isValid) {
                  PersonalizationValidator.showValidationError(
                    context,
                    validationResult.errorMessage!,
                  );
                  return;
                }

                if (currentIndex < pages.length - 1) {
                  // Move to next page
                  setState(() => currentIndex++);
                  _pageController.animateToPage(
                    currentIndex,
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                  );
                } else {
                  // Final validation before submission
                  final finalValidation = PersonalizationValidator.validateAll(
                    state,
                  );

                  if (!finalValidation.isValid) {
                    PersonalizationValidator.showValidationError(
                      context,
                      finalValidation.errorMessage!,
                    );
                    return;
                  }

                  // All validation passed
                  context.read<PersonalizationBloc>().add(ShowUserData());

                  final userDetails = UserDetailsEntity.fromState(state);

                  context.push('/create-user-details', extra: userDetails);
                }
              },
            );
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
