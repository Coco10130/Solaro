import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/galaxy_background.dart';
import 'package:flutter_application/features/ask_the_stars/domain/entity/ask_the_stars_entity.dart';
import 'package:flutter_application/features/ask_the_stars/presentation/bloc/send_message/send_message_bloc.dart';
import 'package:flutter_application/features/ask_the_stars/presentation/bloc/send_message/send_message_event.dart';
import 'package:flutter_application/features/home/presentation/widgets/ask_the_stars.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../core/presentation/ui/back_header.dart';
import '../bloc/send_message/send_message_state.dart';

class AskTheStarsPage extends StatelessWidget {
  const AskTheStarsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SendMessageBloc>(),
      child: BlocConsumer<SendMessageBloc, SendMessageState>(
        listener: (context, state) {
          if (state.status == SendMessageStateStatus.failure) {
            log("SEND MESSAGE ERROR: ${state.errorMessage}");
          } else if (state.status == SendMessageStateStatus.success) {
            log("SEND MESSAGE SUCCESS: ${state.response}");
          }
        },
        builder: (context, state) {
          return Scaffold(
            body: GalaxyBackground(
              child: SafeArea(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [_buildBody(context, state)],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, SendMessageState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(
            top: 24,
            left: 16,
            right: 16,
            bottom: 12,
          ),
          child: BackHeader(title: ""),
        ),
        Expanded(
          child: CustomScrollView(
            reverse: true,
            slivers: [
              const SliverToBoxAdapter(child: SizedBox(height: 12)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child:
                      state.response?.insight == "" ||
                          state.response?.insight == null
                      ? SizedBox.shrink()
                      : Align(
                          alignment: Alignment.centerLeft,
                          child: _buildInsightCard(
                            context,
                            state.response?.insight ?? "",
                          ),
                        ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 16)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child:
                      state.response?.insight == "" ||
                          state.response?.insight == null
                      ? SizedBox.shrink()
                      : Align(
                          alignment: Alignment.centerRight,
                          child: _buildQuestionCard(
                            context,
                            state.response?.question ?? "",
                          ),
                        ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16),
                  child: _buildHeading(context),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 12)),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: 24,
            top: 12,
          ),
          child: AskTheStars(
            asInput: true,
            isLoading: state.status == SendMessageStateStatus.loading,
            onSubmit: (question) {
              context.read<SendMessageBloc>().add(
                AskEvent(
                  request: AskTheStarsEntity(
                    message: question,
                    timezone: "Asia/Manila",
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildHeading(BuildContext context) {
    return Column(
      children: [
        _buildIconContainer(context),
        const SizedBox(height: 16),
        Text(
          "Your Celestial Insight",
          style: AppTextStyles.headingSemiBold(
            context,
          ).copyWith(fontStyle: FontStyle.italic),
        ),
        const SizedBox(height: 2),
        Text(
          "Find clarity through cosmic insight",
          style: AppTextStyles.bodyRegular(
            context,
          ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
        ),
      ],
    );
  }

  Widget _buildIconContainer(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primary,
            isDark
                ? Colors.deepPurple.shade600
                : Colors.deepPurpleAccent.shade400,
          ],
          stops: const [0.3, 0.7],
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
        ),
        boxShadow: Theme.of(context).brightness == Brightness.light
            ? [
                BoxShadow(
                  color: Theme.of(
                    context,
                  ).colorScheme.primary.withValues(alpha: 0.3),
                  blurRadius: 12,
                  spreadRadius: 4,
                  offset: const Offset(0, 4),
                ),
              ]
            : [],
      ),
      child: Icon(
        PhosphorIcons.moonStars(PhosphorIconsStyle.fill),
        size: 28,
        color: isDark ? Colors.amber : Colors.amberAccent,
      ),
    );
  }

  Widget _buildInsightCard(BuildContext context, String insight) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.75,
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          boxShadow: Theme.of(context).brightness == Brightness.light
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Text(
          insight,
          style: AppTextStyles.bodyRegular(
            context,
          ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
        ),
      ),
    );
  }

  Widget _buildQuestionCard(BuildContext context, String question) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.75,
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(12),
          boxShadow: Theme.of(context).brightness == Brightness.light
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Text(
          question,
          textAlign: TextAlign.right,
          style: AppTextStyles.bodyRegular(
            context,
          ).copyWith(color: Colors.white),
        ),
      ),
    );
  }
}
