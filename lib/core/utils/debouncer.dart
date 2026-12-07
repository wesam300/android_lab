import 'dart:async';

/// Coalesces rapid calls into a single delayed execution.
///
/// Used for "save automatically as the user types" fields (Lab 5) so we do
/// not hit `SharedPreferences` on every keystroke.
class Debouncer {
  Debouncer({this.delay = const Duration(milliseconds: 450)});

  final Duration delay;
  Timer? _timer;

  void call(void Function() action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  /// Runs [action] immediately if a call is still pending.
  void flush(void Function() action) {
    if (_timer?.isActive ?? false) {
      _timer?.cancel();
      action();
    }
  }

  void dispose() {
    _timer?.cancel();
    _timer = null;
  }
}
