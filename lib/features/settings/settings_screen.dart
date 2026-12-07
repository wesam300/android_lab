import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/constants/app_constants.dart';
import '../../core/models/app_settings.dart';
import '../../core/utils/context_extensions.dart';
import '../../core/utils/debouncer.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/lab_scaffold.dart';
import '../../core/widgets/section_card.dart';

/// Settings - the Flutter counterpart of editing `res/values/strings.xml`
/// plus the `SharedPreferences` overrides. Every change is persisted.
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final TextEditingController _students = TextEditingController();
  final TextEditingController _group = TextEditingController();
  final TextEditingController _github = TextEditingController();
  final Debouncer _debounce = Debouncer();

  String? _urlError;

  @override
  void initState() {
    super.initState();
    final AppSettings settings = ref.read(settingsProvider);
    _students.text = settings.students;
    _group.text = settings.groupNumber;
    _github.text = settings.githubUrl;
  }

  @override
  void dispose() {
    _debounce.dispose();
    _students.dispose();
    _group.dispose();
    _github.dispose();
    super.dispose();
  }

  bool _isValidUrl(String value) {
    final Uri? uri = Uri.tryParse(value.trim());
    return uri != null &&
        uri.hasAuthority &&
        (uri.isScheme('http') || uri.isScheme('https'));
  }

  void _scheduleSave() => _debounce(() => _persist());

  /// Writes the three strings to SharedPreferences and to the provider.
  Future<void> _persist({bool feedback = false}) async {
    final String url = _github.text.trim();
    final bool urlValid = _isValidUrl(url);

    setState(() {
      _urlError = urlValid ? null : context.l10n.settingsInvalidUrl;
    });

    final AppSettings next = AppSettings(
      students: _students.text.trim(),
      groupNumber: _group.text.trim(),
      githubUrl: urlValid ? url : AppConstants.defaultGithubUrl,
    );

    // `update()` already persists through PrefsService.
    await ref.read(settingsProvider.notifier).update(next);

    if (!mounted || !feedback || !urlValid) return;
    _snack(context.l10n.settingsSaved);
  }

  void _snack(String message) {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _reset() async {
    final l10n = context.l10n;
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        icon: const Icon(Icons.restore, size: 32),
        title: Text(l10n.settingsReset),
        content: Text(l10n.settingsSubtitle),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.confirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() {
      _students.text = AppConstants.defaultStudents;
      _group.text = AppConstants.defaultGroupNumber;
      _github.text = AppConstants.defaultGithubUrl;
      _urlError = null;
    });
    await ref.read(settingsProvider.notifier).update(
          const AppSettings(
            students: AppConstants.defaultStudents,
            groupNumber: AppConstants.defaultGroupNumber,
            githubUrl: AppConstants.defaultGithubUrl,
          ),
        );
    if (!mounted) return;
    _snack(context.l10n.settingsSaved);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ColorScheme colors = Theme.of(context).colorScheme;
    final ThemeMode themeMode = ref.watch(themeModeProvider);
    final Locale? locale = ref.watch(localeProvider);

    return LabScaffold(
      heroTag: 'settings',
      icon: Icons.settings_outlined,
      title: l10n.settingsTitle,
      subtitle: l10n.settingsSubtitle,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SectionCard(
            title: l10n.settingsTitle,
            leading: Icon(Icons.tune, color: colors.primary),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                AppTextField(
                  label: l10n.settingsStudents,
                  hint: l10n.settingsStudentsHint,
                  controller: _students,
                  maxLines: 2,
                  onChanged: (_) => _scheduleSave(),
                ),
                const SizedBox(height: 14),
                AppTextField(
                  label: l10n.settingsGroup,
                  controller: _group,
                  onChanged: (_) => _scheduleSave(),
                ),
                const SizedBox(height: 14),
                AppTextField(
                  label: l10n.settingsGithub,
                  controller: _github,
                  hint: 'https://github.com/...',
                  keyboardType: TextInputType.url,
                  onChanged: (_) => _scheduleSave(),
                ),
                if (_urlError != null) ...<Widget>[
                  const SizedBox(height: 6),
                  Text(
                    _urlError!,
                    style: TextStyle(color: colors.error, fontSize: 12.5),
                  ),
                ],
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => _persist(feedback: true),
                    icon: const Icon(Icons.save_outlined),
                    label: Text(l10n.save),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          SectionCard(
            title: l10n.settingsTheme,
            leading: Icon(
              themeMode == ThemeMode.dark
                  ? Icons.dark_mode_outlined
                  : Icons.light_mode_outlined,
              color: colors.primary,
            ),
            child: SegmentedButton<ThemeMode>(
              showSelectedIcon: false,
              segments: <ButtonSegment<ThemeMode>>[
                ButtonSegment<ThemeMode>(
                  value: ThemeMode.system,
                  label: Text(l10n.settingsThemeSystem),
                  icon: const Icon(Icons.brightness_auto_outlined),
                ),
                ButtonSegment<ThemeMode>(
                  value: ThemeMode.light,
                  label: Text(l10n.settingsThemeLight),
                  icon: const Icon(Icons.light_mode_outlined),
                ),
                ButtonSegment<ThemeMode>(
                  value: ThemeMode.dark,
                  label: Text(l10n.settingsThemeDark),
                  icon: const Icon(Icons.dark_mode_outlined),
                ),
              ],
              selected: <ThemeMode>{themeMode},
              onSelectionChanged: (Set<ThemeMode> value) =>
                  ref.read(themeModeProvider.notifier).set(value.first),
            ),
          ),
          const SizedBox(height: 12),

          SectionCard(
            title: l10n.settingsLanguage,
            leading: Icon(Icons.translate, color: colors.primary),
            child: SegmentedButton<String>(
              showSelectedIcon: false,
              segments: <ButtonSegment<String>>[
                ButtonSegment<String>(
                  value: '',
                  label: Text(l10n.settingsLanguageSystem),
                  icon: const Icon(Icons.phone_android_outlined),
                ),
                ButtonSegment<String>(
                  value: 'en',
                  label: Text(l10n.settingsLanguageEn),
                  icon: const Icon(Icons.abc),
                ),
                ButtonSegment<String>(
                  value: 'ru',
                  label: Text(l10n.settingsLanguageRu),
                  icon: const Icon(Icons.language),
                ),
              ],
              selected: <String>{locale?.languageCode ?? ''},
              onSelectionChanged: (Set<String> value) {
                final String code = value.first;
                ref
                    .read(localeProvider.notifier)
                    .set(code.isEmpty ? null : Locale(code));
              },
            ),
          ),
          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _reset,
              icon: const Icon(Icons.restore),
              label: Text(l10n.settingsReset),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              l10n.passwordDefaultHint,
              style: TextStyle(fontSize: 12, color: colors.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}
