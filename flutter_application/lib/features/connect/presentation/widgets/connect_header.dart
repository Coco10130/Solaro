import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_bloc.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_event.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/presentation/ui/back_button.dart';

class ConnectHeader extends StatelessWidget {
  final String header;
  final bool useConnectNav;

  const ConnectHeader({
    super.key,
    required this.header,
    this.useConnectNav = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Align(
            alignment: Alignment.centerLeft,
            child: useConnectNav
                ? BlocBuilder<ConnectNavigationBloc, ConnectNavigationState>(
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
                          context.read<ConnectNavigationBloc>().add(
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
