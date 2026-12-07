import 'package:flutter/material.dart';

/// Generic titled card used by every lab section.
class SectionCard extends StatelessWidget {
  const SectionCard({
    super.key,
    required this.child,
    this.title,
    this.leading,
    this.trailing,
    this.padding = const EdgeInsets.all(16),
    this.backgroundColor,
  });

  final String? title;
  final Widget? leading;
  final Widget? trailing;
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final Widget? header;
    final Widget? gap;
    if (title != null) {
      header = Row(
        children: <Widget>[
          if (leading != null) ...<Widget>[
            leading!,
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Text(
              title!,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          ?trailing,
        ],
      );
      gap = const SizedBox(height: 14);
    } else if (leading != null || trailing != null) {
      header = Row(
        children: <Widget>[
          ?leading,
          const Spacer(),
          ?trailing,
        ],
      );
      gap = const SizedBox(height: 12);
    } else {
      header = null;
      gap = null;
    }

    return Card(
      color: backgroundColor,
      child: Padding(
        padding: padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            ?header,
            ?gap,
            child,
          ],
        ),
      ),
    );
  }
}

/// Small pill used for counts and status chips.
class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.label, this.icon, this.tone = 0});

  final String label;
  final IconData? icon;

  /// 0 = neutral, 1 = positive, 2 = warning, 3 = negative.
  final int tone;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final (Color bg, Color fg) = switch (tone) {
      1 => (colors.primaryContainer, colors.onPrimaryContainer),
      2 => (colors.tertiaryContainer, colors.onTertiaryContainer),
      3 => (colors.errorContainer, colors.onErrorContainer),
      _ => (colors.surfaceContainerHighest, colors.onSurfaceVariant),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (icon != null) ...<Widget>[
            Icon(icon, size: 15, color: fg),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                color: fg,
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
