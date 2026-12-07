import 'package:flutter/material.dart';

/// One "Android concept -> Flutter counterpart" pair.
class ConceptEntry {
  const ConceptEntry({required this.title, required this.description});

  final String title;
  final String description;
}

/// Collapsible card that explains how an Android construct maps to Flutter.
///
/// Android counterpart: a section of the lab sheet labelled
/// "Concept mapping", shown inside the Fragment screen.
class ConceptCard extends StatelessWidget {
  const ConceptCard({super.key, required this.title, required this.entries});

  final String title;
  final List<ConceptEntry> entries;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;

    return Card(
      color: colors.secondaryContainer.withValues(alpha: 0.55),
      child: ExpansionTile(
        shape: const Border(),
        collapsedShape: const Border(),
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        leading: Icon(Icons.account_tree_outlined, color: colors.onSecondaryContainer),
        title: Text(
          title,
          style: TextStyle(
            color: colors.onSecondaryContainer,
            fontWeight: FontWeight.w700,
          ),
        ),
        children: <Widget>[
          for (final ConceptEntry entry in entries)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    entry.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: colors.onSecondaryContainer,
                      fontSize: 14.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    entry.description,
                    style: TextStyle(
                      color: colors.onSecondaryContainer.withValues(alpha: 0.85),
                      height: 1.45,
                      fontSize: 13.5,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}