import 'package:flutter/material.dart';
import 'package:flutter_application/shared/widget/back_button.dart';
import 'package:go_router/go_router.dart';

class PageHeader extends StatelessWidget {
  final String header;
  const PageHeader({super.key, required this.header});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Align(
            alignment: Alignment.centerLeft,
            child: BackButtonWidget(
              onPressed: () {
                context.pop();
              },
            ),
          ),
        ),
        Expanded(
          child: Center(
            child: Text(
              header,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        Expanded(child: Container()),
      ],
    );
  }
}
