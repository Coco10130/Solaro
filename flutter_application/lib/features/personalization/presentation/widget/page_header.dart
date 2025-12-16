import 'package:flutter/material.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application/shared/widget/back_button.dart';
import 'package:go_router/go_router.dart';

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
                ? BlocBuilder<PersonalizationBloc, PersonalizationState>(
                    builder: (context, state) {
                      if (state.isFirstPage) {
                        return BackButtonWidget(
                          onPressed: () {
                            context.pop(); 
                          },
                        );
                      }
                      return BackButtonWidget(
                        onPressed: () {
                          context.read<PersonalizationBloc>().add(
                            PreviousPageRequestedEvent(),
                          );
                        },
                      );
                    },
                  )
                : BackButtonWidget(
                    onPressed: () {
                      context.pop();
                    },
                  ),
          ),
        ),
        Expanded(
          flex: 2,
          child: Center(
            child: Text(
              header,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        Expanded(child: Container()),
      ],
    );
  }
}
