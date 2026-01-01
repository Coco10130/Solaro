import 'package:flutter/widgets.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';

class SectionBackground extends StatelessWidget {
  final Widget child;

  const SectionBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: CardBackground(
        stroke: false,
        child: Padding(padding: const EdgeInsets.all(16), child: child),
      ),
    );
  }
}
