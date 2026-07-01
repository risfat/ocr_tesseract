import 'package:flutter_test/flutter_test.dart';
import 'package:ocr_tesseract/services/language_detector.dart';

void main() {
  test('maps known BCP-47 codes to display names', () {
    expect(languageName('bn'), 'Bengali');
    expect(languageName('hi'), 'Hindi');
    expect(languageName('ar'), 'Arabic');
    expect(languageName('sw'), 'Swahili');
    expect(languageName('fr'), 'French');
    expect(languageName('en'), 'English');
  });

  test('unknown code falls back to the code itself', () {
    expect(languageName('xx'), 'xx');
    expect(languageName('und'), 'und');
  });
}
