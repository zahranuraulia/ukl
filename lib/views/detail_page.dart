import 'package:flutter/material.dart';
import 'package:ukl_xirpl7/modal/book_modal.dart';
import 'dart:io';

const Color primaryDark = Color(0xFF191834);
const Color secondaryMedium = Color(0xFF26b7cd);
const Color accentColor = Color(0xFF61bdaf);

class DetailPage extends StatefulWidget {
  final BookModel book;

  const DetailPage({super.key, required this.book});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isFavorite = false;
  late double currentRating;

  @override
  void initState() {
    super.initState();
    currentRating = widget.book.voteAverage.toDouble();

    if (currentRating > 5.0) currentRating = 5.0;
    if (currentRating < 1.0) currentRating = 1.0;
  }

  void _rateBook(double newRating) {
    setState(() {
      currentRating = newRating;
    });

    final updatedBook = widget.book.copyWith(
      voteAverage: newRating,
    );

    Navigator.pop(context, updatedBook); 
  }

  void _toggleFavorite() {
    setState(() {
      isFavorite = !isFavorite;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isFavorite
              ? '${widget.book.title} ditambahkan ke Favorit!'
              : '${widget.book.title} dihapus dari Favorit.',
        ),
        duration: const Duration(milliseconds: 1500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.book;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Detail Konten',
          style: TextStyle(
            color: primaryDark,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        actions: [
          IconButton(
            onPressed: _toggleFavorite,
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : primaryDark,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: book.posterPath.startsWith('assets/')
                      ? Image.asset(
                          book.posterPath,
                          width: 120,
                          height: 180,
                          fit: BoxFit.cover,
                        )
                      : Image.file(
                          File(book.posterPath),
                          width: 120,
                          height: 180,
                          fit: BoxFit.cover,
                        ),
                ),
                const SizedBox(width: 16),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        book.title,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: primaryDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Penerbit: ${book.publisher}',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 10),

                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 20,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            currentRating.toString(),
                            style: const TextStyle(
                              fontSize: 16,
                              color: primaryDark,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 14),
                      const Text(
                        'Beri Rating Anda:',
                        style: TextStyle(
                          fontSize: 12,
                          color: primaryDark,
                        ),
                      ),
                      const SizedBox(height: 6),

                      _InteractiveRatingBar(
                        initialRating: currentRating,
                        onRatingUpdate: _rateBook,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              'Sinopsis Buku:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: primaryDark,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              book.overview,
              textAlign: TextAlign.justify,
              style: const TextStyle(fontSize: 14, height: 1.5),
            ),

            const SizedBox(height: 25),

            const Text(
              'Status:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: primaryDark,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: book.status == 'Available'
                    ? accentColor
                    : Colors.red.shade400,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                book.status,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InteractiveRatingBar extends StatelessWidget {
  final double initialRating;
  final Function(double) onRatingUpdate;

  const _InteractiveRatingBar({
    required this.initialRating,
    required this.onRatingUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(5, (index) {
        final starValue = index + 1.0;

        return GestureDetector(
          onTap: () => onRatingUpdate(starValue),
          child: Icon(
            starValue <= initialRating
                ? Icons.star
                : Icons.star_border,
            color: Colors.amber,
            size: 26,
          ),
        );
      }),
    );
  }
}
