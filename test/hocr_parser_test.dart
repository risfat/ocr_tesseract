import 'package:flutter_test/flutter_test.dart';
import 'package:ocr_tesseract/services/hocr_parser.dart';

const _hocr = '''
<div class='ocr_page'>
 <span class='ocrx_word' title='bbox 1 2 3 4; x_wconf 90'>Hello</span>
 <span class='ocrx_word' title='bbox 5 6 7 8; x_wconf 80'>World</span>
</div>
''';

void main() {
  test('parses words, confidences, average and joined text', () {
    final r = parseHocr(_hocr);
    expect(r.words.map((w) => w.word).toList(), ['Hello', 'World']);
    expect(r.words.map((w) => w.confidence).toList(), [90.0, 80.0]);
    expect(r.averageConfidence, 85.0);
    expect(r.text, 'Hello World');
  });

  test('word without x_wconf is skipped from confidence but kept in text', () {
    const h = "<span class='ocrx_word' title='bbox 1 2 3 4'>Hi</span>";
    final r = parseHocr(h);
    expect(r.text, 'Hi');
    expect(r.words, isEmpty);
    expect(r.averageConfidence, isNull);
  });

  test('empty input yields empty text and null average', () {
    final r = parseHocr('');
    expect(r.text, '');
    expect(r.words, isEmpty);
    expect(r.averageConfidence, isNull);
  });
}
