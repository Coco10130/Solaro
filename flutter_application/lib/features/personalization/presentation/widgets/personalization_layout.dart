import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/place/place_bloc.dart';
import 'package:flutter_application/features/personalization/presentation/pages/goals_page.dart';
import 'package:flutter_application/features/personalization/presentation/pages/user_info_page.dart';
import 'package:flutter_application/features/personalization/presentation/widgets/personalization_layout_body.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/place/place_state.dart';

class PersonalizationLayout extends StatelessWidget {
  const PersonalizationLayout({super.key});

  final List<Widget> pages = const [UserInfoPage(), GoalsPage()];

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
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: PersonalizationLayoutBody(pages: pages),
              ),
            ),
          );
        },
      ),
    );
  }
}
