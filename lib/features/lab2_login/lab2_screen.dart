import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/context_extensions.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/lab_scaffold.dart';
import '../../core/widgets/section_card.dart';
import '../../core/widgets/students_banner.dart';

/// Lab 2 - "Authorization with login and password".
///
/// Android counterpart: `MainActivity` from the lab sheet with the
/// `edit_user` / `edit_password` fields and the `button_login` button.
/// The Kotlin `Login(view)` function compares both values with "admin";
/// every wrong (or empty) answer decrements
/// `numberOfRemainingLoginAttempts` and, after three failures, the button
/// is disabled and the `login_locked` TextView turns red with
/// "The entrance is blocked!!!".
class Lab2Screen extends ConsumerStatefulWidget {
  const Lab2Screen({super.key});

  @override
  ConsumerState<Lab2Screen> createState() => _Lab2ScreenState();
}

class _Lab2ScreenState extends ConsumerState<Lab2Screen> {
  /// The credentials hardcoded by the lab sheet (`MainActivity.kt`).
  static const String _correctUser = 'admin';
  static const String _correctPassword = 'admin';

  /// `private var numberOfRemainingLoginAttempts = 3` in the Kotlin code.
  static const int _maxAttempts = 3;

  final TextEditingController _user = TextEditingController();
  final TextEditingController _password = TextEditingController();

  /// Attempts left before the entrance is locked.
  int _remaining = _maxAttempts;

  /// The attempts row stays invisible until the first error, exactly like
  /// `android:visibility="invisible"` in the original layout.
  bool _failedOnce = false;

  /// True once [_remaining] reaches 0: the Login button is disabled.
  bool _blocked = false;

  @override
  void dispose() {
    _user.dispose();
    _password.dispose();
    super.dispose();
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  /// The `fun Login(view: View)` handler of the Kotlin sheet.
  void _login() {
    final bool correct = _user.text.trim() == _correctUser &&
        _password.text.trim() == _correctPassword;

    if (correct) {
      // Toast "Login completed!" + startActivity(Intent(this, Second::class.java))
      _snack(context.l10n.lab2LoggedIn);
      context.push(Routes.lab2Success);
      return;
    }

    // Toast "Wrong data!" + numberOfRemainingLoginAttempts--
    setState(() {
      _failedOnce = true;
      _remaining--;
      if (_remaining <= 0) {
        _remaining = 0;
        _blocked = true;
      }
    });
    _snack(context.l10n.lab2WrongData);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ColorScheme colors = Theme.of(context).colorScheme;
    final settings = ref.watch(settingsProvider);

    return LabScaffold(
      heroTag: 'lab2',
      icon: Icons.login_outlined,
      title: l10n.lab2Title,
      subtitle: l10n.lab2Subtitle,
      studyRoute: Routes.lab2Study,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // The sheet asks for a student surname on the welcome screen.
          StudentsBanner(names: settings.studentList),
          const SizedBox(height: 16),

          SectionCard(
            title: l10n.lab2Authorization,
            leading:
                Icon(Icons.lock_outline, size: 20, color: colors.primary),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                // --- edit_user ------------------------------------------------
                AppTextField(
                  label: l10n.lab2User,
                  hint: l10n.lab2UserHint,
                  controller: _user,
                  enabled: !_blocked,
                  autofocus: true,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 12),

                // --- edit_password (inputType="textPassword") -----------------
                AppTextField(
                  label: l10n.password,
                  hint: l10n.lab2PasswordHint,
                  controller: _password,
                  obscureText: true,
                  enabled: !_blocked,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) {
                    if (!_blocked) _login();
                  },
                ),
                const SizedBox(height: 14),

                // --- attempts + number_of_attempts (hidden until 1st error) ----
                if (_failedOnce) ...<Widget>[
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: colors.tertiaryContainer,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: <Widget>[
                        Icon(Icons.refresh_rounded,
                            size: 18, color: colors.onTertiaryContainer),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            l10n.lab2AttemptsCount(_remaining),
                            style: TextStyle(
                              color: colors.onTertiaryContainer,
                              fontWeight: FontWeight.w700,
                              fontSize: 13.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                ],

                // --- messages: "Wrong data!" / "The entrance is blocked!!!" ---
                if (_blocked)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                    decoration: BoxDecoration(
                      color: colors.errorContainer,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      l10n.lab2Blocked,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: colors.onErrorContainer,
                        fontWeight: FontWeight.w800,
                        fontSize: 14.5,
                      ),
                    ),
                  )
                else if (_failedOnce)
                  Text(
                    l10n.lab2WrongData,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: colors.error,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                if (_failedOnce) const SizedBox(height: 14),

                // --- button_login --------------------------------------------
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    // login.isEnabled = false when the attempts run out.
                    onPressed: _blocked ? null : _login,
                    icon: const Icon(Icons.login_rounded),
                    label: Text(l10n.lab2Login),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.lab2CredentialsHint,
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: colors.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
