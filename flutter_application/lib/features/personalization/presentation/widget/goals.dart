import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_gradients.dart';

class Goals extends StatefulWidget {
  final String emoji;
  final String text;
  const Goals({super.key, required this.emoji, required this.text});

  @override
  State<Goals> createState() => _GoalsState();
}

class _GoalsState extends State<Goals> {
  bool isClicked = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isClicked = !isClicked;
        });
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [Color(0x40E7E5FC), Colors.black.withValues(alpha: 0)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: TweenAnimationBuilder<double>(
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          tween: Tween<double>(begin: 0, end: isClicked ? 1 : 0),
          builder: (context, value, child) {
            return Container(
              margin: EdgeInsets.all(1),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: value > 0
                    ? LinearGradient(
                        colors: AppGradients.primary.colors
                            .map(
                              (color) =>
                                  Color.lerp(Colors.black87, color, value)!,
                            )
                            .toList(),
                        begin: AppGradients.primary.begin,
                        end: AppGradients.primary.end,
                      )
                    : null,
                color: value == 0 ? Colors.black87 : null,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(widget.emoji),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AnimatedDefaultTextStyle(
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      style: TextStyle(
                        color: isClicked
                            ? AppColors.textPrimary
                            : AppColors.textSecondary,
                        fontSize: 14,
                      ),
                      child: Text(widget.text, overflow: TextOverflow.ellipsis),
                    ),
                  ),
                  AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    height: 16,
                    width: 16,
                    decoration: BoxDecoration(
                      gradient: isClicked ? AppGradients.secondary : null,
                      borderRadius: BorderRadius.circular(4),
                      border: isClicked
                          ? null
                          : Border.all(color: Colors.white),
                    ),
                    child: Center(
                      child: AnimatedOpacity(
                        duration: Duration(milliseconds: 200),
                        opacity: isClicked ? 1.0 : 0.0,
                        child: Icon(
                          Icons.check_rounded,
                          size: 12,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
