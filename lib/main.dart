import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'services/tesseract_ocr_service.dart';

void main() => runApp(const OcrApp());

class OcrApp extends StatelessWidget {
  const OcrApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tesseract OCR',
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: HomeScreen(service: TesseractOcrService()),
    );
  }
}
