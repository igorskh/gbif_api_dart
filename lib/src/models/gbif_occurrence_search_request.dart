class GbifOccurrenceSearchRequest {
  final String status;
  final String occurrenceStatus;
  final int taxonKey;
  final String shuffle;
  final String geometry;

  GbifOccurrenceSearchRequest({
    this.status = 'PUBLISHED',
    this.occurrenceStatus = 'PRESENT',
    required this.taxonKey,
    this.shuffle = '',
    this.geometry = '',
  });

  Map<String, String> toQueryParameters() {
    final params = <String, String>{
      'status': status,
      'occurrenceStatus': occurrenceStatus,
      'taxonKey': taxonKey.toString(),
    };
    if (shuffle.isNotEmpty) {
      params['shuffle'] = shuffle;
    }
    if (geometry.isNotEmpty) {
      params['geometry'] = geometry;
    }
    return params;
  }
}