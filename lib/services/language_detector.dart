import 'package:flutter/services.dart';
import 'package:google_mlkit_language_id/google_mlkit_language_id.dart';
import '../models/language_guess.dart';

const Map<String, String> _names = {
  'en': 'English',
  'bn': 'Bengali',
  'hi': 'Hindi',
  'ar': 'Arabic',
  'sw': 'Swahili',
  'fr': 'French',
  'es': 'Spanish',
  'pt': 'Portuguese',
  'ur': 'Urdu',
  'ta': 'Tamil',
  'te': 'Telugu',
  'zh': 'Chinese',
};

/// Maps a BCP-47 language code to a display name; unknown codes return the code.
String languageName(String code) => _names[code] ?? code;

/// Identifies the dominant language of OCR'd text, on-device via ML Kit.
class TextLanguageDetector {
  Future<LanguageGuess?> identify(String text) async {
    if (text.trim().isEmpty) return null;
    final identifier = LanguageIdentifier(confidenceThreshold: 0.5);
    try {
      final results = await identifier.identifyPossibleLanguages(text);
      if (results.isEmpty) return null;
      final top = results.first;
      if (top.languageTag == 'und') return null;
      return LanguageGuess(
        code: top.languageTag,
        name: languageName(top.languageTag),
        confidence: top.confidence,
      );
    } on PlatformException {
      return null;
    } finally {
      await identifier.close();
    }
  }
}
