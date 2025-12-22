import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PersonalizationFlowProvider extends StatelessWidget {
  final Widget child;
  final int totalPages;
  const PersonalizationFlowProvider({
    super.key,
    required this.child,
    required this.totalPages,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<PersonalizationBloc>(param1: totalPages),
      child: child,
    );
  }
}
