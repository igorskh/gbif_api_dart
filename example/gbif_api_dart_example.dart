import 'package:gbif_api_dart/gbif_api_dart.dart';
import 'package:gbif_api_dart/src/models/gbif_occurrence_search_request.dart';

String generateRandomStringFromDateTime() {
  final now = DateTime.now();
  final microseconds = now.microsecondsSinceEpoch;

  return microseconds.toRadixString(36);
}

void main() {
  var occurrenceClient = GbifOccurrenceApi();
  final shuffleKey = generateRandomStringFromDateTime();
  print('Generated shuffle key: $shuffleKey');

  final request = GbifOccurrenceSearchRequest(
    taxonKey: 212,
    shuffle: shuffleKey,
    geometry:
        "POLYGON((10.15009 50.03599,12.26485 50.03599,12.26485 52.0772,10.15009 52.0772,10.15009 50.03599))",
  );
  occurrenceClient.search(request).then((response) {
    print('Total occurrences found: ${response.count}');
  });
}
