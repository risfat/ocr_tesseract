import 'package:flutter_test/flutter_test.dart';
import 'package:ocr_tesseract/main.dart';

void main() {
  testWidgets('OcrApp renders home with auto notice and actions', (
    tester,
  ) async {
    await tester.pumpWidget(const OcrApp());
    expect(find.text('Camera'), findsOneWidget);
    expect(find.text('Gallery'), findsOneWidget);
    expect(find.textContaining('Automatic mode'), findsOneWidget);
  });
}
