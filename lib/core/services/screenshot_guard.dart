import 'package:flutter/services.dart';

/// Blocks screenshots / screen recording for the current window.
///
/// Android counterpart: `window.setFlags(WindowManager.LayoutParams.FLAG_SECURE, ...)`
/// executed inside `MainActivity.kt` through a `MethodChannel`.
abstract class ScreenshotGuard {
  Future<void> enable();

  Future<void> disable();
}

class NoopScreenshotGuard implements ScreenshotGuard {
  const NoopScreenshotGuard();

  @override
  Future<void> disable() async {}

  @override
  Future<void> enable() async {}
}

class MethodChannelScreenshotGuard implements ScreenshotGuard {
  const MethodChannelScreenshotGuard({this.channelName = 'android_labs_hub/main'});

  final String channelName;

  Future<void> _setSecure(bool enabled) async {
    try {
      final MethodChannel channel = MethodChannel(channelName);
      await channel.invokeMethod<void>('setSecure', <String, Object>{'enabled': enabled});
    } on PlatformException {
      // Never crash the UI because a native call failed.
    } on MissingPluginException {
      // Running outside Android (unit tests, desktop, web).
    } on Exception {
      // Defensive: an unexpected failure must not surface as a crash.
    }
  }

  @override
  Future<void> enable() => _setSecure(true);

  @override
  Future<void> disable() => _setSecure(false);
}
