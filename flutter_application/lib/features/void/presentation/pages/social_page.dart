import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../core/ui/card_background.dart';
import '../widgets/void_section_header.dart';

class SocialPage extends StatefulWidget {
  final ScrollController scrollController;

  const SocialPage({super.key, required this.scrollController});

  @override
  State<SocialPage> createState() => _SocialPageState();
}

class _SocialPageState extends State<SocialPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  final List<String> prompt = const [
    'Will I make new friends soon?',
    'What do people think of me?',
    'Should I trust them?',
    'How can I improve my social life?',
    'Am I being too distant?',
    'Who should I reconnect with?',
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          controller: widget.scrollController,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: IntrinsicHeight(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  VoidSectionHeader(
                    color1: 0xFFA78BFA,
                    color2: 0xFF7C3AED,
                    icon: Icons.dark_mode,
                    heading: 'Social Insights',
                    subHeading: 'Ask the cosmos about your social',
                  ),
                  const SizedBox(height: 16),
                  ..._buildAnimatedPrompts(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget promptCard(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: CardBackground(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Text(text, style: TextStyle(color: AppColors.textSecondary)),
        ),
      ),
    );
  }

  List<Widget> _buildAnimatedPrompts() {
    return List.generate(prompt.length, (index) {
      final animation = CurvedAnimation(
        parent: _controller,
        curve: Interval(index / prompt.length, 1.0, curve: Curves.easeOutCubic),
      );

      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, -0.6),
              end: Offset.zero,
            ).animate(animation),
            child: promptCard(prompt[index]),
          ),
        ),
      );
    });
  }
}
