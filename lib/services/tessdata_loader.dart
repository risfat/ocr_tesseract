import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

/// Pre-copies bundled tessdata into the app documents directory so the FIRST
/// timed OCR run isn't inflated by the one-time file copy that
/// flutter_tesseract_ocr performs lazily on its first `extractHocr` call.
/// Idempotent: files already present are skipped, so the plugin's own internal
/// copy becomes a no-op and no work is counted inside the OCR stopwatch.
Future<void> warmUpTessData() async {
  final config = await rootBundle.loadString('assets/tessdata_config.json');
  final files = (jsonDecode(config)['files'] as List).cast<String>();
  final docs = await getApplicationDocumentsDirectory();
  final dir = Directory('${docs.path}/tessdata');
  if (!await dir.exists()) {
    await dir.create(recursive: true);
  }
  for (final f in files) {
    final dest = File('${dir.path}/$f');
    if (await dest.exists()) continue;
    final data = await rootBundle.load('assets/tessdata/$f');
    await dest.writeAsBytes(
      data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
    );
  }
}
