import 'dart:io';
import '../models/ocr_result.dart';

abstract class OcrService {
  Future<OcrResult> recognize(File image, {required List<String> langs});
}
