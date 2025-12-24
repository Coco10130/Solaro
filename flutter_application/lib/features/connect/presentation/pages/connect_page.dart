import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_gradients.dart';
import 'package:flutter_application/core/ui/background.dart';
import 'package:flutter_application/core/ui/primary_button.dart';
import 'package:flutter_application/features/connect/presentation/widgets/percentage_filter.dart';
import 'package:flutter_application/features/connect/presentation/widgets/person_details.dart';

import '../../../../core/ui/header.dart';

class ConnectPage extends StatelessWidget {
  const ConnectPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Background(
      type: BackgroundType.secondary,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 18),
        child: body(),
      ),
    );
  }

  Widget body() {
    return Column(
      children: [
        Header(title: 'Link', isNotification: true),
        const SizedBox(height: 24),
        Expanded(child: Center()),
        Expanded(child: Container()),
      ],
    );
  }
}
