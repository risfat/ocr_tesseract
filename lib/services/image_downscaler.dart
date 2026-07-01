import 'dart:io';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';

Future<File> downscaleIfNeeded(File input, {int maxEdge = 1600}) async {
  final bytes = await input.readAsBytes();
  final decoded = img.decodeImage(bytes);
  if (decoded == null) return input;
  final longest = decoded.width > decoded.height ? decoded.width : decoded.height;
  if (longest <= maxEdge) return input;

  final resized = decoded.width >= decoded.height
      ? img.copyResize(decoded, width: maxEdge)
      : img.copyResize(decoded, height: maxEdge);

  final tmpDir = await getTemporaryPath();
  final out = File('$tmpDir/ocr_downscaled.png');
  await out.writeAsBytes(img.encodePng(resized));
  return out;
}

Future<String> getTemporaryPath() async =>
    (await getTemporaryDirectory()).path;
