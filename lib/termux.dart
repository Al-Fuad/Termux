
import 'termux_platform_interface.dart';

class Termux {
  Future<String?> getPlatformVersion() {
    return TermuxPlatform.instance.getPlatformVersion();
  }
}
