import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../gen/assets.gen.dart';
import '../bloc/transit/transit_state.dart';

class NotificationBanner extends StatelessWidget {
  final TransitState state;

  const NotificationBanner({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    switch (state.status) {
      case TransitStateStatus.loading:
        return _buildLoading(context);
      case TransitStateStatus.error:
        return _buildError(context);
      case TransitStateStatus.success:
        return _buildSuccess(context);
      default:
        return SizedBox.shrink();
    }
  }

  Widget _buildLoading(BuildContext context) {
    return Container();
  }

  Widget _buildError(BuildContext context) {
    return Container();
  }

  Widget _buildSuccess(BuildContext context) {
    final transits = state.transitEntity;

    if (transits == null || transits.isEmpty) {
      return const SizedBox.shrink();
    }
    // return Column(
    //   spacing: 16,
    //   children: transits
    //       .map((item) => _buildCard(context, item.aspect, item.description))
    //       .toList(),
    // );
    final item = transits.first;
    return _buildCard(context, item.aspect, item.description);
  }

  Widget _buildCard(BuildContext context, String aspect, String description) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(500),
          child: Image(
            image: Assets.images.transit.provider(),
            height: 32,
            width: 32,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              aspect.toUpperCase(),
              style: AppTextStyles.captionMedium(context),
            ),
            Text(description, style: AppTextStyles.bodyMedium(context)),
          ],
        ),
        const Spacer(),
        const SizedBox(width: 16),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            border: Border.all(color: Theme.of(context).dividerColor),
            borderRadius: BorderRadius.circular(500),
          ),
          child: Center(
            child: Icon(
              PhosphorIcons.caretDown(PhosphorIconsStyle.regular),
              size: 16,
            ),
          ),
        ),
      ],
    );
  }
}
