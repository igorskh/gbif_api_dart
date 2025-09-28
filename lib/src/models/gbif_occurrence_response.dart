
import 'package:gbif_api_dart/src/models/gbif_occurrence_item.dart';
import 'package:json_annotation/json_annotation.dart';

part 'gbif_occurrence_response.g.dart';

@JsonSerializable()
class GbifOccurrenceResponse {
  final int offset;
  final int limit;
  final bool endOfRecords;
  final int count;
  final List<GbifOccurrenceItem> results;

  GbifOccurrenceResponse({
    required this.offset,
    required this.limit,
    required this.endOfRecords,
    required this.count,
    required this.results,
  });

  factory GbifOccurrenceResponse.fromJson(Map<String, dynamic> json) => _$GbifOccurrenceResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GbifOccurrenceResponseToJson(this);
}