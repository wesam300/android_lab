import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/context_extensions.dart';
import '../../core/widgets/section_card.dart';
import '../../core/widgets/staggered_entrance.dart';
import 'lab_info.dart';

/// Home screen - the launcher that replaces Android's launcher activity.
///
/// It shows one big card per lab; tapping a card pushes the lab route
/// (the Flutter counterpart of `startActivity(...)`).
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<LabInfo> labs = LabInfo.all(context.l10n);
    final Set<String> visited = ref.watch(visitedLabsProvider);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final int columns = switch (constraints.maxWidth) {
              >= 1040 => 3,
              >= 680 => 2,
              _ => 1,
            };
            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              children: <Widget>[
                _HomeHeader(columns: columns),
                const SizedBox(height: 24),
                for (int i = 0; i < labs.length; i += columns)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    // IntrinsicHeight gives the row a bounded height so the
                    // cards can stretch to an equal height inside the list.
                    child: IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          for (int j = i;
                              j < i + columns && j < labs.length;
                              j++)
                            Expanded(
                              child: StaggeredEntrance(
                                index: j,
                                child: _LabCard(
                                  lab: labs[j],
                                  done: visited.contains(labs[j].id),
                                  onTap: () {
                                    ref
                                        .read(visitedLabsProvider.notifier)
                                        .mark(labs[j].id);
                                    context.push(labs[j].route);
                                  },
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 4),
                Center(
                  child: Text(
                    context.l10n.appTagline,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({required this.columns});

  final int columns;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final bool compact = columns >= 3;

    return Container(
      padding: EdgeInsets.fromLTRB(20, compact ? 18 : 26, 12, compact ? 20 : 30),
      decoration: BoxDecoration(
        gradient: appGradient(colors.primary, colors.tertiary),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(Icons.widgets_outlined, color: Colors.white, size: 30),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  context.l10n.appTitle,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  context.l10n.homeSubtitle,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 13.5,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          Semantics(
            button: true,
            label: context.l10n.settingsTitle,
            child: IconButton(
              onPressed: () => context.push(Routes.settings),
              icon: const Icon(Icons.settings_outlined, color: Colors.white),
              tooltip: context.l10n.settingsTitle,
              iconSize: 26,
              constraints: const BoxConstraints(
                minWidth: AppConstants.minTouchTarget,
                minHeight: AppConstants.minTouchTarget,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LabCard extends StatelessWidget {
  const _LabCard({required this.lab, required this.done, required this.onTap});

  final LabInfo lab;
  final bool done;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: appGradient(lab.colors[0], lab.colors[1]),
        borderRadius: BorderRadius.circular(24),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: lab.colors[0].withValues(alpha: 0.32),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Hero(
                      tag: lab.id,
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.22),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(lab.icon, color: Colors.white, size: 27),
                      ),
                    ),
                    const Spacer(),
                    if (done)
                      StatusChip(
                        label: context.l10n.done,
                        icon: Icons.check_circle,
                        tone: 1,
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  lab.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  lab.description,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 13.5,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.white.withValues(alpha: 0.9),
                    size: 22,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
