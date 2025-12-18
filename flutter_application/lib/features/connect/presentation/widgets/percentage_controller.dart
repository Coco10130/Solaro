import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_gradients.dart';

class PercentageController extends StatefulWidget {
  const PercentageController({super.key});

  @override
  State<PercentageController> createState() => _PercentageControllerState();
}

class _PercentageControllerState extends State<PercentageController> {
  double val = 0.0;

  @override
  Widget build(BuildContext context) {
    return SliderTheme(
      data: SliderThemeData(
        thumbColor: Colors.deepPurple,
        inactiveTrackColor: Colors.grey.shade900,
        trackHeight: 6,
        trackShape: GradientSliderTrackShape(),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                '0%',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              ShaderMask(
                shaderCallback: (bounds) =>
                    AppGradients.primary.createShader(bounds),
                child: Text(
                  '${(val * 100).round()}%',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
              Text(
                '100%',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          Slider(
            max: 1,
            min: 0,
            value: val,
            onChanged: (value) {
              setState(() {
                val = value;
              });
            },
          ),
        ],
      ),
    );
  }
}

// Custom SliderTrackShape with gradient
class GradientSliderTrackShape extends RoundedRectSliderTrackShape {
  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required TextDirection textDirection,
    required Offset thumbCenter,
    Offset? secondaryOffset,
    bool isDiscrete = false,
    bool isEnabled = false,
    double additionalActiveTrackHeight = 2, // Add this missing parameter
  }) {
    final Rect trackRect = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
      isEnabled: isEnabled,
      isDiscrete: isDiscrete,
    );

    final activeTrackRadius = Radius.circular(trackRect.height / 2);
    final inactiveTrackRadius = Radius.circular(trackRect.height / 2);

    // Paint inactive track
    final inactivePaint = Paint()
      ..color = sliderTheme.inactiveTrackColor ?? Colors.grey.shade900;

    context.canvas.drawRRect(
      RRect.fromLTRBAndCorners(
        trackRect.left,
        trackRect.top,
        trackRect.right,
        trackRect.bottom,
        topLeft: inactiveTrackRadius,
        bottomLeft: inactiveTrackRadius,
        topRight: inactiveTrackRadius,
        bottomRight: inactiveTrackRadius,
      ),
      inactivePaint,
    );

    // Paint active track with gradient
    final activeTrackRect = Rect.fromLTRB(
      trackRect.left,
      trackRect.top,
      thumbCenter.dx,
      trackRect.bottom,
    );

    final gradientPaint = Paint()
      ..shader = AppGradients.primary.createShader(activeTrackRect);

    context.canvas.drawRRect(
      RRect.fromLTRBAndCorners(
        activeTrackRect.left,
        activeTrackRect.top,
        activeTrackRect.right,
        activeTrackRect.bottom,
        topLeft: activeTrackRadius,
        bottomLeft: activeTrackRadius,
        topRight: activeTrackRadius,
        bottomRight: activeTrackRadius,
      ),
      gradientPaint,
    );
  }
}
