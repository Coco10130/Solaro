import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class Header extends StatelessWidget {
  final String title;

  const Header({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    final report = location == '/report';
    final explore = location == '/explore';
    return Row(
      children: [
        report || explore
            ? SizedBox.shrink()
            : Expanded(
                child: Text(
                  'SOLARO',
                  style: AppTextStyles.captionBold.copyWith(
                    color: AppColors.textSecondary,
                    letterSpacing: 3,
                  ),
                ),
              ),
        Expanded(
          flex: 2,
          child: Text(
            title,
            textAlign: report || explore ? TextAlign.start : TextAlign.center,
            maxLines: 1,
            style: AppTextStyles.headingSemiBold.copyWith(
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              report
                  ? Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.secondaryBackground,
                      ),
                      child: Icon(
                        PhosphorIcons.shareNetwork(PhosphorIconsStyle.regular),
                        size: 16,
                      ),
                    )
                  : SizedBox.shrink(),

              explore
                  ? Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.secondaryBackground,
                      ),
                      child: Icon(
                        PhosphorIcons.bagSimple(PhosphorIconsStyle.regular),
                        size: 16,
                      ),
                    )
                  : SizedBox.shrink(),

              const SizedBox(width: 16),

              GestureDetector(
                onTap: () {
                  context.go('/profile');
                },
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.card,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.deepPurple.withValues(alpha: 0.12),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: Container(
                    height: 28,
                    width: 28,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.red,
                      image: DecorationImage(
                        image: NetworkImage(
                          "https://i.pinimg.com/736x/f4/0c/6f/f40c6f5fc070d90ee72eda4f797c6ad2.jpg",
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
