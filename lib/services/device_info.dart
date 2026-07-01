import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';

Future<String> deviceLabel() async {
  final info = DeviceInfoPlugin();
  if (Platform.isAndroid) {
    final a = await info.androidInfo;
    return '${a.manufacturer} ${a.model} · Android ${a.version.release}';
  }
  if (Platform.isIOS) {
    final i = await info.iosInfo;
    return '${i.name} · iOS ${i.systemVersion}';
  }
  return 'Unknown device';
}
