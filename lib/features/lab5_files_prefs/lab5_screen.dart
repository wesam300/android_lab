import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/file_service.dart';
import '../../core/services/password_service.dart';
import '../../core/services/prefs_service.dart';
import '../../core/utils/context_extensions.dart';
import '../../core/utils/debouncer.dart';
import '../../core/widgets/action_buttons.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/lab_scaffold.dart';
import '../../core/widgets/section_card.dart';
import '../../core/widgets/shake_widget.dart';
import '../../core/widgets/students_banner.dart';

/// Lab 5 - internal files + SharedPreferences.
///
/// Android counterpart: `test.txt` written with `openFileOutput`, read with
/// `openFileInput`, plus `SharedPreferences` for the Passview / profile /
/// confidential values. The screen intentionally has **no ActionBar**:
/// the header is built by [LabScaffold].
class Lab5Screen extends ConsumerStatefulWidget {
  const Lab5Screen({super.key});

  @override
  ConsumerState<Lab5Screen> createState() => _Lab5ScreenState();
}

class _Lab5ScreenState extends ConsumerState<Lab5Screen>
    with WidgetsBindingObserver {
  late final FileService _fileService = ref.read(fileServiceProvider);
  late final PasswordService _passwordService = ref.read(passwordServiceProvider);
  late final PrefsService _prefs = ref.read(prefsServiceProvider);

  final TextEditingController _fileInput = TextEditingController();
  final TextEditingController _passview = TextEditingController();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _age = TextEditingController();
  final TextEditingController _city = TextEditingController();
  final TextEditingController _confidential = TextEditingController();
  final TextEditingController _lockInput = TextEditingController();

  final Debouncer _debounce = Debouncer();

  /// `null` = nothing read yet.
  String? _fileContent;
  bool _obscurePassview = true;
  String? _ageError;

  bool _unlocked = false;
  int _shakeTrigger = 0;
  String? _lockError;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // Auto-fill every field from SharedPreferences when the screen opens.
    _passview.text = _passwordService.currentPassword;
    _name.text = _prefs.readString(AppConstants.keyProfileName) ?? '';
    _age.text = _prefs.readString(AppConstants.keyProfileAge) ?? '';
    _city.text = _prefs.readString(AppConstants.keyProfileCity) ?? '';
    _confidential.text = _prefs.readString(AppConstants.keyConfidential) ?? '';
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Coming back from the background: re-sync the password field.
    if (state == AppLifecycleState.resumed && mounted) {
      setState(() => _passview.text = _passwordService.currentPassword);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _debounce.dispose();
    _fileInput.dispose();
    _passview.dispose();
    _name.dispose();
    _age.dispose();
    _city.dispose();
    _confidential.dispose();
    _lockInput.dispose();
    super.dispose();
  }

  void _snack(String message) {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  // -------------------------------------------------------------------------
  // File operations (Internal Storage counterpart).
  // -------------------------------------------------------------------------

  Future<void> _writeFile() async {
    final String text = _fileInput.text;
    if (text.trim().isEmpty) {
      _snack(context.l10n.lab5EnterText);
      return;
    }
    try {
      await _fileService.write(text);
      if (!mounted) return;
      _snack(context.l10n.lab5Written);
    } on FileSystemException catch (error) {
      if (!mounted) return;
      _snack(context.l10n.errorGeneric(error.message));
    } on Exception catch (error) {
      if (!mounted) return;
      _snack(context.l10n.errorGeneric(error.toString()));
    }
  }

  Future<void> _readFile() async {
    try {
      final FileReadResult result = await _fileService.read();
      if (!mounted) return;
      setState(() =>
          _fileContent = result.content.isEmpty ? null : result.content);

      switch (result.status) {
        case FileReadStatus.missing:
          _snack(context.l10n.lab5Missing);
        case FileReadStatus.empty:
          _snack(context.l10n.lab5EmptyFile);
        case FileReadStatus.success:
          _snack(context.l10n.lab5ReadDone);
      }
    } on FileSystemException catch (error) {
      if (!mounted) return;
      _snack(context.l10n.errorGeneric(error.message));
    } on Exception catch (error) {
      if (!mounted) return;
      _snack(context.l10n.errorGeneric(error.toString()));
    }
  }

  // -------------------------------------------------------------------------
  // SharedPreferences fields.
  // -------------------------------------------------------------------------

  /// Passview doubles as the password of the protected area.
  void _onPassviewChanged(String value) {
    _debounce(() async {
      if (!mounted) return;
      await _passwordService.setPassword(value);
      if (mounted) setState(() {});
    });
  }

  bool get _hasProfile =>
      _name.text.trim().isNotEmpty ||
      _age.text.trim().isNotEmpty ||
      _city.text.trim().isNotEmpty;

  void _onProfileChanged() {
    _debounce(() async {
      if (!mounted) return;
      final String ageText = _age.text.trim();
      if (ageText.isNotEmpty && int.tryParse(ageText) == null) {
        setState(() => _ageError = context.l10n.lab5AgeInvalid);
        return;
      }
      setState(() => _ageError = null);
      await _prefs.writeString(AppConstants.keyProfileName, _name.text.trim());
      await _prefs.writeString(AppConstants.keyProfileAge, ageText);
      await _prefs.writeString(AppConstants.keyProfileCity, _city.text.trim());
    });
  }

  void _onConfidentialChanged(String value) {
    _debounce(() async {
      if (!mounted) return;
      await _prefs.writeString(AppConstants.keyConfidential, value);
    });
  }

  // -------------------------------------------------------------------------
  // Password-protected area.
  // -------------------------------------------------------------------------

  void _unlock() {
    final l10n = context.l10n;
    if (_passwordService.verify(_lockInput.text)) {
      setState(() {
        _unlocked = true;
        _lockError = null;
      });
      _lockInput.clear();
    } else {
      setState(() {
        _lockError = l10n.wrongPassword;
        _shakeTrigger += 1;
      });
    }
  }

  void _lock() {
    setState(() {
      _unlocked = false;
      _lockError = null;
    });
    _lockInput.clear();
  }

  // -------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ColorScheme colors = Theme.of(context).colorScheme;
    final settings = ref.watch(settingsProvider);

    return LabScaffold(
      heroTag: 'lab5',
      icon: Icons.folder_open_outlined,
      title: l10n.lab5Title,
      subtitle: l10n.lab5Subtitle,
      studyRoute: Routes.lab5Study,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // ---- group students (top of the screen) -------------------------
          StudentsBanner(names: settings.studentList),
          const SizedBox(height: 14),

          // ---- internal file ----------------------------------------------
          SectionCard(
            title: l10n.lab5FileTitle,
            leading: Icon(Icons.article_outlined, color: colors.primary),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                AppTextField(
                  label: l10n.lab5FileTitle,
                  controller: _fileInput,
                  hint: l10n.lab5FileHint,
                ),
                const SizedBox(height: 12),
                ActionButtons(
                  children: <Widget>[
                    FilledButton.icon(
                      onPressed: _writeFile,
                      icon: const Icon(Icons.save_outlined),
                      label: Text(l10n.lab5Write),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: _readFile,
                      icon: const Icon(Icons.file_download_outlined),
                      label: Text(l10n.lab5Read),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.lab5FileLabel,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  height: 170,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: _fileContent == null
                        ? colors.surfaceContainerHighest.withValues(alpha: 0.5)
                        : colors.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: colors.outlineVariant),
                  ),
                  child: SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    child: Text(
                      _fileContent ?? l10n.lab5FileEmptyHint,
                      style: TextStyle(
                        height: 1.5,
                        fontSize: 14.5,
                        color: _fileContent == null
                            ? colors.onSurfaceVariant
                            : colors.onSurface,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // ---- Passview (auto saved, auto filled) --------------------------
          SectionCard(
            title: l10n.lab5PrefsTitle,
            leading: Icon(Icons.tune, color: colors.primary),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                AppTextField(
                  label: l10n.lab5Passview,
                  hint: l10n.lab5PassviewHint,
                  controller: _passview,
                  obscureText: _obscurePassview,
                  onChanged: _onPassviewChanged,
                  suffixIcon: IconButton(
                    tooltip: _obscurePassview
                        ? l10n.lab5ShowPassword
                        : l10n.lab5HidePassword,
                    icon: Icon(
                      _obscurePassview
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                    ),
                    onPressed: () =>
                        setState(() => _obscurePassview = !_obscurePassview),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // ---- Name / Age profile ------------------------------------------
          SectionCard(
            title: l10n.lab5ProfileTitle,
            leading: Icon(Icons.badge_outlined, color: colors.primary),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      child: AppTextField(
                        label: l10n.lab5Name,
                        controller: _name,
                        onChanged: (_) => _onProfileChanged(),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: AppTextField(
                        label: l10n.lab5Age,
                        controller: _age,
                        keyboardType: TextInputType.number,
                        onChanged: (_) => _onProfileChanged(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                AppTextField(
                  label: l10n.lab5City,
                  controller: _city,
                  hint: l10n.lab4CityName,
                  onChanged: (_) => _onProfileChanged(),
                ),
                if (_ageError != null) ...<Widget>[
                  const SizedBox(height: 6),
                  Text(
                    _ageError!,
                    style: TextStyle(color: colors.error, fontSize: 12.5),
                  ),
                ],
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    _hasProfile
                        ? l10n.lab5Profile(
                            _name.text.trim().isEmpty ? '—' : _name.text.trim(),
                            _age.text.trim().isEmpty ? '—' : _age.text.trim(),
                            _city.text.trim().isEmpty ? '—' : _city.text.trim(),
                          )
                        : l10n.lab5ProfileEmpty,
                    style: TextStyle(
                      color: colors.onPrimaryContainer,
                      height: 1.45,
                      fontWeight: _hasProfile ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // ---- password protected area -------------------------------------
          SectionCard(
            title: l10n.lab5ProtectedTitle,
            leading: Icon(
              _unlocked ? Icons.lock_open_outlined : Icons.lock_outline,
              color: colors.primary,
            ),
            child: _unlocked
                ? _buildConfidentialArea(colors)
                : _buildLockArea(colors),
          ),
        ],
      ),
    );
  }

  Widget _buildLockArea(ColorScheme colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          context.l10n.lab5LockedBody,
          style: TextStyle(
            color: colors.onSurfaceVariant,
            height: 1.45,
            fontSize: 13.5,
          ),
        ),
        const SizedBox(height: 14),
        ShakeWidget(
          trigger: _shakeTrigger,
          child: AppTextField(
            label: context.l10n.password,
            controller: _lockInput,
            obscureText: true,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _unlock(),
            suffixIcon: const Icon(Icons.key_outlined),
          ),
        ),
        if (_lockError != null) ...<Widget>[
          const SizedBox(height: 8),
          Semantics(
            liveRegion: true,
            child: Text(
              _lockError!,
              key: const ValueKey<String>('lab5-lock-error'),
              style: TextStyle(color: colors.error, fontWeight: FontWeight.w600),
            ),
          ),
        ],
        const SizedBox(height: 14),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: _unlock,
            icon: const Icon(Icons.lock_open_outlined),
            label: Text(context.l10n.unlock),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          context.l10n.passwordDefaultHint,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: colors.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _buildConfidentialArea(ColorScheme colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          context.l10n.lab5UnlockedTitle,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 15,
            color: colors.onSurface,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          context.l10n.lab5ConfidentialHint,
          style: TextStyle(
            color: colors.onSurfaceVariant,
            fontSize: 13,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 14),
        AppTextField(
          label: context.l10n.lab5Confidential,
          controller: _confidential,
          maxLines: 3,
          onChanged: _onConfidentialChanged,
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: <Widget>[
            StatusChip(
              label: context.l10n.lab5AutoSaved,
              icon: Icons.save_outlined,
              tone: 1,
            ),
            OutlinedButton.icon(
              onPressed: _lock,
              icon: const Icon(Icons.lock_outline),
              label: Text(context.l10n.lockAgain),
            ),
          ],
        ),
      ],
    );
  }
}

