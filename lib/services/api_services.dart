// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import '../models/movie_model.dart';

// class ApiService {
//   static const String baseUrl = 'https://flutterucinterviewtask.onrender.com/random';

//   static Future<Movie> fetchRandomMovie() async {
//     final response = await http.get(Uri.parse(baseUrl));

//     if (response.statusCode == 200) {
//       final data = json.decode(response.body);
//       return Movie.fromJson(data);
//     } else {
//       throw Exception('Failed to load movie');
//     }
//   }
// }
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie_model.dart';

class ApiService {
  static const String baseUrl = 'https://flutterucinterviewtask.onrender.com/random';

  static Future<Movie> fetchRandomMovie() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return Movie.fromJson(data);
    } else {
      throw Exception('Failed to load movie');
    }
  }
}
