import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'termux_method_channel.dart';

abstract class TermuxPlatform extends PlatformInterface {
  /// Constructs a TermuxPlatform.
  TermuxPlatform() : super(token: _token);

  static final Object _token = Object();

  static TermuxPlatform _instance = MethodChannelTermux();

  /// The default instance of [TermuxPlatform] to use.
  ///
  /// Defaults to [MethodChannelTermux].
  static TermuxPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [TermuxPlatform] when
  /// they register themselves.
  static set instance(TermuxPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
