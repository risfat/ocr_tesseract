import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:ocr_tesseract/services/image_downscaler.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class _FakePathProvider extends PathProviderPlatform with MockPlatformInterfaceMixin {
  final String dir;
  _FakePathProvider(this.dir);
  @override
  Future<String?> getTemporaryPath() async => dir;
}

File _writePng(String path, int w, int h) {
  final image = img.Image(width: w, height: h);
  File(path).writeAsBytesSync(img.encodePng(image));
  return File(path);
}

void main() {
  late Directory tmp;
  setUp(() {
    tmp = Directory.systemTemp.createTempSync('ds_test');
    PathProviderPlatform.instance = _FakePathProvider(tmp.path);
  });
  tearDown(() => tmp.deleteSync(recursive: true));

  test('large image is downscaled so longest edge == maxEdge', () async {
    final big = _writePng('${tmp.path}/big.png', 3200, 1600);
    final out = await downscaleIfNeeded(big, maxEdge: 1600);
    final decoded = img.decodeImage(out.readAsBytesSync())!;
    expect(decoded.width, 1600);
    expect(decoded.height, 800);
  });

  test('small image is returned unchanged (same path)', () async {
    final small = _writePng('${tmp.path}/small.png', 800, 600);
    final out = await downscaleIfNeeded(small, maxEdge: 1600);
    expect(out.path, small.path);
  });
}
