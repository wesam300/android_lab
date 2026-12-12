import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/screenshot_guard.dart';
import '../../core/utils/context_extensions.dart';
import '../../core/widgets/action_buttons.dart';
import '../../core/widgets/concept_card.dart';
import '../../core/widgets/lab_scaffold.dart';
import '../../core/widgets/section_card.dart';

/// Lab 3 - "Fragments".
///
/// Android counterpart: one `Activity` hosting a `FragmentContainerView`
/// with two buttons that run
/// `supportFragmentManager.commit { replace(R.id.container, fragment) }`.
class Lab3Screen extends ConsumerStatefulWidget {
  const Lab3Screen({super.key});

  @override
  ConsumerState<Lab3Screen> createState() => _Lab3ScreenState();
}

class _Lab3ScreenState extends ConsumerState<Lab3Screen> {
  /// 0 -> Fragment 1, 1 -> Fragment 2, 2 -> Fragment 3. This single int *is*
  /// the fragment transaction: setState replaces the container content.
  int _currentFragment = 0;

  /// FLAG_SECURE is enabled automatically while this screen is visible.
  late final ScreenshotGuard _guard = ref.read(screenshotGuardProvider);

  @override
  void initState() {
    super.initState();
    // Android: window.addFlags(FLAG_SECURE) while this screen is visible.
    _guard.enable();
  }

  @override
  void dispose() {
    // Android: window.clearFlags(FLAG_SECURE) as soon as we leave the screen.
    _guard.disable();
    super.dispose();
  }

  void _toggleFragment() {
    setState(() => _currentFragment = (_currentFragment + 1) % 3);
  }

  void _setFragment(int index) {
    if (_currentFragment == index) return;
    setState(() => _currentFragment = index);
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final bool isAndroid = !kIsWeb && Platform.isAndroid;

    return LabScaffold(
      heroTag: 'lab3',
      icon: Icons.view_agenda_outlined,
      title: context.l10n.lab3Title,
      subtitle: context.l10n.lab3Subtitle,
      studyRoute: Routes.lab3Study,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // -----------------------------------------------------------------
          // FragmentContainerView -> the container that hosts one child only.
          // -----------------------------------------------------------------
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 250),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 380),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (Widget child, Animation<double> animation) {
                final CurvedAnimation curved = CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOutCubic,
                );
                return FadeTransition(
                  opacity: curved,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0.06, 0),
                      end: Offset.zero,
                    ).animate(curved),
                    child: child,
                  ),
                );
              },
              child: switch (_currentFragment) {
                1 => const _FragmentTwo(key: ValueKey<String>('fragment-2')),
                2 => const _FragmentThree(key: ValueKey<String>('fragment-3')),
                _ => const _FragmentOne(key: ValueKey<String>('fragment-1')),
              },
            ),
          ),
          const SizedBox(height: 18),

          // -----------------------------------------------------------------
          // The two buttons of the original lab sheet + the extra "Toggle".
          // -----------------------------------------------------------------
          ActionButtons(
            children: <Widget>[
              _FragmentButton(
                label: context.l10n.lab3First,
                icon: Icons.looks_one_outlined,
                selected: _currentFragment == 0,
                onPressed: () => _setFragment(0),
              ),
              _FragmentButton(
                label: context.l10n.lab3Second,
                icon: Icons.looks_two_outlined,
                selected: _currentFragment == 1,
                onPressed: () => _setFragment(1),
              ),
              _FragmentButton(
                label: context.l10n.lab3Third,
                icon: Icons.looks_3_outlined,
                selected: _currentFragment == 2,
                onPressed: () => _setFragment(2),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: FilledButton.tonalIcon(
              onPressed: _toggleFragment,
              icon: const Icon(Icons.swap_horiz),
              label: Text(context.l10n.lab3Toggle),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            context.l10n.lab3AndroidNote,
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 12),

          // -----------------------------------------------------------------
          // FLAG_SECURE (native MethodChannel -> MainActivity.kt), always on.
          // -----------------------------------------------------------------
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: StatusChip(
              label: isAndroid
                  ? context.l10n.secureOn
                  : context.l10n.secureUnavailable,
              icon: Icons.shield_outlined,
              tone: 1,
            ),
          ),
          const SizedBox(height: 12),

          // -----------------------------------------------------------------
          // Concept Mapping: Fragment <-> Widget, container <-> AnimatedSwitcher
          // -----------------------------------------------------------------
          ConceptCard(
            title: context.l10n.conceptMapping,
            entries: <ConceptEntry>[
              ConceptEntry(
                title: context.l10n.conceptFragment,
                description: context.l10n.conceptFragmentDesc,
              ),
              ConceptEntry(
                title: context.l10n.conceptContainer,
                description: context.l10n.conceptContainerDesc,
              ),
              ConceptEntry(
                title: context.l10n.conceptCommit,
                description: context.l10n.conceptCommitDesc,
              ),
              ConceptEntry(
                title: context.l10n.conceptFragmentState,
                description: context.l10n.conceptFragmentStateDesc,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FragmentButton extends StatelessWidget {
  const _FragmentButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: FilledButton.icon(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: selected ? colors.primary : colors.surfaceContainerHighest,
          foregroundColor: selected ? colors.onPrimary : colors.onSurface,
          minimumSize: const Size(48, 52),
        ),
        icon: Icon(icon, size: 20),
        label: Text(label),
      ),
    );
  }
}

/// Fragment 1 - shows the names of the group students (from Settings).
class _FragmentOne extends ConsumerWidget {
  const _FragmentOne({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final settings = ref.watch(settingsProvider);
    final List<String> names = settings.studentList;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: appGradient(colors.primary, colors.secondary),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Icon(Icons.people_outline, color: Colors.white, size: 22),
              const SizedBox(width: 10),
              Text(
                context.l10n.lab3Fragment1,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            context.l10n.lab3Fragment1Body,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              height: 1.45,
              fontSize: 13.5,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            context.l10n.studentsLabel,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.8),
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <Widget>[
              for (final String name in names)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Fragment 2 - shows the group number (from Settings).
class _FragmentTwo extends ConsumerWidget {
  const _FragmentTwo({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final settings = ref.watch(settingsProvider);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: appGradient(colors.tertiary, colors.primary),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Icon(Icons.tag_outlined, color: Colors.white, size: 22),
              const SizedBox(width: 10),
              Text(
                context.l10n.lab3Fragment2,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  context.l10n.groupNumberLabel,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  settings.groupNumber,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            context.l10n.lab3Fragment2Body,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              height: 1.45,
              fontSize: 13.5,
            ),
          ),
        ],
      ),
    );
  }
}

/// Fragment 3 - shows the campus city: Saint Petersburg.
class _FragmentThree extends StatelessWidget {
  const _FragmentThree({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: appGradient(colors.tertiary, colors.secondary),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Icon(Icons.location_city_outlined,
                  color: Colors.white, size: 22),
              const SizedBox(width: 10),
              Text(
                context.l10n.lab3Fragment3,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  context.l10n.lab3CityLabel,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  context.l10n.lab3CityName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            context.l10n.lab3CityNote,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              height: 1.45,
              fontSize: 13.5,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            context.l10n.lab3Fragment3Body,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              height: 1.45,
              fontSize: 13.5,
            ),
          ),
        ],
      ),
    );
  }
}
