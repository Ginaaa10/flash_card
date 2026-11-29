import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Supplies a bundled CJK fallback font.
///
/// Flutter web (CanvasKit) has no access to the operating system's fonts: when a
/// character is missing it downloads a Noto font from `fonts.gstatic.com` at
/// runtime. When that request fails (blocked network, weak connection, in-app
/// browser/WebView) the text is still stored correctly but is painted blank,
/// which looks exactly like the text was lost.
///
/// The font is shipped as a plain asset (not under `flutter: fonts:`) so it is
/// *not* downloaded by every visitor at startup. It is registered on demand,
/// the first time CJK text is about to be shown or typed.
class CjkFontService {
  CjkFontService._();

  /// Family name used by the theme's `fontFamilyFallback` and by [FontLoader].
  static const String family = 'NotoSansSC';

  /// Subset of Noto Sans SC: Latin punctuation, CJK punctuation, kana,
  /// full-width forms and the CJK Unified Ideographs block.
  static const String assetPath = 'assets/fonts/NotoSansSC-CJK.ttf';

  /// Bumped whenever the font finishes loading so the app can re-layout text.
  static final ValueNotifier<int> revision = ValueNotifier<int>(0);

  static bool _loaded = false;
  static Future<void>? _loading;

  static bool get isLoaded => _loaded;

  /// Matches Han, kana, Hangul and CJK/full-width punctuation.
  static final RegExp _cjkPattern = RegExp(
    r'[\u2E80-\u303F\u3040-\u30FF\u3400-\u4DBF\u4E00-\u9FFF'
    r'\uAC00-\uD7AF\uF900-\uFAFF\uFE30-\uFE4F\uFF00-\uFFEF]',
  );

  static bool containsCjk(String? text) {
    if (text == null || text.isEmpty) return false;
    return _cjkPattern.hasMatch(text);
  }

  /// Loads the font if [text] needs it. Safe to call from `build`.
  static void warmUpIfNeeded(String? text) {
    if (_loaded || _loading != null) return;
    if (containsCjk(text)) warmUp();
  }

  /// Starts loading in the background without blocking the caller.
  static void warmUp() {
    if (_loaded) return;
    unawaited(load());
  }

  /// Loads and registers the font. Safe to call repeatedly.
  static Future<void> load() {
    if (_loaded) return Future<void>.value();
    return _loading ??= _load();
  }

  static Future<void> _load() async {
    try {
      final data = await rootBundle.load(assetPath);
      final loader = FontLoader(family)..addFont(Future<ByteData>.value(data));
      await loader.load();
      _loaded = true;
      revision.value++;
      debugPrint('CJK fallback font loaded');
    } catch (error) {
      // Let a later attempt retry (e.g. a transient network failure).
      _loading = null;
      debugPrint('CJK fallback font failed to load: $error');
    }
  }
}
