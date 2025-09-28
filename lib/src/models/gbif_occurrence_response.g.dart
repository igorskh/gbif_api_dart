// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gbif_occurrence_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GbifOccurrenceResponse _$GbifOccurrenceResponseFromJson(
  Map<String, dynamic> json,
) => GbifOccurrenceResponse(
  offset: (json['offset'] as num).toInt(),
  limit: (json['limit'] as num).toInt(),
  endOfRecords: json['endOfRecords'] as bool,
  count: (json['count'] as num).toInt(),
  results: (json['results'] as List<dynamic>)
      .map((e) => GbifOccurrenceItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GbifOccurrenceResponseToJson(
  GbifOccurrenceResponse instance,
) => <String, dynamic>{
  'offset': instance.offset,
  'limit': instance.limit,
  'endOfRecords': instance.endOfRecords,
  'count': instance.count,
  'results': instance.results,
};
