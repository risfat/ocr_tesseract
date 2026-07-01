import '../models/ocr_result.dart';

class HocrParseResult {
  final String text;
  final List<WordConfidence> words;
  final double? averageConfidence;

  const HocrParseResult(this.text, this.words, this.averageConfidence);
}

final _wordRe = RegExp(
  r"class='ocrx_word'[^>]*title='([^']*)'[^>]*>(.*?)</span>",
  dotAll: true,
);
final _wconfRe = RegExp(r'x_wconf\s+(\d+(?:\.\d+)?)');
final _tagRe = RegExp(r'<[^>]*>');

HocrParseResult parseHocr(String hocr) {
  final words = <WordConfidence>[];
  final texts = <String>[];
  for (final m in _wordRe.allMatches(hocr)) {
    final title = m.group(1) ?? '';
    final raw = (m.group(2) ?? '').replaceAll(_tagRe, '').trim();
    if (raw.isEmpty) continue;
    texts.add(raw);
    final c = _wconfRe.firstMatch(title);
    if (c != null) {
      words.add(WordConfidence(raw, double.parse(c.group(1)!)));
    }
  }
  final avg = words.isEmpty
      ? null
      : words.map((w) => w.confidence).reduce((a, b) => a + b) / words.length;
  return HocrParseResult(texts.join(' '), words, avg);
}
