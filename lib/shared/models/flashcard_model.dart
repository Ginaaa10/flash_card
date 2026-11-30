import 'package:freezed_annotation/freezed_annotation.dart';
import 'compare_term_model.dart';
import 'flashcard_face_model.dart';
import 'stroke_model.dart';

part 'flashcard_model.freezed.dart';
part 'flashcard_model.g.dart';

@freezed
class FlashcardModel with _$FlashcardModel {
  const FlashcardModel._();

  const factory FlashcardModel({
    required String id,
    required String title,
    required List<StrokeModel> frontStrokes,
    required List<StrokeModel> backStrokes,
    @Default('Front') String frontName,
    @Default('Back') String backName,
    String? frontText,
    String? backText,
    String? frontRecognizedText,
    String? backRecognizedText,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default([]) List<String> tags,
    @Default(0) int reviewCount,
    DateTime? lastReviewedAt,
    @Default(false) bool isFavorite,
    String? groupName,
    String? frontBackgroundImage,
    String? backBackgroundImage,
    @Default([]) List<FlashcardFace> extraFaces,
    @Default('solid') String borderStyle,
    @Default(0xFF6366F1) int borderColor,
    @Default(2.0) double borderWidth,
    @Default(16.0) double borderRadius,
    /// 'standard' for a normal flashcard, 'compare' for a comparison card that
    /// shows several words side by side. Old cards default to 'standard'.
    @Default('standard') String layout,
    /// Words being compared, one column each. Free-form: add as many as needed.
    @Default([]) List<CompareTerm> compareTerms,
    /// Row headers of the comparison table, e.g. ['Loại từ', 'Đi với', 'Ví dụ'].
    @Default([]) List<String> compareRows,
    /// One-line rule that summarises the difference between the terms.
    String? compareRule,
    /// Common mistake to avoid, e.g. '跑的快 ❌'.
    String? compareMistake,
  }) = _FlashcardModel;

  factory FlashcardModel.fromJson(Map<String, dynamic> json) => _$FlashcardModelFromJson(json);

  /// Total number of sides, including the built-in Front and Back.
  int get faceCount => 2 + extraFaces.length;

  /// Whether this card is a comparison card instead of a normal flashcard.
  bool get isCompare => layout == 'compare';

  /// [compareTerms] with every `cells` list resized to [compareRows].length.
  ///
  /// The table is only ever rendered row by row, so a term with a different
  /// number of cells would silently shift its values into the wrong rows.
  List<CompareTerm> get alignedCompareTerms {
    final rowCount = compareRows.length;
    return [for (final term in compareTerms) term.normalized(rowCount)];
  }
}
