import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/device_info.dart';
import '../services/ocr_service.dart';
import 'result_screen.dart';

const _langs = <String, String>{
  'eng': 'English',
  'ben': 'Bengali',
  'hin': 'Hindi',
  'ara': 'Arabic',
  'fra': 'French',
  'swa': 'Swahili',
};

class HomeScreen extends StatefulWidget {
  final OcrService service;
  const HomeScreen({super.key, required this.service});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _selected = <String>{'eng'};
  final _picker = ImagePicker();
  bool _busy = false;

  Future<void> _run(ImageSource source) async {
    if (_selected.isEmpty || _busy) return;
    setState(() => _busy = true);
    try {
      final picked = await _picker.pickImage(source: source);
      if (picked == null) return;
      final result = await widget.service.recognize(
        File(picked.path),
        langs: _selected.toList(),
      );
      final label = await deviceLabel();
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            result: result,
            deviceLabel: label,
            image: File(picked.path),
          ),
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('OCR failed: $e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tesseract OCR')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Languages (multi-select):'),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: _langs.entries.map((e) {
                  final on = _selected.contains(e.key);
                  return FilterChip(
                    label: Text(e.value),
                    selected: on,
                    onSelected: (v) => setState(
                      () => v ? _selected.add(e.key) : _selected.remove(e.key),
                    ),
                  );
                }).toList(),
              ),
              const Spacer(),
              if (_busy) const Center(child: CircularProgressIndicator()),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _busy ? null : () => _run(ImageSource.camera),
                      icon: const Icon(Icons.camera_alt),
                      label: const Text('Camera'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _busy ? null : () => _run(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library),
                      label: const Text('Gallery'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
