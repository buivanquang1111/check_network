import 'package:flutter_test/flutter_test.dart';
import 'package:check_network/check_network.dart';
import 'package:check_network/check_network_platform_interface.dart';
import 'package:check_network/check_network_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockCheckNetworkPlatform
    with MockPlatformInterfaceMixin
    implements CheckNetworkPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final CheckNetworkPlatform initialPlatform = CheckNetworkPlatform.instance;

  test('$MethodChannelCheckNetwork is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelCheckNetwork>());
  });

  test('getPlatformVersion', () async {
    CheckNetwork checkNetworkPlugin = CheckNetwork();
    MockCheckNetworkPlatform fakePlatform = MockCheckNetworkPlatform();
    CheckNetworkPlatform.instance = fakePlatform;

    expect(await checkNetworkPlugin.getPlatformVersion(), '42');
  });
}
