import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ocr_tesseract/models/ocr_result.dart';
import 'package:ocr_tesseract/screens/result_screen.dart';

void main() {
  testWidgets('renders text, avg confidence and time', (tester) async {
    const result = OcrResult(
      text: 'Hello World',
      averageConfidence: 85.0,
      words: [WordConfidence('Hello', 90), WordConfidence('World', 80)],
      processingTime: Duration(milliseconds: 250),
    );
    await tester.pumpWidget(const MaterialApp(
      home: ResultScreen(result: result, deviceLabel: 'Test Device'),
    ));
    expect(find.text('Hello World'), findsOneWidget);
    expect(find.textContaining('85.0'), findsOneWidget);
    expect(find.textContaining('250'), findsOneWidget);
    expect(find.textContaining('Test Device'), findsOneWidget);
  });

  testWidgets('shows N/A when confidence is null', (tester) async {
    const result = OcrResult(
      text: 'x',
      averageConfidence: null,
      words: null,
      processingTime: Duration(milliseconds: 10),
    );
    await tester.pumpWidget(const MaterialApp(
      home: ResultScreen(result: result, deviceLabel: 'D'),
    ));
    expect(find.textContaining('N/A'), findsOneWidget);
  });
}
