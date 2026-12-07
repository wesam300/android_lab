import 'package:flutter/material.dart';

/// Fades + slides its [child] in, delayed by [index] * [step].
///
/// Used on the home cards so they appear one after the other instead of all
/// at once (a small, controlled amount of animation).
class StaggeredEntrance extends StatefulWidget {
  const StaggeredEntrance({
    super.key,
    required this.child,
    this.index = 0,
    this.step = const Duration(milliseconds: 70),
    this.duration = const Duration(milliseconds: 450),
  });

  final Widget child;
  final int index;
  final Duration step;
  final Duration duration;

  @override
  State<StaggeredEntrance> createState() => _StaggeredEntranceState();
}

class _StaggeredEntranceState extends State<StaggeredEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(widget.step * widget.index, () {
      if (mounted) _controller.forward();
    });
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
        final CurvedAnimation curve = CurvedAnimation(
          parent: _controller,
          curve: Curves.easeOutCubic,
        );
        return Opacity(
          opacity: curve.value,
          child: Transform.translate(
            offset: Offset(0, 26 * (1 - curve.value)),
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}
