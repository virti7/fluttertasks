// import 'package:flutter/material.dart';
// import '../models/movie_model.dart';
// import '../services/api_services.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   _HomePageState createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   Movie? movie;
//   bool isLoading = false;
//   String? errorMessage;

//   Future<void> loadMovie() async {
//     setState(() {
//       isLoading = true;
//       errorMessage = null;
//     });
//     try {
//       final fetchedMovie = await ApiService.fetchRandomMovie();
//       setState(() {
//         movie = fetchedMovie;
//       });
//     } catch (e) {
//       setState(() {
//         errorMessage = e.toString();
//       });
//     } finally {
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     loadMovie();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final genres = movie?.genreList ?? ['Action', 'Crime'];

//     return Scaffold(
//       backgroundColor: const Color(0xFF1a1a1a),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(height: 20),
//               Text(
//                 movie?.title ?? 'Loading...',
//                 style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 20),
//               Card(
//                 color: const Color(0xFF1E201A),
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     ClipRRect(
//                       borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
//                       child: movie?.poster != null
//                           ? Image.network(movie!.poster, height: 200, width: double.infinity, fit: BoxFit.cover)
//                           : const SizedBox(height: 200),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.all(16),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             children: [
//                               Text('${movie?.year ?? '-'}', style: const TextStyle(color: Colors.white70)),
//                               const SizedBox(width: 16),
//                               Text('${movie?.runtime ?? '-'}', style: const TextStyle(color: Colors.white70)),
//                               const SizedBox(width: 16),
//                               Container(
//                                 padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                                 decoration: BoxDecoration(
//                                   border: Border.all(color: Colors.white54),
//                                   borderRadius: BorderRadius.circular(4),
//                                 ),
//                                 child: Text(movie?.rated ?? '-', style: const TextStyle(color: Colors.white70, fontSize: 12)),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 12),
//                           Row(
//                             children: genres.map((g) => Padding(
//                               padding: const EdgeInsets.only(right: 6),
//                               child: Container(
//                                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//                                 decoration: BoxDecoration(color: const Color(0xFF466026), borderRadius: BorderRadius.circular(20)),
//                                 child: Text(g, style: const TextStyle(color: Colors.white)),
//                               ),
//                             )).toList(),
//                           ),
//                           const SizedBox(height: 12),
//                           Row(
//                             children: [
//                               const Icon(Icons.star, color: Colors.yellow, size: 16),
//                               const SizedBox(width: 4),
//                               Text('${movie?.imdbRating ?? '-'} /10', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
//                               const SizedBox(width: 8),
//                               Text('(${movie?.imdbVotes ?? '-'})', style: const TextStyle(color: Colors.white70, fontSize: 12)),
//                             ],
//                           ),
//                           const SizedBox(height: 12),
//                           Text('Director: ${movie?.director ?? '-'}', style: const TextStyle(color: Colors.white70)),
//                           Text('Writers: ${movie?.writer ?? '-'}', style: const TextStyle(color: Colors.white70)),
//                           const SizedBox(height: 12),
//                           Text(movie?.plot ?? '-', style: const TextStyle(color: Colors.white, height: 1.4)),
//                           const SizedBox(height: 20),
//                           SizedBox(
//                             width: double.infinity,
//                             child: ElevatedButton(
//                               onPressed: isLoading ? null : loadMovie,
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: const Color(0xFFB1D18A),
//                                 padding: const EdgeInsets.symmetric(vertical: 16),
//                                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                               ),
//                               child: Text(isLoading ? 'Loading...' : 'Shuffle', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
//                             ),
//                           ),
//                           if (errorMessage != null) ...[
//                             const SizedBox(height: 10),
//                             Text(errorMessage!, style: const TextStyle(color: Colors.red)),
//                           ],
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import '../services/api_services.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Movie movie;
  bool isLoading = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    // Initial movie: Dark Knight
    movie = Movie(
      title: "The Dark Knight",
      genre: "Action, Crime",
      poster: "assets/darkknight.jpeg",
      year: "2008",
      runtime: "152 min",
      rated: "PG-13",
      imdbRating: "9.0",
      imdbVotes: "2.5M",
      director: "Christopher Nolan",
      writer: "Jonathan Nolan, Christopher Nolan",
      plot: "When the menace known as the Joker wreaks havoc and chaos on the people of Gotham, Batman must accept one of the greatest psychological and physical tests of his ability to fight injustice.",
      language: "English",
      country: "United States",
      awards: "Won 2 Oscars",
      released: "18 Jul 2008",
    );
  }

  Future<void> _shuffleMovie() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final fetchedMovie = await ApiService.fetchRandomMovie();
      setState(() {
        movie = fetchedMovie;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to load movie';
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final genres = movie.genreList;

    return Scaffold(
      backgroundColor: const Color(0xFF1a1a1a),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text(
                movie.title,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Card(
                color: const Color(0xFF1E201A),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius:
                          const BorderRadius.vertical(top: Radius.circular(8)),
                      child: movie.poster.contains('http')
                          ? Image.network(movie.poster,
                              height: 200,
                              width: double.infinity,
                              fit: BoxFit.cover)
                          : Image.asset(movie.poster,
                              height: 200,
                              width: double.infinity,
                              fit: BoxFit.cover),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Year, runtime, rated
                          Row(
                            children: [
                              Text(movie.year,
                                  style: const TextStyle(color: Colors.white70)),
                              const SizedBox(width: 16),
                              Text(movie.runtime,
                                  style: const TextStyle(color: Colors.white70)),
                              const SizedBox(width: 16),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.white54),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(movie.rated,
                                    style: const TextStyle(
                                        color: Colors.white70, fontSize: 12)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          // Genre pills
                          Row(
                            children: genres
                                .map((g) => Padding(
                                      padding: const EdgeInsets.only(right: 6),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 4),
                                        decoration: BoxDecoration(
                                            color: const Color(0xFF466026),
                                            borderRadius:
                                                BorderRadius.circular(20)),
                                        child: Text(g,
                                            style:
                                                const TextStyle(color: Colors.white)),
                                      ),
                                    ))
                                .toList(),
                          ),
                          const SizedBox(height: 12),
                          // IMDB Rating
                          Row(
                            children: [
                              const Icon(Icons.star,
                                  color: Colors.yellow, size: 16),
                              const SizedBox(width: 4),
                              Text('${movie.imdbRating}/10',
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(width: 8),
                              Text('(${movie.imdbVotes})',
                                  style: const TextStyle(
                                      color: Colors.white70, fontSize: 12)),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text('Director: ${movie.director}',
                              style: const TextStyle(color: Colors.white70)),
                          Text('Writers: ${movie.writer}',
                              style: const TextStyle(color: Colors.white70)),
                          const SizedBox(height: 12),
                          Text(movie.plot,
                              style: const TextStyle(
                                  color: Colors.white, height: 1.4)),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: isLoading ? null : _shuffleMovie,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFB1D18A),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8)),
                              ),
                              child: Text(isLoading ? 'Loading...' : 'Shuffle',
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold)),
                            ),
                          ),
                          if (errorMessage != null) ...[
                            const SizedBox(height: 10),
                            Text(errorMessage!,
                                style: const TextStyle(color: Colors.red)),
                          ]
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
