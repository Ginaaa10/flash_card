// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compare_term_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CompareTermImpl _$$CompareTermImplFromJson(Map<String, dynamic> json) =>
    _$CompareTermImpl(
      id: json['id'] as String,
      word: json['word'] as String? ?? '',
      reading: json['reading'] as String? ?? '',
      cells:
          (json['cells'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      colorIndex: (json['colorIndex'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$CompareTermImplToJson(_$CompareTermImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'word': instance.word,
      'reading': instance.reading,
      'cells': instance.cells,
      'colorIndex': instance.colorIndex,
    };
