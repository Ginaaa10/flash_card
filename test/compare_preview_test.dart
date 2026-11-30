import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flash_card_app/features/flashcard/presentation/widgets/compare_preview.dart';
import 'package:flash_card_app/shared/models/compare_term_model.dart';
import 'package:flash_card_app/shared/models/flashcard_model.dart';

FlashcardModel _card({List<CompareTerm> terms = const [], String? rule}) =>
    FlashcardModel(
      id: 'compare-id',
      title: '易混讯',
      frontStrokes: const [],
      backStrokes: const [],
      createdAt: DateTime(2026, 1, 1),
      updatedAt: DateTime(2026, 1, 1),
      layout: 'compare',
      compareRows: const ['Loại từ', 'Ví dụ'],
      compareRule: rule,
      compareTerms: terms,
    );

Future<void> _pump(WidgetTester tester, FlashcardModel card) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: SizedBox(
          height: 320,
          child: ComparePreview(flashcard: card),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows the first words, an overflow count and the rule',
      (tester) async {
    await _pump(
      tester,
      _card(
        rule: 'Danh từ trước 的',
        terms: const [
          CompareTerm(
              id: 't1', word: '的', reading: 'de', cells: ['trợ từ', '我的书']),
          CompareTerm(
              id: 't2', word: '地', reading: 'de', cells: ['trạng từ', '慢慢地']),
          CompareTerm(
              id: 't3', word: '得', reading: 'de', cells: ['bổ ngữ', '跑得快']),
          CompareTerm(
              id: 't4', word: '之', reading: 'zhī', cells: ['cổ ngữ', '之前']),
        ],
      ),
    );

    expect(find.text('的'), findsOneWidget);
    expect(find.text('地'), findsOneWidget);
    expect(find.text('得'), findsOneWidget);
    // The fourth word is folded into the "+1" counter.
    expect(find.text('之'), findsNothing);
    expect(find.text('+1'), findsOneWidget);
    expect(find.text('Danh từ trước 的'), findsOneWidget);
  });

  testWidgets('falls back to a hint when the card has no words yet',
      (tester) async {
    await _pump(tester, _card());

    expect(find.text('Chưa có từ nào'), findsOneWidget);
  });

  testWidgets('works with more words than the preview limit', (tester) async {
    await _pump(
      tester,
      _card(
        terms: const [
          CompareTerm(id: 't1', word: 'A'),
          CompareTerm(id: 't2', word: 'B'),
          CompareTerm(id: 't3', word: 'C'),
          CompareTerm(id: 't4', word: 'D'),
          CompareTerm(id: 't5', word: 'E'),
        ],
      ),
    );

    expect(find.text('+2'), findsOneWidget);
    expect(find.text('D'), findsNothing);
  });
}
