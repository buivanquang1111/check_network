import 'package:check_network/check_network_platform_interface.dart';

class NetworkCheck {
  NetworkCheck._NetworkCheck();
  static final NetworkCheck instance = NetworkCheck._NetworkCheck();

  Future<bool?> isNetworkActive() async {
    final isConnected = await CheckNetworkPlatform.instance.isNetworkActive();
    print('network_check --- have_internet: $isConnected');
    return isConnected;
  }
}