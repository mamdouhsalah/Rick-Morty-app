import 'package:dio/dio.dart';
import 'package:rick_and_morty/feature/home/model/model.dart';

final Dio dio = Dio();

Future<List<Character>> fetchCharacters() async {
  final response = await dio.get("https://rickandmortyapi.com/api/character");
  final results = response.data["results"] as List;
  return results.map((e) => Character.fromJson(e)).toList();
}

Future<List<LocationModel>> fetchLocations() async {
  final response = await dio.get("https://rickandmortyapi.com/api/location");
  final results = response.data["results"] as List;
  return results.map((e) => LocationModel.fromJson(e)).toList();
}

Future<List<Episode>> fetchEpisodes() async {
  final response = await dio.get("https://rickandmortyapi.com/api/episode");
  final results = response.data["results"] as List;
  return results.map((e) => Episode.fromJson(e)).toList();
}

Future<List<Map<String, dynamic>>> fetchCharacterEpisodes(
    List<String> episodeUrls) async {
  try {
    List<Map<String, dynamic>> tempEpisodes = [];
    for (String url in episodeUrls) {
      final response = await dio.get(url);
      tempEpisodes.add({
        "name": response.data["name"],
        "code": response.data["episode"], 
      });
    }
    return tempEpisodes;
  } catch (e) {
    print("Error fetching episodes: $e");
    return [];
  }
} 