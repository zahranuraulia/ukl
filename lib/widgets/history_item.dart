import 'package:flutter/material.dart';
import 'package:ukl_xirpl7/modal/book_modal.dart'; 

const Color primaryDark = Color(0xFF191834);

class HistoryItem extends StatelessWidget { // Nama class yang bersih
  final BookModel book;

  const HistoryItem({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100, 
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ==== Gambar gambar Buku ====
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              book.posterPath,
              height: 120,
              width: 100,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 120,
                color: Colors.grey.shade300,
                child: const Icon(Icons.book_outlined, color: Colors.grey),
              ),
            ),
          ),
          const SizedBox(height: 4),
          // === Judul Singkat ===
          Text(
            book.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, color: primaryDark),
          ),
        ],
      ),
    );
  }
}