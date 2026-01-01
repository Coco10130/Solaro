import 'package:flutter/widgets.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/custom_container.dart';

class UserData extends StatelessWidget {
  final IconData icon;
  final String heading;
  final String data;
  
  const UserData({
    super.key,
    required this.icon,
    required this.heading,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomContainer(
          padding: 12,
          color: AppColors.surface,
          child: Center(child: Icon(icon, color: AppColors.primary)),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(heading, style: TextStyle(color: AppColors.textSecondary)),
              const SizedBox(height: 4),
              Text(
                data,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
