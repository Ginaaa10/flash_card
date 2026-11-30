import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:flash_card_app/features/flashcard/domain/providers/flashcard_provider.dart';
import 'package:flash_card_app/features/flashcard/presentation/screens/compare_editor_screen.dart';
import 'package:flash_card_app/shared/models/compare_term_model.dart';
import 'package:flash_card_app/shared/models/flashcard_model.dart';

/// Records the card that the editor saves instead of hitting Firestore.
class _FakeFlashcardNotifier extends FlashcardNotifier {
  _FakeFlashcardNotifier(List<FlashcardModel> cards) : _cards = cards;

  final List<FlashcardModel> _cards;
  FlashcardModel? saved;

  @override
  Future<void> loadFlashcards() async {
    state = _cards;
  }

  @override
  Future<void> updateFlashcard(FlashcardModel flashcard) async {
    saved = flashcard;
    state = [flashcard];
  }
}

FlashcardModel _emptyCompareCard() => FlashcardModel(
      id: 'c1',
      title: 'Thẻ so sánh',
      frontStrokes: const [],
      backStrokes: const [],
      createdAt: DateTime(2026, 1, 1),
      updatedAt: DateTime(2026, 1, 1),
      layout: 'compare',
      compareRows: const ['Loại từ', 'Đi với', 'Ví dụ'],
      compareTerms: const [
        CompareTerm(id: 't1', colorIndex: 0),
        CompareTerm(id: 't2', colorIndex: 1),
      ],
    );

Finder _fieldsWithHint(String hint) => find.byWidgetPredicate(
      (widget) =>
          widget is TextField &&
          widget.decoration?.hintText == hint &&
          widget.controller != null,
    );

Finder _fieldWithHint(String hint, {int at = 0}) =>
    _fieldsWithHint(hint).at(at);

Future<_FakeFlashcardNotifier> _pumpEditor(
  WidgetTester tester,
  FlashcardModel card,
) async {
  final fake = _FakeFlashcardNotifier([card]);
  final router = GoRouter(
    initialLocation: '/compare-editor/${card.id}',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const Scaffold(body: Text('home')),
      ),
      GoRoute(
        path: '/compare-editor/:id',
        builder: (context, state) =>
            CompareEditorScreen(flashcardId: state.pathParameters['id']!),
      ),
    ],
  );

  await tester.pumpWidget(
    ProviderScope(
      overrides: [flashcardProvider.overrideWith((ref) => fake)],
      child: MaterialApp.router(routerConfig: router),
    ),
  );
  await tester.pumpAndSettle();
  return fake;
}

void main() {
  testWidgets('editor shows one column per term and one field per row',
      (tester) async {
    await _pumpEditor(tester, _emptyCompareCard());

    // Two words, each with a word and a reading field.
    expect(_fieldsWithHint('Từ'), findsNWidgets(2));
    expect(_fieldsWithHint('Phiên âm'), findsNWidgets(2));
    // Three rows x two words.
    expect(_fieldsWithHint('...'), findsNWidgets(6));
    expect(find.text('Loại từ'), findsWidgets);
    expect(find.text('Đi với'), findsWidgets);
    expect(find.text('Ví dụ'), findsWidgets);
  });

  testWidgets('saving stores trimmed words, cells and the rule',
      (tester) async {
    final fake = await _pumpEditor(tester, _emptyCompareCard());

    await tester.enterText(_fieldWithHint('Từ', at: 0), ' 的 ');
    await tester.enterText(_fieldWithHint('Phiên âm', at: 0), 'de');
    await tester.enterText(_fieldWithHint('Từ', at: 1), '地');
    await tester.enterText(_fieldWithHint('Phiên âm', at: 1), 'de');

    // Cells are laid out row by row: row 0 = t1, t2; row 1 = t1, t2; ...
    await tester.enterText(_fieldWithHint('...', at: 0), 'trợ từ');
    await tester.enterText(_fieldWithHint('...', at: 1), 'trạng từ');
    await tester.enterText(_fieldWithHint('...', at: 2), '+ danh từ');
    await tester.enterText(_fieldWithHint('...', at: 3), '+ động từ');
    await tester.enterText(_fieldWithHint('...', at: 4), '我的书');
    await tester.enterText(_fieldWithHint('...', at: 5), '慢慢地');

    await tester.enterText(
      _fieldWithHint('Ví dụ: Danh từ trước 的, động từ trước 地, mức độ sau 得'),
      'Danh từ trước 的',
    );

    await tester.tap(find.byIcon(Icons.check_circle));
    await tester.pumpAndSettle();

    final saved = fake.saved;
    expect(saved, isNotNull);
    expect(saved!.isCompare, isTrue);
    expect(saved.compareRows, ['Loại từ', 'Đi với', 'Ví dụ']);
    expect(saved.compareRule, 'Danh từ trước 的');
    expect(saved.compareTerms.length, 2);
    expect(saved.compareTerms[0].word, '的');
    expect(saved.compareTerms[0].reading, 'de');
    expect(saved.compareTerms[0].cells, ['trợ từ', '+ danh từ', '我的书']);
    expect(saved.compareTerms[1].word, '地');
    expect(saved.compareTerms[1].cells, ['trạng từ', '+ động từ', '慢慢地']);
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('blank terms are dropped when saving', (tester) async {
    final fake = await _pumpEditor(tester, _emptyCompareCard());

    // Only fill the first word; the second one stays completely empty.
    await tester.enterText(_fieldWithHint('Từ', at: 0), '的');
    await tester.enterText(_fieldWithHint('...', at: 0), 'trợ từ');

    await tester.tap(find.byIcon(Icons.check_circle));
    await tester.pumpAndSettle();

    expect(fake.saved?.compareTerms.length, 1);
    expect(fake.saved?.compareTerms.first.word, '的');
  });

  testWidgets('saving an entirely empty table keeps the user on the editor',
      (tester) async {
    final fake = await _pumpEditor(tester, _emptyCompareCard());

    await tester.tap(find.byIcon(Icons.check_circle));
    await tester.pumpAndSettle();

    expect(fake.saved, isNull);
    expect(find.text('Thêm ít nhất một từ để so sánh'), findsOneWidget);
    // Still on the editor, not navigated home.
    expect(find.text('home'), findsNothing);
  });
}
