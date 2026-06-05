import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';

class ElementalBalanceCard extends StatelessWidget {
  final String element;
  final int percentages;

  const ElementalBalanceCard({
    super.key,
    required this.element,
    required this.percentages,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _buildIconCard(context),
          const SizedBox(height: 12),
          _buildProgressBar(context),
        ],
      ),
    );
  }

  Widget _buildIconCard(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: _getElementColor(element).shade400,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Icon(
              _getElementIcon(element),
              color: Colors.white,
              size: 16,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(element, style: AppTextStyles.bodySemiBold(context)),
        ),
        const SizedBox(width: 16),
        Text(
          '$percentages%',
          style: AppTextStyles.captionBold(
            context,
          ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
        ),
      ],
    );
  }

  Widget _buildProgressBar(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(500),
      child: Container(
        width: double.infinity,
        height: 6,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(500),
        ),
        alignment: Alignment.centerLeft,
        child: LayoutBuilder(
          builder: (context, constraints) {
            double percentage = percentages / 100;
            return Container(
              width: constraints.maxWidth * percentage,
              height: 6,
              decoration: BoxDecoration(
                color: _getElementColor(element).shade400,
                borderRadius: BorderRadius.circular(500),
              ),
            );
          },
        ),
      ),
    );
  }

  MaterialColor _getElementColor(String element) {
    switch (element.toLowerCase()) {
      case 'fire':
        return Colors.red;
      case 'water':
        return Colors.blue;
      case 'air':
        return Colors.grey;
      case 'earth':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  IconData _getElementIcon(String element) {
    switch (element.toLowerCase()) {
      case 'fire':
        return PhosphorIconsFill.fire;
      case 'water':
        return PhosphorIconsFill.drop;
      case 'air':
        return PhosphorIconsFill.wind;
      case 'earth':
        return PhosphorIconsFill.mountains;
      default:
        return Icons.help_outline;
    }
  }
}
