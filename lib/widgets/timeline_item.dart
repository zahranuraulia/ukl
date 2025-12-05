import 'package:flutter/material.dart';
import 'package:ukl_xirpl7/modal/book_modal.dart';
import 'dart:io';

const Color primaryDark = Color(0xFF191834);
const Color secondaryMedium = Color(0xFF26b7cd);

class TimelineItem extends StatelessWidget {
  final BookModel book;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onTap;

  const TimelineItem({
    super.key,
    required this.book,
    required this.onEdit,
    required this.onDelete,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Card(
        color: Colors.white,
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.withOpacity(0.15)),
          ),
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ==== GAMBAR ====
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: book.posterPath.isNotEmpty
                    ? (book.posterPath.startsWith('assets/')
                          ? Image.asset(
                              book.posterPath,
                              width: 70,
                              height: 100,
                              fit: BoxFit.cover,
                            )
                          : Image.file(
                              File(book.posterPath),
                              width: 70,
                              height: 100,
                              fit: BoxFit.cover,
                            ))
                    : Container(
                        width: 70,
                        height: 100,
                        color: Colors.grey.shade300,
                        child: const Icon(Icons.image),
                      ),
              ),

              const SizedBox(width: 12),

              // ==== KONTEN ====
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: primaryDark,
                      ),
                    ),
                    const SizedBox(height: 2),

                    Text(
                      book.publisher,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(height: 6),

                    // ==== RATING SETENGAH + ANIMASI =====
                    TweenAnimationBuilder<double>(
                      tween: Tween<double>(
                        begin: 0,
                        end: book.voteAverage.toDouble(),
                      ),
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeOut,
                      builder: (context, animatedValue, _) {
                        return Row(
                          children: List.generate(5, (index) {
                            final starValue = index + 1;

                            if (animatedValue >= starValue) {
                              return const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 16,
                              );
                            } else if (animatedValue >= starValue - 0.5) {
                              return const Icon(
                                Icons.star_half,
                                color: Colors.amber,
                                size: 16,
                              );
                            } else {
                              return const Icon(
                                Icons.star_border,
                                color: Colors.amber,
                                size: 16,
                              );
                            }
                          }),
                        );
                      },
                    ),

                    const SizedBox(height: 8),

                    // ===== STATUS ====
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: book.status == "Available"
                            ? Colors.green.shade100
                            : Colors.red.shade100,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        book.status,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: book.status == "Available"
                              ? Colors.green
                              : Colors.red,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // ===== TOMBOL EDIT & HAPUS ====
                    Row(
                      children: [
                        SizedBox(
                          height: 32,
                          child: ElevatedButton.icon(
                            onPressed: onEdit,
                            icon: const Icon(Icons.edit, size: 16),
                            label: const Text('Edit'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: secondaryMedium,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                              textStyle: const TextStyle(fontSize: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          height: 32,
                          child: ElevatedButton.icon(
                            onPressed: onDelete,
                            icon: const Icon(Icons.delete, size: 16),
                            label: const Text('Hapus'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                              textStyle: const TextStyle(fontSize: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                      ],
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
