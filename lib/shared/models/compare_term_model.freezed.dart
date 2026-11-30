// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'compare_term_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CompareTerm _$CompareTermFromJson(Map<String, dynamic> json) {
  return _CompareTerm.fromJson(json);
}

/// @nodoc
mixin _$CompareTerm {
  String get id => throw _privateConstructorUsedError;
  String get word => throw _privateConstructorUsedError;
  String get reading => throw _privateConstructorUsedError;
  List<String> get cells => throw _privateConstructorUsedError;
  int get colorIndex => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CompareTermCopyWith<CompareTerm> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompareTermCopyWith<$Res> {
  factory $CompareTermCopyWith(
          CompareTerm value, $Res Function(CompareTerm) then) =
      _$CompareTermCopyWithImpl<$Res, CompareTerm>;
  @useResult
  $Res call(
      {String id,
      String word,
      String reading,
      List<String> cells,
      int colorIndex});
}

/// @nodoc
class _$CompareTermCopyWithImpl<$Res, $Val extends CompareTerm>
    implements $CompareTermCopyWith<$Res> {
  _$CompareTermCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? word = null,
    Object? reading = null,
    Object? cells = null,
    Object? colorIndex = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      word: null == word
          ? _value.word
          : word // ignore: cast_nullable_to_non_nullable
              as String,
      reading: null == reading
          ? _value.reading
          : reading // ignore: cast_nullable_to_non_nullable
              as String,
      cells: null == cells
          ? _value.cells
          : cells // ignore: cast_nullable_to_non_nullable
              as List<String>,
      colorIndex: null == colorIndex
          ? _value.colorIndex
          : colorIndex // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CompareTermImplCopyWith<$Res>
    implements $CompareTermCopyWith<$Res> {
  factory _$$CompareTermImplCopyWith(
          _$CompareTermImpl value, $Res Function(_$CompareTermImpl) then) =
      __$$CompareTermImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String word,
      String reading,
      List<String> cells,
      int colorIndex});
}

/// @nodoc
class __$$CompareTermImplCopyWithImpl<$Res>
    extends _$CompareTermCopyWithImpl<$Res, _$CompareTermImpl>
    implements _$$CompareTermImplCopyWith<$Res> {
  __$$CompareTermImplCopyWithImpl(
      _$CompareTermImpl _value, $Res Function(_$CompareTermImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? word = null,
    Object? reading = null,
    Object? cells = null,
    Object? colorIndex = null,
  }) {
    return _then(_$CompareTermImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      word: null == word
          ? _value.word
          : word // ignore: cast_nullable_to_non_nullable
              as String,
      reading: null == reading
          ? _value.reading
          : reading // ignore: cast_nullable_to_non_nullable
              as String,
      cells: null == cells
          ? _value._cells
          : cells // ignore: cast_nullable_to_non_nullable
              as List<String>,
      colorIndex: null == colorIndex
          ? _value.colorIndex
          : colorIndex // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CompareTermImpl extends _CompareTerm {
  const _$CompareTermImpl(
      {required this.id,
      this.word = '',
      this.reading = '',
      final List<String> cells = const [],
      this.colorIndex = 0})
      : _cells = cells,
        super._();

  factory _$CompareTermImpl.fromJson(Map<String, dynamic> json) =>
      _$$CompareTermImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey()
  final String word;
  @override
  @JsonKey()
  final String reading;
  final List<String> _cells;
  @override
  @JsonKey()
  List<String> get cells {
    if (_cells is EqualUnmodifiableListView) return _cells;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cells);
  }

  @override
  @JsonKey()
  final int colorIndex;

  @override
  String toString() {
    return 'CompareTerm(id: $id, word: $word, reading: $reading, cells: $cells, colorIndex: $colorIndex)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompareTermImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.word, word) || other.word == word) &&
            (identical(other.reading, reading) || other.reading == reading) &&
            const DeepCollectionEquality().equals(other._cells, _cells) &&
            (identical(other.colorIndex, colorIndex) ||
                other.colorIndex == colorIndex));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, word, reading,
      const DeepCollectionEquality().hash(_cells), colorIndex);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CompareTermImplCopyWith<_$CompareTermImpl> get copyWith =>
      __$$CompareTermImplCopyWithImpl<_$CompareTermImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CompareTermImplToJson(
      this,
    );
  }
}

abstract class _CompareTerm extends CompareTerm {
  const factory _CompareTerm(
      {required final String id,
      final String word,
      final String reading,
      final List<String> cells,
      final int colorIndex}) = _$CompareTermImpl;
  const _CompareTerm._() : super._();

  factory _CompareTerm.fromJson(Map<String, dynamic> json) =
      _$CompareTermImpl.fromJson;

  @override
  String get id;
  @override
  String get word;
  @override
  String get reading;
  @override
  List<String> get cells;
  @override
  int get colorIndex;
  @override
  @JsonKey(ignore: true)
  _$$CompareTermImplCopyWith<_$CompareTermImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
