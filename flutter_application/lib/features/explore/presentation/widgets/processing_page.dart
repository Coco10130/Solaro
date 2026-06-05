import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../core/presentation/ui/loading/custom_loading_page.dart';
import '../../../../core/presentation/ui/success_sheet.dart';

class ProcessingPage extends StatefulWidget {
  const ProcessingPage({super.key});

  @override
  State<ProcessingPage> createState() => _ProcessingPageState();
}

class _ProcessingPageState extends State<ProcessingPage> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 5), () {
      if (!mounted) return;

      showModalBottomSheet(
        context: context,
        useRootNavigator: true,
        isScrollControlled: true,
        isDismissible: false,
        enableDrag: false,
        backgroundColor: Colors.transparent,
        barrierColor: Colors.black.withValues(alpha: 0.5),
        builder: (context) {
          return BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
            child: const SuccessSheet(
              label: "Purchase Successful",
              subLabel:
                  "Your 2026 Year Ahead Report has been unlocked and is now available in your account.",
            ),
          );
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: CustomLoadingPage(
          label: 'Reading the stars',
          subLabel: 'Aligning your celestial chart',
        ),
      ),
    );
  }
}
