import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';
import 'package:flutter_application/core/presentation/ui/custom_input_field.dart';
import 'package:flutter_application/core/presentation/ui/header.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildBody();
  }

  Widget _buildBody() {
    return Background(
      type: BackgroundType.main,
      bottomSafeArea: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: _buildContents(),
      ),
    );
  }

  Widget _buildContents() {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        SliverToBoxAdapter(child: Header(title: 'Chat', isAddFriend: true)),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        SliverToBoxAdapter(
          child: CustomInputField(
            hintText: 'Search here',
            leftIcon: Icon(PhosphorIcons.magnifyingGlass()),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }
}
