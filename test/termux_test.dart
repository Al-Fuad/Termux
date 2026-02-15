import 'package:flutter_test/flutter_test.dart';
import 'package:termux/termux.dart';
import 'package:termux/termux_platform_interface.dart';
import 'package:termux/termux_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockTermuxPlatform
    with MockPlatformInterfaceMixin
    implements TermuxPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final TermuxPlatform initialPlatform = TermuxPlatform.instance;

  test('$MethodChannelTermux is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelTermux>());
  });

  test('getPlatformVersion', () async {
    Termux termuxPlugin = Termux();
    MockTermuxPlatform fakePlatform = MockTermuxPlatform();
    TermuxPlatform.instance = fakePlatform;

    expect(await termuxPlugin.getPlatformVersion(), '42');
  });
}
