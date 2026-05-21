import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class BackHeader extends StatelessWidget {
  final String title;

  const BackHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: () {
                context.pop();
              },
              child: Icon(
                Theme.of(context).platform == TargetPlatform.iOS
                    ? PhosphorIconsRegular.caretLeft
                    : PhosphorIconsRegular.arrowLeft,
              ),
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Center(
            child: Text(
              title,
              maxLines: 1,
              style: AppTextStyles.headingSemiBold(
                context,
              ).copyWith(fontStyle: FontStyle.italic),
            ),
          ),
        ),
        Expanded(flex: 1, child: Container()),
      ],
    );
  }
}
