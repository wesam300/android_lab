import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/context_extensions.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/lab_scaffold.dart';
import '../../core/widgets/section_card.dart';
import '../../core/widgets/state_views.dart';
import 'lab4_arguments.dart';

/// Lab 4 - Screen 3 (a third `Activity` of the original lab).
///
/// Receives the same `Intent` extras as Screen 2 and, in addition, the city
/// sent from Screen 1 (`putExtra("city", ...)`). Sends a value back with
/// `Navigator.pop(result)` and can leave the screen with the Exit button.
class Lab4Screen3 extends ConsumerStatefulWidget {
  const Lab4Screen3({super.key, this.arguments});

  final Lab4Arguments? arguments;

  @override
  ConsumerState<Lab4Screen3> createState() => _Lab4Screen3State();
}

class _Lab4Screen3State extends ConsumerState<Lab4Screen3> {
  final TextEditingController _reply = TextEditingController();

  @override
  void dispose() {
    _reply.dispose();
    super.dispose();
  }

  void _snack(String message) {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  /// Android: `setResult(RESULT_OK, intent)` + `finish()`.
  void _sendBack() {
    final String value = _reply.text.trim();
    if (value.isEmpty) {
      _snack(context.l10n.lab4EmptyInput);
      return;
    }
    if (context.canPop()) {
      context.pop<String>(value);
    }
  }

  /// Android: `finish()` without a result - `onActivityResult` gets null.
  void _exit() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(Routes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ColorScheme colors = Theme.of(context).colorScheme;
    final Lab4Arguments? args = widget.arguments;

    return LabScaffold(
      heroTag: 'lab4-screen3',
      icon: Icons.location_city_outlined,
      title: l10n.lab4Screen3,
      subtitle: l10n.lab4Subtitle,
      body: args == null
          ? EmptyStateView(
              title: l10n.emptyState,
              message: l10n.lab4ReturnedEmpty,
              action: FilledButton.icon(
                onPressed: _exit,
                icon: const Icon(Icons.arrow_back),
                label: Text(l10n.lab4Exit),
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                // ---- received Intent extras --------------------------------
                SectionCard(
                  title: l10n.lab4Received,
                  leading: Icon(Icons.mark_email_read_outlined,
                      color: colors.primary),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      _ReceivedTile(index: 1, value: args.firstText),
                      const SizedBox(height: 10),
                      _ReceivedTile(index: 2, value: args.secondText),
                      if (args.city != null) ...<Widget>[
                        const SizedBox(height: 10),
                        _ReceivedTile(index: 3, value: args.city!),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // ---- city banner ------------------------------------------
                SectionCard(
                  title: l10n.lab4CityTitle,
                  leading: Icon(Icons.pin_drop_outlined,
                      color: colors.primary),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: <Color>[
                          colors.tertiaryContainer,
                          colors.primaryContainer,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      args.city ?? l10n.lab4CityName,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: colors.onTertiaryContainer,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // ---- send a value back -------------------------------------
                SectionCard(
                  title: l10n.lab4SendBack,
                  leading: Icon(Icons.reply, color: colors.primary),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      AppTextField(
                        label: l10n.lab4SendBack,
                        controller: _reply,
                        onSubmitted: (_) => _sendBack(),
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: _sendBack,
                          icon: const Icon(Icons.reply_all),
                          label: Text(l10n.lab4SendBack),
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: _exit,
                          icon: const Icon(Icons.exit_to_app),
                          label: Text(l10n.lab4Exit),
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

class _ReceivedTile extends StatelessWidget {
  const _ReceivedTile({required this.index, required this.value});

  final int index;
  final String value;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            context.l10n.lab4ExtraItem(index),
            style: TextStyle(
              fontSize: 11.5,
              letterSpacing: 0.4,
              fontWeight: FontWeight.w700,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(fontSize: 15.5, height: 1.4, color: colors.onSurface),
          ),
        ],
      ),
    );
  }
}
