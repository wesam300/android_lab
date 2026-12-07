import 'package:flutter/material.dart';

/// One node of the data-flow strip drawn on Screen 1.
class FlowStep {
  const FlowStep({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

/// Simplified drawing of the data flow:
/// `Screen 1 --putExtra--> Screen 2 --pop(result)--> Screen 1`.
///
/// Android counterpart: the arrow diagram from the lab sheet that shows how
/// `startActivity` and `startActivityForResult` return a value.
class FlowDiagram extends StatelessWidget {
  const FlowDiagram({
    super.key,
    required this.title,
    required this.nodes,
    required this.arrowCaptions,
  });

  final String title;
  final List<FlowStep> nodes;

  /// One caption per arrow, i.e. `nodes.length - 1` entries.
  final List<String> arrowCaptions;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final List<Widget> children = <Widget>[];

    for (int i = 0; i < nodes.length; i++) {
      if (i > 0) {
        final String caption =
            i - 1 < arrowCaptions.length ? arrowCaptions[i - 1] : '';
        children.add(
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(Icons.east, color: colors.primary, size: 22),
                const SizedBox(height: 2),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 92),
                  child: Text(
                    caption,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10.5,
                      height: 1.2,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }
      children.add(
        _FlowNode(
          node: nodes[i],
          highlight: i == 0 || i == nodes.length - 1,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          title,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const ClampingScrollPhysics(),
          child: Row(mainAxisSize: MainAxisSize.min, children: children),
        ),
      ],
    );
  }
}

class _FlowNode extends StatelessWidget {
  const _FlowNode({required this.node, required this.highlight});

  final FlowStep node;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: highlight
            ? colors.primaryContainer
            : colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: highlight
              ? colors.primary.withValues(alpha: 0.4)
              : colors.outlineVariant,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(
            node.icon,
            size: 17,
            color: highlight ? colors.onPrimaryContainer : colors.onSurfaceVariant,
          ),
          const SizedBox(width: 8),
          Text(
            node.label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: highlight
                  ? colors.onPrimaryContainer
                  : colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
