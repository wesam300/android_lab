import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers.dart';
import '../../core/utils/context_extensions.dart';
import '../../core/widgets/action_buttons.dart';
import '../../core/widgets/lab_scaffold.dart';
import '../../core/widgets/section_card.dart';
import '../../core/widgets/students_banner.dart';

/// Lab 2 - the screen shown after a successful login.
///
/// Android counterpart: the `Second` activity with `second_activity.xml`,
/// whose only content is the centered TextView
/// "You have successfully logged in!".
class Lab2SuccessScreen extends ConsumerWidget {
  const Lab2SuccessScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final ColorScheme colors = Theme.of(context).colorScheme;
    final settings = ref.watch(settingsProvider);

    return LabScaffold(
      icon: Icons.check_circle_outline_rounded,
      title: l10n.lab2Success,
      subtitle: l10n.lab2SecondNote,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // second_activity.xml: the centered success TextView.
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: <Widget>[
                Icon(Icons.verified_user_rounded,
                    size: 56, color: colors.onPrimaryContainer),
                const SizedBox(height: 14),
                Text(
                  l10n.lab2Success,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: colors.onPrimaryContainer,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // The sheet also asks for a student surname on this screen.
          StudentsBanner(names: settings.studentList),
          const SizedBox(height: 16),

          SectionCard(
            title: l10n.lab2Authorization,
            leading: Icon(Icons.route_rounded,
                size: 20, color: colors.primary),
            child: Text(
              l10n.lab2SecondDetail,
              style: TextStyle(
                color: colors.onSurfaceVariant,
                height: 1.5,
                fontSize: 13.5,
              ),
            ),
          ),
          const SizedBox(height: 16),

          ActionButtons(
            children: <Widget>[
              // Back to the login screen (finish() of the Second activity).
              OutlinedButton.icon(
                onPressed: () => context.pop(),
                icon: const Icon(Icons.logout_rounded),
                label: Text(l10n.lab2Logout),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
