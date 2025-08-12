import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'check_network_method_channel.dart';

abstract class CheckNetworkPlatform extends PlatformInterface {
  /// Constructs a CheckNetworkPlatform.
  CheckNetworkPlatform() : super(token: _token);

  static final Object _token = Object();

  static CheckNetworkPlatform _instance = MethodChannelCheckNetwork();

  /// The default instance of [CheckNetworkPlatform] to use.
  ///
  /// Defaults to [MethodChannelCheckNetwork].
  static CheckNetworkPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [CheckNetworkPlatform] when
  /// they register themselves.
  static set instance(CheckNetworkPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }

  Future<bool?> isNetworkActive() {
    throw UnimplementedError('isNetworkActive() has not been implemented.');
  }
}
