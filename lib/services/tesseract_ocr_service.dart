import 'dart:io';
import 'package:flutter_tesseract_ocr/flutter_tesseract_ocr.dart';
import '../models/ocr_result.dart';
import 'hocr_parser.dart';
import 'image_downscaler.dart';
import 'ocr_service.dart';
import 'tessdata_loader.dart';

class TesseractOcrService implements OcrService {
  @override
  Future<OcrResult> recognize(File image, {required List<String> langs}) async {
    final lang = langs.isEmpty ? 'eng' : langs.join('+');
    final prepared = await downscaleIfNeeded(image);
    await warmUpTessData();
    final sw = Stopwatch()..start();
    final hocr = await FlutterTesseractOcr.extractHocr(
      prepared.path,
      language: lang,
    );
    sw.stop();
    final parsed = parseHocr(hocr);
    return OcrResult(
      text: parsed.text,
      averageConfidence: parsed.averageConfidence,
      words: parsed.words,
      processingTime: sw.elapsed,
      rawOutput: hocr,
    );
  }
}
