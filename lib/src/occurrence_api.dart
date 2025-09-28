import 'dart:convert';

import 'package:gbif_api_dart/gbif_api_dart.dart';
import 'package:gbif_api_dart/src/models/gbif_occurrence_search_request.dart';
import 'package:http/http.dart' as http;

class GbifOccurrenceApi {
  Future<GbifOccurrenceResponse> search(GbifOccurrenceSearchRequest request) async {
    final baseURL = 'https://api.gbif.org/v1/occurrence/search';
    final queryParameters = request.toQueryParameters();
    final uri = Uri.parse(baseURL).replace(queryParameters: queryParameters);


    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final jsonResponse = response.body;
      return GbifOccurrenceResponse.fromJson(jsonDecode(jsonResponse));
    } else {
      throw Exception('Failed to load occurrences: ${response.statusCode}');
    }
  }
}


