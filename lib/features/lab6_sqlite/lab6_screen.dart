import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite/sqflite.dart';

import '../../app/providers.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/password_service.dart';
import '../../core/services/prefs_service.dart';
import '../../core/services/screenshot_guard.dart';
import '../../core/utils/context_extensions.dart';
import '../../core/widgets/action_buttons.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/lab_scaffold.dart';
import '../../core/widgets/section_card.dart';
import '../../core/widgets/shake_widget.dart';
import '../../core/widgets/state_views.dart';
import '../../core/widgets/students_banner.dart';
import '../../l10n/generated/app_localizations.dart';
import 'change_password_dialog.dart';
import 'data/db_helper.dart';

/// Lab 6 - SQLite.
///
/// Android counterpart: the `DbHelper` / `SQLiteOpenHelper` based screen with
/// Name + Surname fields and Write / Read / Clear buttons over `peopleList`.
/// The form is behind a password (default `admin`) and the window carries
/// FLAG_SECURE while this screen is on top.
class Lab6Screen extends ConsumerStatefulWidget {
  const Lab6Screen({super.key});

  @override
  ConsumerState<Lab6Screen> createState() => _Lab6ScreenState();
}

class _Lab6ScreenState extends ConsumerState<Lab6Screen> {
  late final PasswordService _passwordService = ref.read(passwordServiceProvider);
  late final PrefsService _prefs = ref.read(prefsServiceProvider);
  late final ScreenshotGuard _guard = ref.read(screenshotGuardProvider);

  final DbHelper _db = DbHelper();

  final TextEditingController _name = TextEditingController();
  final TextEditingController _surname = TextEditingController();
  final TextEditingController _passwordInput = TextEditingController();
  final TextEditingController _extraKey = TextEditingController();
  final TextEditingController _extraValue = TextEditingController();

  bool _unlocked = false;
  int _shakeTrigger = 0;
  String? _lockError;
  bool _extraInitialized = false;

  List<Person> _records = <Person>[];
  bool _loading = false;
  String? _error;
  String? _extraDisplay;

  @override
  void initState() {
    super.initState();
    // FLAG_SECURE only for the lifetime of this screen.
    _guard.enable();

    _extraKey.text = _prefs.readString(AppConstants.keyLab6ExtraKey) ?? '';
    _extraValue.text = _prefs.readString(AppConstants.keyLab6ExtraValue) ?? '';
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Needs `context.l10n`, so it runs here instead of in initState.
    if (_extraInitialized) return;
    _extraInitialized = true;
    final String key = _extraKey.text;
    final String value = _extraValue.text;
    if (key.isNotEmpty && value.isNotEmpty) {
      _extraDisplay = context.l10n.lab6ExtraSaved(key, value);
    }
  }

  @override
  void dispose() {
    // Cleared when the user leaves Lab 6.
    _guard.disable();
    _name.dispose();
    _surname.dispose();
    _passwordInput.dispose();
    _extraKey.dispose();
    _extraValue.dispose();
    super.dispose();
  }

  void _snack(String message) {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  // --- password gate -------------------------------------------------------

  void _unlock() {
    if (_passwordService.verify(_passwordInput.text)) {
      setState(() {
        _unlocked = true;
        _lockError = null;
      });
      _passwordInput.clear();
      _loadRecords();
    } else {
      setState(() {
        _lockError = context.l10n.wrongPassword;
        _shakeTrigger += 1;
      });
    }
  }

  void _lock() {
    setState(() {
      _unlocked = false;
      _lockError = null;
    });
    _passwordInput.clear();
  }

  Future<void> _changePassword() async {
    final bool changed = await ChangePasswordDialog.open(
      context: context,
      passwordService: _passwordService,
    );
    if (!changed || !mounted) return;
    _snack(context.l10n.passwordChanged);
  }

  // --- database operations -------------------------------------------------

  Future<void> _loadRecords() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final List<Person> rows = await _db.readAll();
      if (!mounted) return;
      setState(() {
        _records = rows;
        _loading = false;
      });
    } on DatabaseException catch (error) {
      if (!mounted) return;
      setState(() {
        _error = context.l10n.errorGeneric(error.toString());
        _loading = false;
      });
    } on Exception catch (error) {
      if (!mounted) return;
      setState(() {
        _error = context.l10n.errorGeneric(error.toString());
        _loading = false;
      });
    }
  }

  Future<void> _write() async {
    final String name = _name.text.trim();
    final String surname = _surname.text.trim();
    if (name.isEmpty || surname.isEmpty) {
      _snack(context.l10n.lab6Required);
      return;
    }
    try {
      await _db.insertPerson(name: name, surname: surname);
      if (!mounted) return;
      // Required by the sheet: the fields are cleared after every insert.
      _name.clear();
      _surname.clear();
      _snack(context.l10n.lab6Inserted);
      await _loadRecords();
    } on DatabaseException catch (error) {
      if (!mounted) return;
      _snack(context.l10n.errorGeneric(error.toString()));
    } on Exception catch (error) {
      if (!mounted) return;
      _snack(context.l10n.errorGeneric(error.toString()));
    }
  }

  Future<void> _clear() async {
    final l10n = context.l10n;
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        icon: Icon(Icons.delete_forever_outlined,
            color: Theme.of(context).colorScheme.error, size: 32),
        title: Text(l10n.lab6ConfirmTitle),
        content: Text(l10n.lab6ConfirmBody),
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

    try {
      await _db.clear();
      if (!mounted) return;
      _snack(context.l10n.lab6Cleared);
      await _loadRecords();
    } on DatabaseException catch (error) {
      if (!mounted) return;
      _snack(context.l10n.errorGeneric(error.toString()));
    } on Exception catch (error) {
      if (!mounted) return;
      _snack(context.l10n.errorGeneric(error.toString()));
    }
  }

  Future<void> _delete(Person person) async {
    try {
      await _db.deletePerson(person.id);
      if (!mounted) return;
      await _loadRecords();
    } on Exception catch (error) {
      if (!mounted) return;
      _snack(context.l10n.errorGeneric(error.toString()));
    }
  }

  /// Update: open a small dialog, then `db.update(...)` for that row only.
  Future<void> _edit(Person person) async {
    final Person? updated = await showDialog<Person>(
      context: context,
      builder: (BuildContext dialogContext) =>
          _EditRecordDialog(person: person),
    );
    if (updated == null || !mounted) return;
    try {
      await _db.updatePerson(
        id: updated.id,
        name: updated.name,
        surname: updated.surname,
      );
      if (!mounted) return;
      _snack(context.l10n.lab6Updated);
      await _loadRecords();
    } on Exception catch (error) {
      if (!mounted) return;
      _snack(context.l10n.errorGeneric(error.toString()));
    }
  }

  // --- extra SharedPreferences value ---------------------------------------

  Future<void> _saveExtra() async {
    final String key = _extraKey.text.trim();
    final String value = _extraValue.text.trim();
    if (key.isEmpty || value.isEmpty) {
      _snack(context.l10n.lab6ExtraRequired);
      return;
    }
    try {
      await _prefs.writeString(key, value);
      if (!mounted) return;
      final String message = context.l10n.lab6ExtraSaved(key, value);
      setState(() => _extraDisplay = message);
      _snack(message);
    } on Exception catch (error) {
      if (!mounted) return;
      _snack(context.l10n.errorGeneric(error.toString()));
    }
  }

  // -------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ColorScheme colors = Theme.of(context).colorScheme;
    final settings = ref.watch(settingsProvider);

    return LabScaffold(
      heroTag: 'lab6',
      icon: Icons.storage_outlined,
      title: l10n.lab6Title,
      subtitle: l10n.lab6Subtitle,
      studyRoute: Routes.lab6Study,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          StudentsBanner(names: settings.studentList),
          const SizedBox(height: 14),
          if (!_unlocked) ...<Widget>[
            _buildLockPanel(colors),
          ] else ...<Widget>[
            _buildForm(colors, l10n),
            const SizedBox(height: 12),
            _buildRecordList(colors, l10n),
            const SizedBox(height: 12),
            _buildExtraSection(colors, l10n),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _lock,
              icon: const Icon(Icons.lock_outline),
              label: Text(l10n.lock),
            ),
          ],
        ],
      ),
    );
  }

  // --- lock screen ---------------------------------------------------------

  Widget _buildLockPanel(ColorScheme colors) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: colors.surfaceContainerHighest.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: colors.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Icon(Icons.lock_person_outlined, size: 44, color: colors.primary),
              const SizedBox(height: 12),
              Text(
                l10n.lab6LockedTitle,
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.lab6LockedBody,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: colors.onSurfaceVariant,
                  height: 1.45,
                  fontSize: 13.5,
                ),
              ),
              const SizedBox(height: 20),
              ShakeWidget(
                trigger: _shakeTrigger,
                child: AppTextField(
                  label: l10n.password,
                  controller: _passwordInput,
                  obscureText: true,
                  autofocus: true,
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
                    key: const ValueKey<String>('lab6-lock-error'),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: colors.error,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _unlock,
                icon: const Icon(Icons.lock_open_outlined),
                label: Text(l10n.unlock),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: _changePassword,
                icon: const Icon(Icons.password_outlined),
                label: Text(l10n.changePassword),
              ),
              const SizedBox(height: 12),
              Text(
                l10n.lab6PasswordHint,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: colors.onSurfaceVariant),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // --- data entry form -----------------------------------------------------

  Widget _buildForm(ColorScheme colors, AppLocalizations l10n) {
    return SectionCard(
      title: l10n.lab6FormTitle,
      leading: Icon(Icons.edit_outlined, color: colors.primary),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: AppTextField(
                  label: l10n.lab6Name,
                  controller: _name,
                  textInputAction: TextInputAction.next,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: AppTextField(
                  label: l10n.lab6Surname,
                  controller: _surname,
                  onSubmitted: (_) => _write(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ActionButtons(
            breakpoint: 480,
            children: <Widget>[
              FilledButton.icon(
                onPressed: _write,
                icon: const Icon(Icons.save_outlined),
                label: Text(l10n.lab6Write),
              ),
              FilledButton.tonalIcon(
                onPressed: _loadRecords,
                icon: const Icon(Icons.refresh),
                label: Text(l10n.lab6Read),
              ),
              OutlinedButton.icon(
                onPressed: _clear,
                icon: const Icon(Icons.delete_sweep_outlined),
                label: Text(l10n.lab6Clear),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            l10n.lab6SwipeHint,
            style: TextStyle(fontSize: 12, color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  // --- records -------------------------------------------------------------

  Widget _buildRecordList(ColorScheme colors, AppLocalizations l10n) {
    final Widget content;
    if (_loading) {
      content = const Padding(
        padding: EdgeInsets.symmetric(vertical: 26),
        child: LoadingView(),
      );
    } else if (_error != null) {
      content = Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: ErrorStateView(message: _error!, onRetry: _loadRecords),
      );
    } else if (_records.isEmpty) {
      content = EmptyStateView(
        title: l10n.lab6Empty,
        icon: Icons.table_chart_outlined,
      );
    } else {
      content = ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 460),
        child: ListView.separated(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const ClampingScrollPhysics(),
          itemCount: _records.length,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (BuildContext context, int index) =>
              _RecordTile(
                person: _records[index],
                onEdit: _edit,
                onDelete: _delete,
              ),
        ),
      );
    }

    return SectionCard(
      title: l10n.lab6ListTitle,
      leading: Icon(Icons.list_alt, color: colors.primary),
      trailing: StatusChip(
        label: l10n.lab6RecordCount(_records.length),
        icon: Icons.dns_outlined,
        tone: _records.isEmpty ? 0 : 1,
      ),
      child: content,
    );
  }

  // --- extra SharedPreferences value ---------------------------------------

  Widget _buildExtraSection(ColorScheme colors, AppLocalizations l10n) {
    // Collapsed by default: it is an extra task, not the main workflow.
    return Card(
      margin: EdgeInsets.zero,
      child: ExpansionTile(
        leading: Icon(Icons.save_alt, color: colors.primary),
        title: Text(
          l10n.lab6ExtraTitle,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
        shape: const Border(),
        collapsedShape: const Border(),
        tilePadding: const EdgeInsets.symmetric(horizontal: 16),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: AppTextField(
                  label: l10n.lab6ExtraKey,
                  controller: _extraKey,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: AppTextField(
                  label: l10n.lab6ExtraValue,
                  controller: _extraValue,
                  onSubmitted: (_) => _saveExtra(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.tonalIcon(
              onPressed: _saveExtra,
              icon: const Icon(Icons.save_outlined),
              label: Text(l10n.lab6ExtraSave),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            _extraDisplay ?? l10n.lab6ExtraEmpty,
            style: TextStyle(
              fontSize: 12.5,
              height: 1.4,
              color: _extraDisplay == null
                  ? colors.onSurfaceVariant
                  : colors.tertiary,
            ),
          ),
        ],
      ),
    );
  }
}

class _RecordTile extends StatelessWidget {
  const _RecordTile({
    required this.person,
    required this.onEdit,
    required this.onDelete,
  });

  final Person person;
  final ValueChanged<Person> onEdit;
  final ValueChanged<Person> onDelete;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;

    return Dismissible(
      key: ValueKey<int>(person.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsetsDirectional.only(end: 18),
        decoration: BoxDecoration(
          color: colors.errorContainer,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(Icons.delete_outline, color: colors.onErrorContainer),
      ),
      onDismissed: (_) => onDelete(person),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: colors.surfaceContainerHighest.withValues(alpha: 0.55),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: <Widget>[
            CircleAvatar(
              radius: 15,
              backgroundColor: colors.primaryContainer,
              foregroundColor: colors.onPrimaryContainer,
              child: Text(
                '${person.id}',
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                person.fullName,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              ),
            ),
            Semantics(
              button: true,
              label: context.l10n.lab6EditRecord,
              child: IconButton(
                onPressed: () => onEdit(person),
                icon: const Icon(Icons.edit_outlined),
                tooltip: context.l10n.lab6EditRecord,
                iconSize: 20,
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              ),
            ),
            Semantics(
              button: true,
              label: context.l10n.lab6DeleteRecord,
              child: IconButton(
                onPressed: () => onDelete(person),
                icon: const Icon(Icons.close),
                tooltip: context.l10n.lab6DeleteRecord,
                iconSize: 20,
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Small edit dialog: `db.update()` needs both values, so it returns a
/// [Person] and lets the screen run the query.
class _EditRecordDialog extends StatefulWidget {
  const _EditRecordDialog({required this.person});

  final Person person;

  @override
  State<_EditRecordDialog> createState() => _EditRecordDialogState();
}

class _EditRecordDialogState extends State<_EditRecordDialog> {
  late final TextEditingController _name =
      TextEditingController(text: widget.person.name);
  late final TextEditingController _surname =
      TextEditingController(text: widget.person.surname);
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _surname.dispose();
    super.dispose();
  }

  void _submit() {
    final String name = _name.text.trim();
    final String surname = _surname.text.trim();
    if (name.isEmpty || surname.isEmpty) {
      setState(() => _error = context.l10n.lab6Required);
      return;
    }
    Navigator.of(context).pop(
      Person(id: widget.person.id, name: name, surname: surname),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AlertDialog(
      title: Text(l10n.lab6EditTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            AppTextField(
              label: l10n.lab6Name,
              controller: _name,
              autofocus: true,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 12),
            AppTextField(
              label: l10n.lab6Surname,
              controller: _surname,
              onSubmitted: (_) => _submit(),
            ),
            if (_error != null) ...<Widget>[
              const SizedBox(height: 8),
              Text(
                _error!,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.error,
                  fontSize: 12.5,
                ),
              ),
            ],
          ],
        ),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(l10n.lab6Update),
        ),
      ],
    );
  }
}
