import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:flash_card_app/shared/models/compare_term_model.dart';
import 'package:flash_card_app/shared/models/flashcard_model.dart';

FlashcardModel _compareCard() => FlashcardModel(
      id: 'compare-id',
      title: '易混淆: 的 / 地 / 得',
      frontStrokes: const [],
      backStrokes: const [],
      createdAt: DateTime(2026, 1, 1),
      updatedAt: DateTime(2026, 1, 1),
      layout: 'compare',
      compareRows: const ['Loại từ', 'Đi với', 'Ví dụ'],
      compareRule: 'Danh từ trước 的, động từ trước 地, mức độ sau 得',
      compareMistake: '跑的快 ❌',
      compareTerms: const [
        CompareTerm(
          id: 't1',
          word: '的',
          reading: 'de',
          cells: ['trợ từ', '+ danh từ', '我的书'],
          colorIndex: 0,
        ),
        CompareTerm(
          id: 't2',
          word: '地',
          reading: 'de',
          cells: ['trạng từ', '+ động từ', '慢慢地'],
          colorIndex: 1,
        ),
        CompareTerm(
          id: 't3',
          word: '得',
          reading: 'de',
          cells: ['bổ ngữ', '+ tính từ', '跑得快'],
          colorIndex: 2,
        ),
      ],
    );

void main() {
  test('compare card round-trips through a Firestore-like JSON payload', () {
    final original = _compareCard();
    final json = original.toJson();

    expect(original.isCompare, isTrue);

    // Firestore only stores plain maps/lists/primitives.
    final storedTerms = json['compareTerms'] as List<dynamic>;
    expect(storedTerms.length, 3);
    expect(storedTerms.first, isA<Map<String, dynamic>>(),
        reason: 'CompareTerm must be converted to a Map for Firestore');

    final restored = FlashcardModel.fromJson(
      jsonDecode(jsonEncode(json)) as Map<String, dynamic>,
    );

    expect(restored.isCompare, isTrue);
    expect(restored.compareRows, ['Loại từ', 'Đi với', 'Ví dụ']);
    expect(
        restored.compareRule, 'Danh từ trước 的, động từ trước 地, mức độ sau 得');
    expect(restored.compareMistake, '跑的快 ❌');
    expect(restored.compareTerms.length, 3);
    expect(restored.compareTerms[1].word, '地');
    expect(restored.compareTerms[1].reading, 'de');
    expect(restored.compareTerms[1].cells, ['trạng từ', '+ động từ', '慢慢地']);
    expect(restored.compareTerms[2].colorIndex, 2);
  });

  test('flashcards saved before comparison cards existed still load', () {
    final legacyJson = {
      'id': 'old-id',
      'title': 'Old card',
      'frontStrokes': <dynamic>[],
      'backStrokes': <dynamic>[],
      'createdAt': '2026-01-01T00:00:00.000',
      'updatedAt': '2026-01-01T00:00:00.000',
    };

    final restored = FlashcardModel.fromJson(legacyJson);

    expect(restored.isCompare, isFalse);
    expect(restored.layout, 'standard');
    expect(restored.compareTerms, isEmpty);
    expect(restored.compareRows, isEmpty);
    expect(restored.compareRule, isNull);
  });

  test('cells are realigned when rows are added or removed', () {
    const term = CompareTerm(
      id: 't1',
      word: '的',
      cells: ['trợ từ', '+ danh từ', '我的书'],
    );

    // Removing a row drops the trailing cell instead of shifting values.
    expect(term.cellsFor(2), ['trợ từ', '+ danh từ']);
    expect(term.normalized(2).cells, ['trợ từ', '+ danh từ']);

    // Adding rows pads with empty strings.
    expect(term.cellsFor(5), ['trợ từ', '+ danh từ', '我的书', '', '']);

    // Unchanged length returns the same term.
    expect(term.normalized(3), same(term));
  });

  test('alignedCompareTerms always matches the row count', () {
    final card = _compareCard().copyWith(
      compareRows: const ['Loại từ', 'Đi với', 'Ví dụ', 'Ghi chú'],
      compareTerms: const [
        CompareTerm(id: 't1', word: '的', cells: ['trợ từ']),
        CompareTerm(
          id: 't2',
          word: '地',
          cells: ['trạng từ', '+ động từ', '慢慢地', 'thường gặp'],
        ),
      ],
    );

    final aligned = card.alignedCompareTerms;
    expect(aligned[0].cells, ['trợ từ', '', '', '']);
    expect(aligned[1].cells.length, 4);
    expect(aligned[1].cells[3], 'thường gặp');
  });
}
