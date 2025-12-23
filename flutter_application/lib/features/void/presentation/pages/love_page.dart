import 'package:flutter/material.dart';
import 'package:flutter_application/features/void/presentation/widgets/void_section_header.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../core/ui/card_background.dart';

class LovePage extends StatefulWidget {
  final ScrollController scrollController;

  const LovePage({super.key, required this.scrollController});

  @override
  State<LovePage> createState() => _LovePageState();
}

class _LovePageState extends State<LovePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  final List<String> prompt = const [
    'What does true love feel like?',
    'Do i have a secret admirer?',
    'Why do i keep dreaming about them?',
    'Are we dating?',
    'Who am I really looking for?',
    'Am I good at flirting?',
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
                    color1: 0xFFFB7185,
                    color2: 0xFFDB2777,
                    icon: Icons.favorite,
                    heading: 'Love Insights',
                    subHeading: 'Ask the cosmos about your love',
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
