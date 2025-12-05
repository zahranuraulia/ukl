class BookModel {
  final int id;
  final String title;
  final String publisher;
  final String overview;
  final double voteAverage;
  final String posterPath;
  final String status; // Available atau Borrowed

  BookModel({
    required this.id,
    required this.title,
    required this.publisher,
    required this.overview,
    required this.voteAverage,
    required this.posterPath,
    required this.status,
  });

  factory BookModel.empty() {
    return BookModel(
      id: 0,
      title: '',
      publisher: '',
      overview: '',
      voteAverage: 0.0,
      posterPath: '',
      status: 'Available',
    );
  }

  // Helper function for creating a new instance with optional new values
  BookModel copyWith({
    int? id,
    String? title,
    String? publisher,
    String? overview,
    double? voteAverage,
    String? posterPath,
    String? status,
  }) {
    return BookModel(
      id: id ?? this.id,
      title: title ?? this.title,
      publisher: publisher ?? this.publisher,
      overview: overview ?? this.overview,
      voteAverage: voteAverage ?? this.voteAverage,
      posterPath: posterPath ?? this.posterPath,
      status: status ?? this.status,
    );
  }
}