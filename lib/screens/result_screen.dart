import 'dart:io';
import 'package:flutter/material.dart';
import '../models/language_guess.dart';
import '../models/ocr_result.dart';

class ResultScreen extends StatelessWidget {
  final OcrResult result;
  final String deviceLabel;
  final LanguageGuess? detectedLanguage;
  final File? image;

  const ResultScreen({
    super.key,
    required this.result,
    required this.deviceLabel,
    this.detectedLanguage,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    final conf = result.averageConfidence == null
        ? 'N/A (engine provides no confidence)'
        : '${result.averageConfidence!.toStringAsFixed(1)} %';
    final detected = detectedLanguage == null
        ? 'undetermined'
        : '${detectedLanguage!.name} (${detectedLanguage!.code}) · '
              '${detectedLanguage!.confidence.toStringAsFixed(2)}';
    return Scaffold(
      appBar: AppBar(title: const Text('OCR Result')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (image != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Image.file(image!, height: 160, fit: BoxFit.contain),
              ),
            Wrap(
              spacing: 16,
              runSpacing: 8,
              children: [
                _Metric('Time', '${result.processingTime.inMilliseconds} ms'),
                _Metric('Confidence', conf),
                _Metric('Chars', '${result.text.length}'),
                _Metric(
                  'Words',
                  '${result.text.trim().isEmpty ? 0 : result.text.trim().split(RegExp(r'\s+')).length}',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text('Detected language: $detected'),
            const Divider(height: 32),
            Text(
              'Device: $deviceLabel',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            SelectableText(
              result.text.isEmpty ? '(no text recognized)' : result.text,
              // RTL-aware: right-align when Arabic script is present, else LTR.
              textDirection: RegExp(r'[؀-ۿ]').hasMatch(result.text)
                  ? TextDirection.rtl
                  : TextDirection.ltr,
              style: const TextStyle(fontSize: 18, height: 1.4),
            ),
            const SizedBox(height: 16),
            ExpansionTile(
              title: const Text('Raw engine output'),
              childrenPadding: const EdgeInsets.all(12),
              children: [
                Container(
                  width: double.infinity,
                  constraints: const BoxConstraints(maxHeight: 300),
                  child: SingleChildScrollView(
                    child: SelectableText(
                      result.rawOutput.isEmpty ? '(empty)' : result.rawOutput,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  final String label;
  final String value;
  const _Metric(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelSmall),
        Text(value, style: Theme.of(context).textTheme.titleMedium),
      ],
    );
  }
}
