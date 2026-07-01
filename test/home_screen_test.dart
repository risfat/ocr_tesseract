import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ocr_tesseract/models/ocr_result.dart';
import 'package:ocr_tesseract/services/ocr_service.dart';
import 'package:ocr_tesseract/screens/home_screen.dart';

class _FakeOcrService implements OcrService {
  @override
  Future<OcrResult> recognize(File image) async => const OcrResult(
    text: 'fake',
    processingTime: Duration(milliseconds: 1),
    rawOutput: 'fake',
  );
}

void main() {
  testWidgets('home renders auto-mode notice and both capture buttons', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: HomeScreen(service: _FakeOcrService())),
    );
    expect(find.textContaining('Automatic mode'), findsOneWidget);
    expect(find.text('Camera'), findsOneWidget);
    expect(find.text('Gallery'), findsOneWidget);
  });
}
