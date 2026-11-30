import 'package:freezed_annotation/freezed_annotation.dart';

part 'compare_term_model.freezed.dart';
part 'compare_term_model.g.dart';

/// One word/term of a comparison card ("的" in a 的 / 地 / 得 card).
///
/// [cells] holds one value per row of [FlashcardModel.compareRows]. The two
/// lists are kept the same length so every term stays aligned with the row
/// headers; use [normalized] whenever the row count changes.
@freezed
class CompareTerm with _$CompareTerm {
  const CompareTerm._();

  const factory CompareTerm({
    required String id,
    @Default('') String word,
    @Default('') String reading,
    @Default([]) List<String> cells,
    @Default(0) int colorIndex,
  }) = _CompareTerm;

  factory CompareTerm.fromJson(Map<String, dynamic> json) =>
      _$CompareTermFromJson(json);

  /// [cells] resized to [rowCount]: missing values are padded with empty
  /// strings and extra values are dropped.
  List<String> cellsFor(int rowCount) {
    if (cells.length == rowCount) return cells;
    if (cells.length > rowCount) return cells.sublist(0, rowCount);
    return [...cells, ...List<String>.filled(rowCount - cells.length, '')];
  }

  /// This term with [cells] resized to [rowCount].
  CompareTerm normalized(int rowCount) =>
      cells.length == rowCount ? this : copyWith(cells: cellsFor(rowCount));
}
