# ocr_tesseract

An OCR benchmark app using **Tesseract** (fully offline) via the
[`flutter_tesseract_ocr`](https://pub.dev/packages/flutter_tesseract_ocr) plugin.
One of three sibling apps built to compare on-device OCR accuracy, confidence, and
speed across Global South languages, especially on low-end devices.

## What it does

1. Take a photo (camera) or pick an image (gallery).
2. Large images are downscaled (longest edge → 1600 px) to keep low-end devices responsive.
3. OCR runs **automatically over all six bundled languages at once**
   (`eng+ben+hin+ara+fra+swa`) — no language picker.
4. The extracted text is passed through on-device **language identification**
   (ML Kit Language ID) to report the detected language.
5. The **Result** screen shows:
   - the recognized text (RTL-aware for Arabic),
   - **processing time** (ms),
   - **average + per-word confidence** (parsed from Tesseract hOCR `x_wconf`),
   - character / word counts,
   - **Detected language** (name, BCP-47 code, confidence),
   - device model + OS,
   - an expandable **"Raw engine output"** panel showing the raw hOCR HTML.

## Engine & languages

- **Engine:** Tesseract LSTM, offline. `tessdata_fast` traineddata bundled in
  `assets/tessdata/`: English, Bengali, Hindi, Arabic, French, Swahili.
- Recognizes **all six at once**. This is the "automatic" tradeoff: a six-language
  pass is slower and can be slightly less accurate than a single targeted language —
  which is itself part of what this benchmark measures.
- Full per-word **confidence** is available (unlike the ML Kit / native apps).

## Requirements

- Flutter 3.x (Dart 3), stable channel.
- Android `minSdk` = `flutter.minSdkVersion` (24); iOS 13+.
- Camera + photo-library permissions are declared.

## Build & run

```bash
cd ocr_tesseract
flutter pub get
flutter run                 # on a connected device/emulator
# release build:
flutter build apk --release        # Android
flutter build ios --release        # iOS (on macOS)
```

## Tests

```bash
flutter analyze
flutter test
```

Covers the hOCR confidence parser, the image downscaler, the `languageName`
mapping, and the result/home screens (with a fake OCR service).

## On-device smoke test

Automated tests can't exercise the native OCR engine. On a physical device:

1. Print or display a short sample in each language (English, Bengali, Hindi,
   Arabic, French, Swahili).
2. Scan each via camera and gallery.
3. Confirm the Result screen shows recognized text, a non-zero confidence, a
   plausible **Detected language**, and that the **Raw engine output** panel
   contains hOCR markup.
4. Note the **processing time** per language — the first scan warms up tessdata
   before the timer, so timings are comparable run-to-run.

## Known limitations

- Six-language pass is slower than a targeted one (intended tradeoff).
- The Arabic RTL heuristic covers the base Arabic Unicode block (sufficient for
  Tesseract `ara` output).
- Display-only: no ground-truth / CER-WER scoring, no export, no history.

## Related apps

- `../ocr_mlkit` — Google ML Kit (Latin-only, no confidence).
- `../ocr_native` — `flutter_native_ocr` (Android ML Kit v2 / iOS Apple Vision, text-only).
