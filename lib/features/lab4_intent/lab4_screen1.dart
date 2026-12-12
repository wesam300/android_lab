import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/providers.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/context_extensions.dart';
import '../../core/widgets/action_buttons.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/lab_scaffold.dart';
import '../../core/widgets/section_card.dart';
import 'lab4_arguments.dart';
import 'lab4_flow.dart';

/// Lab 4 - Screen 1 (the `MainActivity` of the original lab).
///
/// It fills two fields and pushes Screen 2 with route arguments
/// (`Intent.putExtra`) then waits for the value returned by
/// `Navigator.pop(result)` (`startActivityForResult`).
class Lab4Screen1 extends ConsumerStatefulWidget {
  const Lab4Screen1({super.key});

  @override
  ConsumerState<Lab4Screen1> createState() => _Lab4Screen1State();
}

class _Lab4Screen1State extends ConsumerState<Lab4Screen1> {
  final TextEditingController _first = TextEditingController();
  final TextEditingController _second = TextEditingController();
  final TextEditingController _city = TextEditingController();

  /// Which screen receives the extras: 2 or 3.
  int _target = 2;

  /// `textFromAct2` of the original sheet.
  String? _returnedText;

  @override
  void dispose() {
    _first.dispose();
    _second.dispose();
    _city.dispose();
    super.dispose();
  }

  void _snack(String message) {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _send() async {
    final l10n = context.l10n;
    if (_first.text.trim().isEmpty || _second.text.trim().isEmpty) {
      _snack(l10n.lab4EmptyInput);
      return;
    }

    final String city = _city.text.trim();
    if (_target == 3 && city.isEmpty) {
      _snack(l10n.lab4EmptyCity);
      return;
    }

    _snack(l10n.lab4Sent);

    // Android: startActivity(Intent().putExtra(...)) + startActivityForResult.
    final String? result = await context.push<String>(
      _target == 3 ? Routes.lab4Screen3 : Routes.lab4Screen2,
      extra: Lab4Arguments(
        firstText: _first.text.trim(),
        secondText: _second.text.trim(),
        city: city,
      ),
    );

    if (!mounted || result == null) return;
    setState(() => _returnedText = result);
  }

  Future<void> _openGitHub() async {
    final String raw = ref.read(settingsProvider).githubUrl.trim();
    final Uri? uri = Uri.tryParse(raw);
    final bool valid = uri != null &&
        uri.hasAuthority &&
        (uri.isScheme('http') || uri.isScheme('https'));

    if (!valid) {
      _snack(context.l10n.githubInvalid);
      return;
    }

    try {
      final bool ok = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!mounted) return;
      if (!ok) _snack(context.l10n.githubInvalid);
    } on Exception catch (error) {
      if (!mounted) return;
      _snack(context.l10n.errorGeneric(error.toString()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ColorScheme colors = Theme.of(context).colorScheme;

    return LabScaffold(
      heroTag: 'lab4',
      icon: Icons.alt_route_outlined,
      title: l10n.lab4Title,
      subtitle: l10n.lab4Subtitle,
      studyRoute: Routes.lab4Study,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // ---- Intent extras ------------------------------------------------
          SectionCard(
            title: l10n.lab4ArgsLabel,
            leading: Icon(Icons.send_outlined, color: colors.primary),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                AppTextField(
                  label: l10n.lab4Field1,
                  controller: _first,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 14),
                AppTextField(
                  label: l10n.lab4Field2,
                  controller: _second,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 14),
                AppTextField(
                  label: l10n.lab4FieldCity,
                  controller: _city,
                  hint: l10n.lab4CityName,
                  onSubmitted: (_) => _send(),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.lab4TargetLabel,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: 8),
                ActionButtons(
                  children: <Widget>[
                    ChoiceChip(
                      label: Text(l10n.lab4Screen2),
                      selected: _target == 2,
                      onSelected: (_) => setState(() => _target = 2),
                    ),
                    ChoiceChip(
                      label: Text(l10n.lab4Screen3),
                      selected: _target == 3,
                      onSelected: (_) => setState(() => _target = 3),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _send,
                    icon: const Icon(Icons.near_me),
                    label: Text(
                      _target == 3 ? l10n.lab4SendTo3 : l10n.lab4Send,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: _openGitHub,
                  icon: const Icon(Icons.open_in_new),
                  label: Text(l10n.githubRepo),
                ),
                const SizedBox(height: 20),
                Text(
                  l10n.lab4Returned,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: 8),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: _returnedText == null
                        ? colors.surfaceContainerHighest
                        : colors.tertiaryContainer,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    _returnedText ?? l10n.lab4ReturnedEmpty,
                    style: TextStyle(
                      height: 1.45,
                      color: _returnedText == null
                          ? colors.onSurfaceVariant
                          : colors.onTertiaryContainer,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // ---- data flow strip --------------------------------------------
          SectionCard(
            child: FlowDiagram(
              title: l10n.lab4FlowTitle,
              nodes: <FlowStep>[
                FlowStep(label: l10n.lab4FlowStep1, icon: Icons.looks_one),
                FlowStep(label: l10n.lab4FlowStep2, icon: Icons.looks_two),
                FlowStep(label: l10n.lab4FlowStep3, icon: Icons.looks_one),
              ],
              arrowCaptions: <String>[
                l10n.lab4FlowCaption1,
                l10n.lab4FlowCaption2,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
