class WordConfidence {
  final String word;
  final double confidence; // 0–100

  const WordConfidence(this.word, this.confidence);
}

class OcrResult {
  final String text;
  final double? averageConfidence; // null if engine provides none
  final List<WordConfidence>? words; // null if engine provides none
  final Duration processingTime;
  final String rawOutput; // unprocessed engine payload

  const OcrResult({
    required this.text,
    required this.processingTime,
    required this.rawOutput,
    this.averageConfidence,
    this.words,
  });
}
