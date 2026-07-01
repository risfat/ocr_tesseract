class LanguageGuess {
  final String code; // BCP-47, e.g. 'bn'
  final String name; // display name, e.g. 'Bengali'
  final double confidence; // 0..1

  const LanguageGuess({
    required this.code,
    required this.name,
    required this.confidence,
  });
}
