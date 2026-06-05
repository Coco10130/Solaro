import 'package:flutter/material.dart';

import '../../../../core/presentation/ui/loading/custom_loading_page.dart';

class ProcessingPage extends StatelessWidget {
  const ProcessingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: CustomLoadingPage(
                label: 'Reading the stars',
                subLabel: 'Aligning your celestial chart',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
