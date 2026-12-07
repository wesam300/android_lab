import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Horizontally shakes its [child] whenever [trigger] changes.
///
/// Used to give feedback for a wrong password instead of a red banner only
/// (the assignment asks for a "shake animation").
class ShakeWidget extends StatefulWidget {
  const ShakeWidget({
    super.key,
    required this.child,
    required this.trigger,
    this.amplitude = 14,
    this.intensity = 6,
    this.duration = const Duration(milliseconds: 420),
  });

  final Widget child;

  /// Increment this value to start a new shake.
  final int trigger;

  final double amplitude;
  final int intensity;
  final Duration duration;

  @override
  State<ShakeWidget> createState() => _ShakeWidgetState();
}

class _ShakeWidgetState extends State<ShakeWidget> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );

  @override
  void didUpdateWidget(ShakeWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.trigger != widget.trigger) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? child) {
        final double progress = _controller.value;
        // Damped sine wave: big at the start, zero at the end.
        final double offset =
            math.sin(progress * math.pi * widget.intensity) *
            widget.amplitude *
            (1 - progress);
        return Transform.translate(offset: Offset(offset, 0), child: child);
      },
      child: widget.child,
    );
  }
}
