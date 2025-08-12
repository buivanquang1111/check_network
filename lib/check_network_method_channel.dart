import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'check_network_platform_interface.dart';

/// An implementation of [CheckNetworkPlatform] that uses method channels.
class MethodChannelCheckNetwork extends CheckNetworkPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('check_network');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
  @override
  Future<bool?> isNetworkActive() async{
    return await methodChannel.invokeMethod<bool?>('isNetworkActive');
  }
}
