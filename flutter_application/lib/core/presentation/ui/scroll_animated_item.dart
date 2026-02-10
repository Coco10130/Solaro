import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

enum ScrollAnimationType {
  fadeInUp,
  fadeInDown,
  fadeInLeft,
  fadeInRight,
  fadeIn,
  zoomIn,
  bounceInUp,
  slideInUp,
}

class ScrollAnimatedItem extends StatefulWidget {
  final String uniqueKey;
  final Widget child;
  final Duration duration;
  final double visibilityThreshold;
  final ScrollAnimationType animationType;

  const ScrollAnimatedItem({
    super.key,
    required this.uniqueKey,
    required this.child,
    this.duration = const Duration(milliseconds: 600),
    this.visibilityThreshold = 0.1,
    this.animationType = ScrollAnimationType.fadeInUp,
  });

  @override
  State<ScrollAnimatedItem> createState() => _ScrollAnimatedItemState();
}

class _ScrollAnimatedItemState extends State<ScrollAnimatedItem> {
  bool _hasAnimated = false;

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key(widget.uniqueKey),
      onVisibilityChanged: (visibilityInfo) {
        if (visibilityInfo.visibleFraction > widget.visibilityThreshold &&
            !_hasAnimated) {
          setState(() {
            _hasAnimated = true;
          });
        }
      },
      child: _hasAnimated
          ? _buildAnimation(widget.child)
          : Opacity(opacity: 0, child: widget.child),
    );
  }

  Widget _buildAnimation(Widget child) {
    switch (widget.animationType) {
      case ScrollAnimationType.fadeInUp:
        return FadeInUp(duration: widget.duration, child: child);
      case ScrollAnimationType.fadeInDown:
        return FadeInDown(duration: widget.duration, child: child);
      case ScrollAnimationType.fadeInLeft:
        return FadeInLeft(duration: widget.duration, child: child);
      case ScrollAnimationType.fadeInRight:
        return FadeInRight(duration: widget.duration, child: child);
      case ScrollAnimationType.fadeIn:
        return FadeIn(duration: widget.duration, child: child);
      case ScrollAnimationType.zoomIn:
        return ZoomIn(duration: widget.duration, child: child);
      case ScrollAnimationType.bounceInUp:
        return BounceInUp(duration: widget.duration, child: child);
      case ScrollAnimationType.slideInUp:
        return SlideInUp(duration: widget.duration, child: child);
    }
  }
}
