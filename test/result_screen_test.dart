import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ocr_tesseract/models/language_guess.dart';
import 'package:ocr_tesseract/models/ocr_result.dart';
import 'package:ocr_tesseract/screens/result_screen.dart';

void main() {
  testWidgets(
    'renders text, confidence, time, detected language and raw panel',
    (tester) async {
      const result = OcrResult(
        text: 'Hello World',
        averageConfidence: 85.0,
        words: [WordConfidence('Hello', 90), WordConfidence('World', 80)],
        processingTime: Duration(milliseconds: 250),
        rawOutput: '<div>raw hocr here</div>',
      );
      await tester.pumpWidget(
        const MaterialApp(
          home: ResultScreen(
            result: result,
            deviceLabel: 'Test Device',
            detectedLanguage: LanguageGuess(
              code: 'en',
              name: 'English',
              confidence: 0.99,
            ),
          ),
        ),
      );
      expect(find.text('Hello World'), findsOneWidget);
      expect(find.textContaining('85.0'), findsOneWidget);
      expect(find.textContaining('250'), findsOneWidget);
      expect(find.textContaining('Test Device'), findsOneWidget);
      expect(find.textContaining('English (en)'), findsOneWidget);
      await tester.tap(find.text('Raw engine output'));
      await tester.pumpAndSettle();
      expect(find.textContaining('raw hocr here'), findsOneWidget);
    },
  );

  testWidgets('shows N/A confidence and undetermined language when null', (
    tester,
  ) async {
    const result = OcrResult(
      text: 'x',
      averageConfidence: null,
      words: null,
      processingTime: Duration(milliseconds: 10),
      rawOutput: '',
    );
    await tester.pumpWidget(
      const MaterialApp(
        home: ResultScreen(result: result, deviceLabel: 'D'),
      ),
    );
    expect(find.textContaining('N/A'), findsOneWidget);
    expect(find.textContaining('undetermined'), findsOneWidget);
  });
}
