import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:moviesapproute/data/model/movie_list/Movies.dart';
import '../model/movie_details/MovieDetailsResponce.dart';
import '../model/movie_list/MovieResponce.dart';
import '../model/movie_suggestins/MovieSuggestionResponce.dart';
import '../model/movie_suggestins/Movie.dart';

class ApiService {
  static const String baseUrl = "yts.lt";
  static const String movieDetailsEndPoint = "/api/v2/movie_details.json";
  static const String moviesEndPoint = "/api/v2/list_movies.json";
  static const String suggestionsEndPoint = "/api/v2/movie_suggestions.json";

  // Get all movies
  static Future<List<Movies>?> getMovies() async {
    Uri uri = Uri.https(baseUrl, moviesEndPoint);

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      MoviesResponce moviesRes = MoviesResponce.fromJson(json);
      return moviesRes.data?.movies ?? [];
    } else {
      throw Exception("Failed to fetch movies.");
    }
  }

  // Get movie details
  Future<MovieDetailsResponse> getMovieDetails(int movieId) async {
    Uri uri = Uri.https(baseUrl, movieDetailsEndPoint, {
      "movie_id": movieId.toString(),
    });

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      var jsonData = jsonDecode(response.body);
      return MovieDetailsResponse.fromJson(jsonData);
    } else {
      throw Exception("Failed to fetch movie details");
    }
  }

  // Movie suggestions
  Future<List<Movie>?> getMovieSuggestions(int movieId) async {
    Uri uri = Uri.https(baseUrl, suggestionsEndPoint, {
      "movie_id": movieId.toString(),
    });

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      final data = jsonData["data"];

      if (data == null) return [];

      if (data["movies"] != null) {
        return (data["movies"] as List)
            .map((e) => Movie.fromJson(e))
            .toList();
      }

      return [];
    } else {
      throw Exception("Failed to fetch movie suggestions");
    }
  }

  // Pagination
  Future<List<Movies>?> getMoviesByPage({int page = 1, int limit = 20}) async {
    Uri uri = Uri.https(baseUrl, moviesEndPoint, {
      "page": page.toString(),
      "limit": limit.toString(),
    });

    final response = await http.get(uri);
    if (response.statusCode == 200) {
      var jsonData = jsonDecode(response.body);
      MoviesResponce moviesRes = MoviesResponce.fromJson(jsonData);
      return moviesRes.data?.movies ?? [];
    } else {
      throw Exception("Failed to fetch paginated movies");
    }
  }

  // Search movies
  static Future<List<Movies>?> searchMovies(String query) async {
    Uri uri = Uri.https(baseUrl, moviesEndPoint, {
      "query_term": query,
    });

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      var json = jsonDecode(response.body);
      MoviesResponce res = MoviesResponce.fromJson(json);
      return res.data?.movies ?? [];
    } else {
      throw Exception("Failed to search movies.");
    }
  }
}
