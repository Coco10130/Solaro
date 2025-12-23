import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../core/ui/card_background.dart';
import '../widgets/void_section_header.dart';

class WorkPage extends StatefulWidget {
  final ScrollController scrollController;

  const WorkPage({super.key, required this.scrollController});

  @override
  State<WorkPage> createState() => _WorkPageState();
}

class _WorkPageState extends State<WorkPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  final List<String> prompt = const [
    'Is a career change coming?',
    'Will my project succeed?',
    'Should I take this opportunity?',
    "What's blocking my success?",
    'Am I on the right career path?',
    'When will I get recognized?',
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
                    color1: 0xFF22D3EE,
                    color2: 0xFF2563EB,
                    icon: Icons.bolt,
                    heading: 'Work Insights',
                    subHeading: 'Ask the cosmos about your work',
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
