import 'package:gbif_api_dart/gbif_api_dart.dart';
import 'package:gbif_api_dart/src/models/gbif_occurrence_search_request.dart';
import 'package:test/test.dart';

void main() {
  group('A group of tests', () {
    final client = GbifOccurrenceApi();

    setUp(() {
      // Additional setup goes here.
    });

    test('Search for occurrences by taxon key', () async {
      final request = GbifOccurrenceSearchRequest(taxonKey: 212);

      final resp = await client.search(request);

      expect(resp, isA<GbifOccurrenceResponse>());
      expect(resp.results, isNotEmpty);
    });

    test('Search for occurrences by taxon key and geometry', () async {
      final request = GbifOccurrenceSearchRequest(
        taxonKey: 212,
        geometry:
            "POLYGON((10.15009 50.03599,12.26485 50.03599,12.26485 52.0772,10.15009 52.0772,10.15009 50.03599))",
      );

      final resp = await client.search(request);

      expect(resp, isA<GbifOccurrenceResponse>());
      expect(resp.results, isNotEmpty);
    });
  });
}
