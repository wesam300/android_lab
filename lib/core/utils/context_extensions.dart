import 'package:flutter/widgets.dart';

import '../../l10n/generated/app_localizations.dart';

/// Convenience accessor so no widget has to import the generated file.
extension L10nContext on BuildContext {
  /// Non-null because `nullable-getter: false` is set in `l10n.yaml`.
  AppLocalizations get l10n => AppLocalizations.of(this);
}
