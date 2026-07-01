import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ocr_tesseract/models/ocr_result.dart';
import 'package:ocr_tesseract/services/ocr_service.dart';
import 'package:ocr_tesseract/screens/home_screen.dart';

class _FakeOcrService implements OcrService {
  @override
  Future<OcrResult> recognize(File image, {required List<String> langs}) async {
    return const OcrResult(
      text: 'fake text',
      averageConfidence: 77.0,
      words: [WordConfidence('fake', 77.0)],
      processingTime: Duration(milliseconds: 5),
      rawOutput: '<div>fake hocr</div>',
    );
  }
}

void main() {
  testWidgets('home renders language chips and both capture buttons', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: HomeScreen(service: _FakeOcrService())),
    );
    // A representative language chip and both actions are present.
    expect(find.text('Bengali'), findsOneWidget);
    expect(find.text('Camera'), findsOneWidget);
    expect(find.text('Gallery'), findsOneWidget);
  });
}
