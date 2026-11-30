// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'flashcard_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FlashcardModel _$FlashcardModelFromJson(Map<String, dynamic> json) {
  return _FlashcardModel.fromJson(json);
}

/// @nodoc
mixin _$FlashcardModel {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  List<StrokeModel> get frontStrokes => throw _privateConstructorUsedError;
  List<StrokeModel> get backStrokes => throw _privateConstructorUsedError;
  String get frontName => throw _privateConstructorUsedError;
  String get backName => throw _privateConstructorUsedError;
  String? get frontText => throw _privateConstructorUsedError;
  String? get backText => throw _privateConstructorUsedError;
  String? get frontRecognizedText => throw _privateConstructorUsedError;
  String? get backRecognizedText => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  int get reviewCount => throw _privateConstructorUsedError;
  DateTime? get lastReviewedAt => throw _privateConstructorUsedError;
  bool get isFavorite => throw _privateConstructorUsedError;
  String? get groupName => throw _privateConstructorUsedError;
  String? get frontBackgroundImage => throw _privateConstructorUsedError;
  String? get backBackgroundImage => throw _privateConstructorUsedError;
  List<FlashcardFace> get extraFaces => throw _privateConstructorUsedError;
  String get borderStyle => throw _privateConstructorUsedError;
  int get borderColor => throw _privateConstructorUsedError;
  double get borderWidth => throw _privateConstructorUsedError;
  double get borderRadius => throw _privateConstructorUsedError;

  /// 'standard' for a normal flashcard, 'compare' for a comparison card that
  /// shows several words side by side. Old cards default to 'standard'.
  String get layout => throw _privateConstructorUsedError;

  /// Words being compared, one column each. Free-form: add as many as needed.
  List<CompareTerm> get compareTerms => throw _privateConstructorUsedError;

  /// Row headers of the comparison table, e.g. ['Loại từ', 'Đi với', 'Ví dụ'].
  List<String> get compareRows => throw _privateConstructorUsedError;

  /// One-line rule that summarises the difference between the terms.
  String? get compareRule => throw _privateConstructorUsedError;

  /// Common mistake to avoid, e.g. '跑的快 ❌'.
  String? get compareMistake => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FlashcardModelCopyWith<FlashcardModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FlashcardModelCopyWith<$Res> {
  factory $FlashcardModelCopyWith(
          FlashcardModel value, $Res Function(FlashcardModel) then) =
      _$FlashcardModelCopyWithImpl<$Res, FlashcardModel>;
  @useResult
  $Res call(
      {String id,
      String title,
      List<StrokeModel> frontStrokes,
      List<StrokeModel> backStrokes,
      String frontName,
      String backName,
      String? frontText,
      String? backText,
      String? frontRecognizedText,
      String? backRecognizedText,
      DateTime createdAt,
      DateTime updatedAt,
      List<String> tags,
      int reviewCount,
      DateTime? lastReviewedAt,
      bool isFavorite,
      String? groupName,
      String? frontBackgroundImage,
      String? backBackgroundImage,
      List<FlashcardFace> extraFaces,
      String borderStyle,
      int borderColor,
      double borderWidth,
      double borderRadius,
      String layout,
      List<CompareTerm> compareTerms,
      List<String> compareRows,
      String? compareRule,
      String? compareMistake});
}

/// @nodoc
class _$FlashcardModelCopyWithImpl<$Res, $Val extends FlashcardModel>
    implements $FlashcardModelCopyWith<$Res> {
  _$FlashcardModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? frontStrokes = null,
    Object? backStrokes = null,
    Object? frontName = null,
    Object? backName = null,
    Object? frontText = freezed,
    Object? backText = freezed,
    Object? frontRecognizedText = freezed,
    Object? backRecognizedText = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? tags = null,
    Object? reviewCount = null,
    Object? lastReviewedAt = freezed,
    Object? isFavorite = null,
    Object? groupName = freezed,
    Object? frontBackgroundImage = freezed,
    Object? backBackgroundImage = freezed,
    Object? extraFaces = null,
    Object? borderStyle = null,
    Object? borderColor = null,
    Object? borderWidth = null,
    Object? borderRadius = null,
    Object? layout = null,
    Object? compareTerms = null,
    Object? compareRows = null,
    Object? compareRule = freezed,
    Object? compareMistake = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      frontStrokes: null == frontStrokes
          ? _value.frontStrokes
          : frontStrokes // ignore: cast_nullable_to_non_nullable
              as List<StrokeModel>,
      backStrokes: null == backStrokes
          ? _value.backStrokes
          : backStrokes // ignore: cast_nullable_to_non_nullable
              as List<StrokeModel>,
      frontName: null == frontName
          ? _value.frontName
          : frontName // ignore: cast_nullable_to_non_nullable
              as String,
      backName: null == backName
          ? _value.backName
          : backName // ignore: cast_nullable_to_non_nullable
              as String,
      frontText: freezed == frontText
          ? _value.frontText
          : frontText // ignore: cast_nullable_to_non_nullable
              as String?,
      backText: freezed == backText
          ? _value.backText
          : backText // ignore: cast_nullable_to_non_nullable
              as String?,
      frontRecognizedText: freezed == frontRecognizedText
          ? _value.frontRecognizedText
          : frontRecognizedText // ignore: cast_nullable_to_non_nullable
              as String?,
      backRecognizedText: freezed == backRecognizedText
          ? _value.backRecognizedText
          : backRecognizedText // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      tags: null == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      reviewCount: null == reviewCount
          ? _value.reviewCount
          : reviewCount // ignore: cast_nullable_to_non_nullable
              as int,
      lastReviewedAt: freezed == lastReviewedAt
          ? _value.lastReviewedAt
          : lastReviewedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isFavorite: null == isFavorite
          ? _value.isFavorite
          : isFavorite // ignore: cast_nullable_to_non_nullable
              as bool,
      groupName: freezed == groupName
          ? _value.groupName
          : groupName // ignore: cast_nullable_to_non_nullable
              as String?,
      frontBackgroundImage: freezed == frontBackgroundImage
          ? _value.frontBackgroundImage
          : frontBackgroundImage // ignore: cast_nullable_to_non_nullable
              as String?,
      backBackgroundImage: freezed == backBackgroundImage
          ? _value.backBackgroundImage
          : backBackgroundImage // ignore: cast_nullable_to_non_nullable
              as String?,
      extraFaces: null == extraFaces
          ? _value.extraFaces
          : extraFaces // ignore: cast_nullable_to_non_nullable
              as List<FlashcardFace>,
      borderStyle: null == borderStyle
          ? _value.borderStyle
          : borderStyle // ignore: cast_nullable_to_non_nullable
              as String,
      borderColor: null == borderColor
          ? _value.borderColor
          : borderColor // ignore: cast_nullable_to_non_nullable
              as int,
      borderWidth: null == borderWidth
          ? _value.borderWidth
          : borderWidth // ignore: cast_nullable_to_non_nullable
              as double,
      borderRadius: null == borderRadius
          ? _value.borderRadius
          : borderRadius // ignore: cast_nullable_to_non_nullable
              as double,
      layout: null == layout
          ? _value.layout
          : layout // ignore: cast_nullable_to_non_nullable
              as String,
      compareTerms: null == compareTerms
          ? _value.compareTerms
          : compareTerms // ignore: cast_nullable_to_non_nullable
              as List<CompareTerm>,
      compareRows: null == compareRows
          ? _value.compareRows
          : compareRows // ignore: cast_nullable_to_non_nullable
              as List<String>,
      compareRule: freezed == compareRule
          ? _value.compareRule
          : compareRule // ignore: cast_nullable_to_non_nullable
              as String?,
      compareMistake: freezed == compareMistake
          ? _value.compareMistake
          : compareMistake // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FlashcardModelImplCopyWith<$Res>
    implements $FlashcardModelCopyWith<$Res> {
  factory _$$FlashcardModelImplCopyWith(_$FlashcardModelImpl value,
          $Res Function(_$FlashcardModelImpl) then) =
      __$$FlashcardModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      List<StrokeModel> frontStrokes,
      List<StrokeModel> backStrokes,
      String frontName,
      String backName,
      String? frontText,
      String? backText,
      String? frontRecognizedText,
      String? backRecognizedText,
      DateTime createdAt,
      DateTime updatedAt,
      List<String> tags,
      int reviewCount,
      DateTime? lastReviewedAt,
      bool isFavorite,
      String? groupName,
      String? frontBackgroundImage,
      String? backBackgroundImage,
      List<FlashcardFace> extraFaces,
      String borderStyle,
      int borderColor,
      double borderWidth,
      double borderRadius,
      String layout,
      List<CompareTerm> compareTerms,
      List<String> compareRows,
      String? compareRule,
      String? compareMistake});
}

/// @nodoc
class __$$FlashcardModelImplCopyWithImpl<$Res>
    extends _$FlashcardModelCopyWithImpl<$Res, _$FlashcardModelImpl>
    implements _$$FlashcardModelImplCopyWith<$Res> {
  __$$FlashcardModelImplCopyWithImpl(
      _$FlashcardModelImpl _value, $Res Function(_$FlashcardModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? frontStrokes = null,
    Object? backStrokes = null,
    Object? frontName = null,
    Object? backName = null,
    Object? frontText = freezed,
    Object? backText = freezed,
    Object? frontRecognizedText = freezed,
    Object? backRecognizedText = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? tags = null,
    Object? reviewCount = null,
    Object? lastReviewedAt = freezed,
    Object? isFavorite = null,
    Object? groupName = freezed,
    Object? frontBackgroundImage = freezed,
    Object? backBackgroundImage = freezed,
    Object? extraFaces = null,
    Object? borderStyle = null,
    Object? borderColor = null,
    Object? borderWidth = null,
    Object? borderRadius = null,
    Object? layout = null,
    Object? compareTerms = null,
    Object? compareRows = null,
    Object? compareRule = freezed,
    Object? compareMistake = freezed,
  }) {
    return _then(_$FlashcardModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      frontStrokes: null == frontStrokes
          ? _value._frontStrokes
          : frontStrokes // ignore: cast_nullable_to_non_nullable
              as List<StrokeModel>,
      backStrokes: null == backStrokes
          ? _value._backStrokes
          : backStrokes // ignore: cast_nullable_to_non_nullable
              as List<StrokeModel>,
      frontName: null == frontName
          ? _value.frontName
          : frontName // ignore: cast_nullable_to_non_nullable
              as String,
      backName: null == backName
          ? _value.backName
          : backName // ignore: cast_nullable_to_non_nullable
              as String,
      frontText: freezed == frontText
          ? _value.frontText
          : frontText // ignore: cast_nullable_to_non_nullable
              as String?,
      backText: freezed == backText
          ? _value.backText
          : backText // ignore: cast_nullable_to_non_nullable
              as String?,
      frontRecognizedText: freezed == frontRecognizedText
          ? _value.frontRecognizedText
          : frontRecognizedText // ignore: cast_nullable_to_non_nullable
              as String?,
      backRecognizedText: freezed == backRecognizedText
          ? _value.backRecognizedText
          : backRecognizedText // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      tags: null == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      reviewCount: null == reviewCount
          ? _value.reviewCount
          : reviewCount // ignore: cast_nullable_to_non_nullable
              as int,
      lastReviewedAt: freezed == lastReviewedAt
          ? _value.lastReviewedAt
          : lastReviewedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isFavorite: null == isFavorite
          ? _value.isFavorite
          : isFavorite // ignore: cast_nullable_to_non_nullable
              as bool,
      groupName: freezed == groupName
          ? _value.groupName
          : groupName // ignore: cast_nullable_to_non_nullable
              as String?,
      frontBackgroundImage: freezed == frontBackgroundImage
          ? _value.frontBackgroundImage
          : frontBackgroundImage // ignore: cast_nullable_to_non_nullable
              as String?,
      backBackgroundImage: freezed == backBackgroundImage
          ? _value.backBackgroundImage
          : backBackgroundImage // ignore: cast_nullable_to_non_nullable
              as String?,
      extraFaces: null == extraFaces
          ? _value._extraFaces
          : extraFaces // ignore: cast_nullable_to_non_nullable
              as List<FlashcardFace>,
      borderStyle: null == borderStyle
          ? _value.borderStyle
          : borderStyle // ignore: cast_nullable_to_non_nullable
              as String,
      borderColor: null == borderColor
          ? _value.borderColor
          : borderColor // ignore: cast_nullable_to_non_nullable
              as int,
      borderWidth: null == borderWidth
          ? _value.borderWidth
          : borderWidth // ignore: cast_nullable_to_non_nullable
              as double,
      borderRadius: null == borderRadius
          ? _value.borderRadius
          : borderRadius // ignore: cast_nullable_to_non_nullable
              as double,
      layout: null == layout
          ? _value.layout
          : layout // ignore: cast_nullable_to_non_nullable
              as String,
      compareTerms: null == compareTerms
          ? _value._compareTerms
          : compareTerms // ignore: cast_nullable_to_non_nullable
              as List<CompareTerm>,
      compareRows: null == compareRows
          ? _value._compareRows
          : compareRows // ignore: cast_nullable_to_non_nullable
              as List<String>,
      compareRule: freezed == compareRule
          ? _value.compareRule
          : compareRule // ignore: cast_nullable_to_non_nullable
              as String?,
      compareMistake: freezed == compareMistake
          ? _value.compareMistake
          : compareMistake // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FlashcardModelImpl extends _FlashcardModel {
  const _$FlashcardModelImpl(
      {required this.id,
      required this.title,
      required final List<StrokeModel> frontStrokes,
      required final List<StrokeModel> backStrokes,
      this.frontName = 'Front',
      this.backName = 'Back',
      this.frontText,
      this.backText,
      this.frontRecognizedText,
      this.backRecognizedText,
      required this.createdAt,
      required this.updatedAt,
      final List<String> tags = const [],
      this.reviewCount = 0,
      this.lastReviewedAt,
      this.isFavorite = false,
      this.groupName,
      this.frontBackgroundImage,
      this.backBackgroundImage,
      final List<FlashcardFace> extraFaces = const [],
      this.borderStyle = 'solid',
      this.borderColor = 0xFF6366F1,
      this.borderWidth = 2.0,
      this.borderRadius = 16.0,
      this.layout = 'standard',
      final List<CompareTerm> compareTerms = const [],
      final List<String> compareRows = const [],
      this.compareRule,
      this.compareMistake})
      : _frontStrokes = frontStrokes,
        _backStrokes = backStrokes,
        _tags = tags,
        _extraFaces = extraFaces,
        _compareTerms = compareTerms,
        _compareRows = compareRows,
        super._();

  factory _$FlashcardModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FlashcardModelImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  final List<StrokeModel> _frontStrokes;
  @override
  List<StrokeModel> get frontStrokes {
    if (_frontStrokes is EqualUnmodifiableListView) return _frontStrokes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_frontStrokes);
  }

  final List<StrokeModel> _backStrokes;
  @override
  List<StrokeModel> get backStrokes {
    if (_backStrokes is EqualUnmodifiableListView) return _backStrokes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_backStrokes);
  }

  @override
  @JsonKey()
  final String frontName;
  @override
  @JsonKey()
  final String backName;
  @override
  final String? frontText;
  @override
  final String? backText;
  @override
  final String? frontRecognizedText;
  @override
  final String? backRecognizedText;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  @JsonKey()
  final int reviewCount;
  @override
  final DateTime? lastReviewedAt;
  @override
  @JsonKey()
  final bool isFavorite;
  @override
  final String? groupName;
  @override
  final String? frontBackgroundImage;
  @override
  final String? backBackgroundImage;
  final List<FlashcardFace> _extraFaces;
  @override
  @JsonKey()
  List<FlashcardFace> get extraFaces {
    if (_extraFaces is EqualUnmodifiableListView) return _extraFaces;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_extraFaces);
  }

  @override
  @JsonKey()
  final String borderStyle;
  @override
  @JsonKey()
  final int borderColor;
  @override
  @JsonKey()
  final double borderWidth;
  @override
  @JsonKey()
  final double borderRadius;

  /// 'standard' for a normal flashcard, 'compare' for a comparison card that
  /// shows several words side by side. Old cards default to 'standard'.
  @override
  @JsonKey()
  final String layout;

  /// Words being compared, one column each. Free-form: add as many as needed.
  final List<CompareTerm> _compareTerms;

  /// Words being compared, one column each. Free-form: add as many as needed.
  @override
  @JsonKey()
  List<CompareTerm> get compareTerms {
    if (_compareTerms is EqualUnmodifiableListView) return _compareTerms;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_compareTerms);
  }

  /// Row headers of the comparison table, e.g. ['Loại từ', 'Đi với', 'Ví dụ'].
  final List<String> _compareRows;

  /// Row headers of the comparison table, e.g. ['Loại từ', 'Đi với', 'Ví dụ'].
  @override
  @JsonKey()
  List<String> get compareRows {
    if (_compareRows is EqualUnmodifiableListView) return _compareRows;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_compareRows);
  }

  /// One-line rule that summarises the difference between the terms.
  @override
  final String? compareRule;

  /// Common mistake to avoid, e.g. '跑的快 ❌'.
  @override
  final String? compareMistake;

  @override
  String toString() {
    return 'FlashcardModel(id: $id, title: $title, frontStrokes: $frontStrokes, backStrokes: $backStrokes, frontName: $frontName, backName: $backName, frontText: $frontText, backText: $backText, frontRecognizedText: $frontRecognizedText, backRecognizedText: $backRecognizedText, createdAt: $createdAt, updatedAt: $updatedAt, tags: $tags, reviewCount: $reviewCount, lastReviewedAt: $lastReviewedAt, isFavorite: $isFavorite, groupName: $groupName, frontBackgroundImage: $frontBackgroundImage, backBackgroundImage: $backBackgroundImage, extraFaces: $extraFaces, borderStyle: $borderStyle, borderColor: $borderColor, borderWidth: $borderWidth, borderRadius: $borderRadius, layout: $layout, compareTerms: $compareTerms, compareRows: $compareRows, compareRule: $compareRule, compareMistake: $compareMistake)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FlashcardModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            const DeepCollectionEquality()
                .equals(other._frontStrokes, _frontStrokes) &&
            const DeepCollectionEquality()
                .equals(other._backStrokes, _backStrokes) &&
            (identical(other.frontName, frontName) ||
                other.frontName == frontName) &&
            (identical(other.backName, backName) ||
                other.backName == backName) &&
            (identical(other.frontText, frontText) ||
                other.frontText == frontText) &&
            (identical(other.backText, backText) ||
                other.backText == backText) &&
            (identical(other.frontRecognizedText, frontRecognizedText) ||
                other.frontRecognizedText == frontRecognizedText) &&
            (identical(other.backRecognizedText, backRecognizedText) ||
                other.backRecognizedText == backRecognizedText) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.reviewCount, reviewCount) ||
                other.reviewCount == reviewCount) &&
            (identical(other.lastReviewedAt, lastReviewedAt) ||
                other.lastReviewedAt == lastReviewedAt) &&
            (identical(other.isFavorite, isFavorite) ||
                other.isFavorite == isFavorite) &&
            (identical(other.groupName, groupName) ||
                other.groupName == groupName) &&
            (identical(other.frontBackgroundImage, frontBackgroundImage) ||
                other.frontBackgroundImage == frontBackgroundImage) &&
            (identical(other.backBackgroundImage, backBackgroundImage) ||
                other.backBackgroundImage == backBackgroundImage) &&
            const DeepCollectionEquality()
                .equals(other._extraFaces, _extraFaces) &&
            (identical(other.borderStyle, borderStyle) ||
                other.borderStyle == borderStyle) &&
            (identical(other.borderColor, borderColor) ||
                other.borderColor == borderColor) &&
            (identical(other.borderWidth, borderWidth) ||
                other.borderWidth == borderWidth) &&
            (identical(other.borderRadius, borderRadius) ||
                other.borderRadius == borderRadius) &&
            (identical(other.layout, layout) || other.layout == layout) &&
            const DeepCollectionEquality()
                .equals(other._compareTerms, _compareTerms) &&
            const DeepCollectionEquality()
                .equals(other._compareRows, _compareRows) &&
            (identical(other.compareRule, compareRule) ||
                other.compareRule == compareRule) &&
            (identical(other.compareMistake, compareMistake) ||
                other.compareMistake == compareMistake));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        title,
        const DeepCollectionEquality().hash(_frontStrokes),
        const DeepCollectionEquality().hash(_backStrokes),
        frontName,
        backName,
        frontText,
        backText,
        frontRecognizedText,
        backRecognizedText,
        createdAt,
        updatedAt,
        const DeepCollectionEquality().hash(_tags),
        reviewCount,
        lastReviewedAt,
        isFavorite,
        groupName,
        frontBackgroundImage,
        backBackgroundImage,
        const DeepCollectionEquality().hash(_extraFaces),
        borderStyle,
        borderColor,
        borderWidth,
        borderRadius,
        layout,
        const DeepCollectionEquality().hash(_compareTerms),
        const DeepCollectionEquality().hash(_compareRows),
        compareRule,
        compareMistake
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FlashcardModelImplCopyWith<_$FlashcardModelImpl> get copyWith =>
      __$$FlashcardModelImplCopyWithImpl<_$FlashcardModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FlashcardModelImplToJson(
      this,
    );
  }
}

abstract class _FlashcardModel extends FlashcardModel {
  const factory _FlashcardModel(
      {required final String id,
      required final String title,
      required final List<StrokeModel> frontStrokes,
      required final List<StrokeModel> backStrokes,
      final String frontName,
      final String backName,
      final String? frontText,
      final String? backText,
      final String? frontRecognizedText,
      final String? backRecognizedText,
      required final DateTime createdAt,
      required final DateTime updatedAt,
      final List<String> tags,
      final int reviewCount,
      final DateTime? lastReviewedAt,
      final bool isFavorite,
      final String? groupName,
      final String? frontBackgroundImage,
      final String? backBackgroundImage,
      final List<FlashcardFace> extraFaces,
      final String borderStyle,
      final int borderColor,
      final double borderWidth,
      final double borderRadius,
      final String layout,
      final List<CompareTerm> compareTerms,
      final List<String> compareRows,
      final String? compareRule,
      final String? compareMistake}) = _$FlashcardModelImpl;
  const _FlashcardModel._() : super._();

  factory _FlashcardModel.fromJson(Map<String, dynamic> json) =
      _$FlashcardModelImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  List<StrokeModel> get frontStrokes;
  @override
  List<StrokeModel> get backStrokes;
  @override
  String get frontName;
  @override
  String get backName;
  @override
  String? get frontText;
  @override
  String? get backText;
  @override
  String? get frontRecognizedText;
  @override
  String? get backRecognizedText;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  List<String> get tags;
  @override
  int get reviewCount;
  @override
  DateTime? get lastReviewedAt;
  @override
  bool get isFavorite;
  @override
  String? get groupName;
  @override
  String? get frontBackgroundImage;
  @override
  String? get backBackgroundImage;
  @override
  List<FlashcardFace> get extraFaces;
  @override
  String get borderStyle;
  @override
  int get borderColor;
  @override
  double get borderWidth;
  @override
  double get borderRadius;
  @override

  /// 'standard' for a normal flashcard, 'compare' for a comparison card that
  /// shows several words side by side. Old cards default to 'standard'.
  String get layout;
  @override

  /// Words being compared, one column each. Free-form: add as many as needed.
  List<CompareTerm> get compareTerms;
  @override

  /// Row headers of the comparison table, e.g. ['Loại từ', 'Đi với', 'Ví dụ'].
  List<String> get compareRows;
  @override

  /// One-line rule that summarises the difference between the terms.
  String? get compareRule;
  @override

  /// Common mistake to avoid, e.g. '跑的快 ❌'.
  String? get compareMistake;
  @override
  @JsonKey(ignore: true)
  _$$FlashcardModelImplCopyWith<_$FlashcardModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
