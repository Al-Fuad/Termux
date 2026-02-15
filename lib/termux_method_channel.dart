import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'termux_platform_interface.dart';

/// An implementation of [TermuxPlatform] that uses method channels.
class MethodChannelTermux extends TermuxPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('termux');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
