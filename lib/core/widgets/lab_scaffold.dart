import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/context_extensions.dart';

/// Scaffold used by every lab screen.
///
/// Android counterpart: an `AppCompatActivity` whose layout starts with a
/// header `LinearLayout` instead of the system `ActionBar` (Lab 5 and Lab 6
/// explicitly require hiding the ActionBar).
class LabScaffold extends StatelessWidget {
  const LabScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.body,
    this.icon = Icons.flutter_dash,
    this.heroTag,
    this.actions = const <Widget>[],
    this.studyRoute,
    this.scrollable = true,
    this.padding = const EdgeInsets.fromLTRB(16, 20, 16, 32),
  });

  final String title;
  final String subtitle;
  final Widget body;
  final IconData icon;

  /// Unique per screen so the Home card icon can fly over (Hero animation).
  final String? heroTag;

  /// Extra widgets rendered on the right side of the header.
  final List<Widget> actions;

  /// Route of the "Self-Test" screen of this lab, if it has one.
  final String? studyRoute;

  /// When false the caller owns scrolling (needed when the screen embeds
  /// its own scrollable regions such as the file content area).
  final bool scrollable;

  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;
    final bool canPop = context.canPop();

    return Scaffold(
      backgroundColor: colors.surface,
      body: Column(
        children: <Widget>[
          _Header(
            title: title,
            subtitle: subtitle,
            icon: icon,
            heroTag: heroTag,
            canPop: canPop,
            actions: actions,
            studyRoute: studyRoute,
          ),
          Expanded(
            child: scrollable
                ? SingleChildScrollView(
                    padding: padding,
                    child: body,
                  )
                : Padding(
                    padding: padding,
                    child: body,
                  ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.heroTag,
    required this.canPop,
    required this.actions,
    required this.studyRoute,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String? heroTag;
  final bool canPop;
  final List<Widget> actions;
  final String? studyRoute;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;

    final Widget heroIcon = Hero(
      tag: heroTag ?? title,
      child: Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: colors.onPrimary.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(icon, color: colors.onPrimary, size: 28),
      ),
    );

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: appGradient(colors.primary, colors.tertiary),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  if (canPop)
                    Semantics(
                      button: true,
                      label: context.l10n.back,
                      child: IconButton(
                        onPressed: () => context.pop(),
                        icon: const Icon(Icons.arrow_back),
                        tooltip: context.l10n.back,
                        color: colors.onPrimary,
                        iconSize: 26,
                        constraints: const BoxConstraints(
                          minWidth: AppConstants.minTouchTarget,
                          minHeight: AppConstants.minTouchTarget,
                        ),
                      ),
                    )
                  else
                    const SizedBox(width: 8),
                  const Spacer(),
                  ...actions,
                  if (studyRoute != null)
                    Flexible(
                      child: Padding(
                        padding: const EdgeInsetsDirectional.only(start: 8),
                        child: _StudyButton(route: studyRoute!),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  heroIcon,
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          title,
                          style: themeTitleStyle(colors),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: TextStyle(
                            color: colors.onPrimary.withValues(alpha: 0.88),
                            fontSize: 13.5,
                            height: 1.35,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static TextStyle themeTitleStyle(ColorScheme colors) => TextStyle(
        color: colors.onPrimary,
        fontSize: 22,
        fontWeight: FontWeight.w700,
        height: 1.25,
      );
}

class _StudyButton extends StatelessWidget {
  const _StudyButton({required this.route});

  final String route;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: context.l10n.study,
      child: FilledButton.tonalIcon(
        onPressed: () => context.push(route),
        icon: const Icon(Icons.quiz_outlined, size: 20),
        label: Text(
          context.l10n.study,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        style: FilledButton.styleFrom(
          backgroundColor: Colors.white.withValues(alpha: 0.22),
          foregroundColor: Colors.white,
        ),
      ),
    );
  }
}
