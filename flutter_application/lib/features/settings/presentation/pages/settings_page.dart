import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:flutter_application/features/auth/presentation/bloc/get_current_user_data/get_current_user_data_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/get_current_user_data/get_current_user_data_event.dart';
import 'package:flutter_application/features/auth/presentation/bloc/get_current_user_data/get_current_user_data_state.dart';
import 'package:flutter_application/features/settings/presentation/widgets/account_section.dart';
import 'package:flutter_application/features/settings/presentation/widgets/logout_modal.dart';
import 'package:flutter_application/features/settings/presentation/widgets/profile_header.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<GetCurrentUserDataBloc>()..add(GetCurrentUserEvent()),
      child: BlocBuilder<GetCurrentUserDataBloc, GetCurrentUserDataState>(
        buildWhen: (previous, current) {
          return previous.user != current.user;
        },
        builder: (context, state) {
          return _buildScaffold(context, state);
        },
      ),
    );
  }

  Widget _buildScaffold(BuildContext context, GetCurrentUserDataState state) {
    return Scaffold(
      body: Background(
        type: BackgroundType.main,
        child: _buildBody(context, state),
      ),
    );
  }

  Widget _buildBody(BuildContext context, GetCurrentUserDataState state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: Header(
              title: 'Settings',
              showBackButton: true,
              fontSize: 16,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ProfileHeader(state: state),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: InkWell(
              onTap: () => showLogoutSheet(context),
              child: AccountSection(),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  void showLogoutSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return LogoutModal();
      },
    );
  }
}
