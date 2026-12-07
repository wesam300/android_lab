import 'package:flutter/material.dart';

import '../../core/services/password_service.dart';
import '../../core/utils/context_extensions.dart';
import '../../core/widgets/app_text_field.dart';

/// "Change Password" dialog: old password + new password typed twice.
///
/// Android counterpart: an `AlertDialog` launched from the lab screen.
class ChangePasswordDialog extends StatefulWidget {
  const ChangePasswordDialog({super.key, required this.passwordService});

  final PasswordService passwordService;

  /// Opens the dialog and returns `true` when the password was changed.
  static Future<bool> open({
    required BuildContext context,
    required PasswordService passwordService,
  }) async {
    final bool? changed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) =>
          ChangePasswordDialog(passwordService: passwordService),
    );
    return changed ?? false;
  }

  @override
  State<ChangePasswordDialog> createState() => _ChangePasswordDialogState();
}

class _ChangePasswordDialogState extends State<ChangePasswordDialog> {
  final TextEditingController _old = TextEditingController();
  final TextEditingController _new = TextEditingController();
  final TextEditingController _confirm = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _old.dispose();
    _new.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _submit() {
    final l10n = context.l10n;
    if (!widget.passwordService.verify(_old.text)) {
      setState(() => _error = l10n.wrongPassword);
      return;
    }
    if (_new.text.trim().isEmpty) {
      setState(() => _error = l10n.passwordEmpty);
      return;
    }
    if (_new.text.trim() != _confirm.text.trim()) {
      setState(() => _error = l10n.passwordsDoNotMatch);
      return;
    }
    widget.passwordService.setPassword(_new.text.trim());
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ColorScheme colors = Theme.of(context).colorScheme;

    return AlertDialog(
      title: Text(l10n.changePassword),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            AppTextField(
              label: l10n.currentPassword,
              controller: _old,
              obscureText: true,
              autofocus: true,
            ),
            const SizedBox(height: 12),
            AppTextField(
              label: l10n.newPassword,
              controller: _new,
              obscureText: true,
            ),
            const SizedBox(height: 12),
            AppTextField(
              label: l10n.confirmPassword,
              controller: _confirm,
              obscureText: true,
              onSubmitted: (_) => _submit(),
            ),
            if (_error != null) ...<Widget>[
              const SizedBox(height: 12),
              Semantics(
                liveRegion: true,
                child: Text(
                  _error!,
                  style: TextStyle(color: colors.error, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ],
        ),
      ),
      actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
