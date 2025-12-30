import 'package:flutter_application/config/router/router_imports.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';
import 'package:flutter_application/features/auth/presentation/bloc/get_current_user_data/get_current_user_data_bloc.dart';
import 'package:flutter_application/features/auth/presentation/bloc/get_current_user_data/get_current_user_data_event.dart';
import 'package:flutter_application/features/auth/presentation/bloc/get_current_user_data/get_current_user_data_state.dart';
import 'package:flutter_application/features/profile/presentation/widgets/profile_header.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GetCurrentUserDataBloc, GetCurrentUserDataState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Background(
          type: BackgroundType.main,
          child: RefreshIndicator(
            onRefresh: () async {
              context.read<GetCurrentUserDataBloc>().add(GetCurrentUserEvent());
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: CustomScrollView(slivers: [ProfileHeader(state: state)]),
            ),
          ),
        );
      },
    );
  }
}
