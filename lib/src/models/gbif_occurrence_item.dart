import 'package:json_annotation/json_annotation.dart';

part 'gbif_occurrence_item.g.dart';

@JsonSerializable()
class GbifOccurrenceItem {
  final int key;
  final String datasetKey;
  final String publishingOrgKey;
  final String installationKey;
  final String hostingOrganizationKey;
  final String publishingCountry;
  final String protocol;
  final String lastCrawled;
  final String lastParsed;
  final int crawlId;
  final String basisOfRecord;
  final int? individualCount;
  final String occurrenceStatus;
  final int taxonKey;
  final int kingdomKey;
  final int phylumKey;
  final int classKey;
  final int orderKey;
  final int familyKey;
  final int genusKey;
  final int speciesKey;
  final int acceptedTaxonKey;
  final String scientificName;
  final String? scientificNameAuthorship;
  final String acceptedScientificName;
  final String kingdom;
  final String phylum;
  final String order;
  final String family;
  final String genus;
  final String species;
  final String genericName;
  final String specificEpithet;
  final String taxonRank;
  final String taxonomicStatus;
  final String? iucnRedListCategory;
  final double decimalLatitude;
  final double decimalLongitude;
  final String continent;
  final String? stateProvince;
  final int year;
  final int month;
  final int day;
  final String eventDate;
  final int startDayOfYear;
  final int endDayOfYear;
  final List<String> issues;
  final String lastInterpreted;
  final String license;
  final bool isSequenced;
  final bool isInCluster;
  final String? recordedBy;
  final String geodeticDatum;
  @JsonKey(name: 'class')
  final String className;
  final String countryCode;
  final String gbifRegion;
  final String country;
  final String publishedByGbifRegion;
  final String? identifier;
  final String? catalogNumber;
  final String? vernacularName;
  final String? institutionCode;
  final String? taxonConceptID;
  final String? locality;
  final String? county;
  final String? collectionCode;
  final String gbifID;
  final String? occurrenceID;


  GbifOccurrenceItem({
    required this.key,
    required this.datasetKey,
    required this.publishingOrgKey,
    required this.installationKey,
    required this.hostingOrganizationKey,
    required this.publishingCountry,
    required this.protocol,
    required this.lastCrawled,
    required this.lastParsed,
    required this.crawlId,
    required this.basisOfRecord,
    required this.individualCount,
    required this.occurrenceStatus,
    required this.taxonKey,
    required this.kingdomKey,
    required this.phylumKey,
    required this.classKey,
    required this.orderKey,
    required this.familyKey,
    required this.genusKey,
    required this.speciesKey,
    required this.acceptedTaxonKey,
    required this.scientificName,
    required this.scientificNameAuthorship,
    required this.acceptedScientificName,
    required this.kingdom,
    required this.phylum,
    required this.order,
    required this.family,
    required this.genus,
    required this.species,
    required this.genericName,
    required this.specificEpithet,
    required this.taxonRank,
    required this.taxonomicStatus,
    required this.iucnRedListCategory,
    required this.decimalLatitude,
    required this.decimalLongitude,
    required this.continent,
    required this.stateProvince,
    required this.year,
    required this.month,
    required this.day,
    required this.eventDate,
    required this.startDayOfYear,
    required this.endDayOfYear,
    required this.issues,
    required this.lastInterpreted,
    required this.license,
    required this.isSequenced,
    required this.isInCluster,
    required this.recordedBy,
    required this.geodeticDatum,
    required this.className,
    required this.countryCode,
    required this.gbifRegion,
    required this.country,
    required this.publishedByGbifRegion,
    required this.identifier,
    required this.catalogNumber,
    required this.vernacularName,
    required this.institutionCode,
    required this.taxonConceptID,
    required this.locality,
    required this.county,
    required this.collectionCode,
    required this.gbifID,
    required this.occurrenceID,
  });

  
  // From JSON factory
  factory GbifOccurrenceItem.fromJson(Map<String, dynamic> json) => _$GbifOccurrenceItemFromJson(json);

  // To JSON method
  Map<String, dynamic> toJson() => _$GbifOccurrenceItemToJson(this);
}