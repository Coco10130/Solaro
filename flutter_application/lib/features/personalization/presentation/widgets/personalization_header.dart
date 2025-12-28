import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/presentation/ui/back_button.dart';
import '../bloc/navigation/navigation_bloc.dart';
import '../bloc/navigation/navigation_event.dart';
import '../bloc/navigation/navigation_state.dart';

class PageHeader extends StatelessWidget {
  final String header;
  final bool usePersonalizationNav;

  const PageHeader({
    super.key,
    required this.header,
    this.usePersonalizationNav = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Align(
            alignment: Alignment.centerLeft,
            child: usePersonalizationNav
                ? BlocBuilder<NavigationBloc, NavigationState>(
                    builder: (context, state) {
                      if (state.isFirstPage) {
                        return BackButtonWidget(
                          onTap: () {
                            context.pop();
                          },
                        );
                      }
                      return BackButtonWidget(
                        onTap: () {
                          context.read<NavigationBloc>().add(
                            PreviousPageRequestedEvent(),
                          );
                        },
                      );
                    },
                  )
                : BackButtonWidget(
                    onTap: () {
                      context.pop();
                    },
                  ),
          ),
        ),
        Expanded(
          flex: 2,
          child: Center(
            child: Text(header, style: AppTextStyles.bodyLargeBold),
          ),
        ),
        Expanded(child: Container()),
      ],
    );
  }
}
