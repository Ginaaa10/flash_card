import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flash_card_app/shared/services/cjk_font_service.dart';

void main() {
  test('detects CJK text and ignores Latin text', () {
    expect(CjkFontService.containsCjk('你好世界'), isTrue);
    expect(CjkFontService.containsCjk('中文内容'), isTrue);
    expect(CjkFontService.containsCjk('こんにちは'), isTrue);
    expect(CjkFontService.containsCjk('안녕하세요'), isTrue);
    expect(CjkFontService.containsCjk('Tiếng Việt'), isFalse);
    expect(CjkFontService.containsCjk('hello world'), isFalse);
    expect(CjkFontService.containsCjk(''), isFalse);
    expect(CjkFontService.containsCjk(null), isFalse);
  });

  testWidgets('bundled CJK font asset is present', (tester) async {
    final data = await rootBundle.load(CjkFontService.assetPath);
    expect(data.lengthInBytes, greaterThan(1000000));
  });
}
