import 'package:flutter/material.dart';

/// Row of buttons that turns into a vertical stack on narrow phones.
///
/// Android counterpart: a `LinearLayout` whose `orientation` is chosen for the
/// current screen width (horizontal on tablets, vertical on small devices) so
/// long localized labels never overflow.
class ActionButtons extends StatelessWidget {
  const ActionButtons({
    super.key,
    required this.children,
    this.breakpoint = 400,
    this.spacing = 8,
  });

  final List<Widget> children;
  final double breakpoint;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (constraints.maxWidth >= breakpoint) {
          return Row(
            children: <Widget>[
              for (int i = 0; i < children.length; i++) ...<Widget>[
                if (i > 0) SizedBox(width: spacing),
                Expanded(child: children[i]),
              ],
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            for (int i = 0; i < children.length; i++) ...<Widget>[
              if (i > 0) SizedBox(height: spacing),
              children[i],
            ],
          ],
        );
      },
    );
  }
}
