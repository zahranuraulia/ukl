import 'package:flutter/material.dart';
import 'package:ukl_xirpl7/controller/book_data.dart';
import 'package:ukl_xirpl7/modal/book_modal.dart';
import 'package:ukl_xirpl7/widgets/timeline_item.dart';
import 'package:ukl_xirpl7/widgets/book_form.dart';

const Color primaryDark = Color(0xFF191834);
const Color secondaryMedium = Color(0xFF26B7CD);
const Color softBackground = Color(0xFFF6F7FB);

class TimelinePage extends StatefulWidget {
  const TimelinePage({super.key});

  @override
  State<TimelinePage> createState() => _TimelinePageState();
}

class _TimelinePageState extends State<TimelinePage> {
  // Menggunakan List.from untuk membuat salinan, menghindari modifikasi dummy data
  List<BookModel> bookList = List.from(dummyBooks);

  // === CREATE & UPDATE ===
  void _saveBook(BookModel newBook) {
    setState(() {
      final index = bookList.indexWhere(
        (book) => book.id == newBook.id && newBook.id != 0,
      );

      if (index != -1) {
        bookList[index] = newBook;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Buku berhasil diubah')));
      } else {
        final newId = bookList.isEmpty
            ? 1
            : bookList.map((b) => b.id).reduce((a, b) => a > b ? a : b) + 1;

        bookList.add(newBook.copyWith(id: newId));
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Buku baru berhasil ditambahkan')),
        );
      }
    });
  }

  // === DELETE ===
  void _deleteBook(int id) {
    setState(() {
      bookList.removeWhere((book) => book.id == id);
      // Notifikasi setelah penghapusan berhasil
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Buku berhasil dihapus')));
    });
  }

  // === EDIT / ADD MODAL ===
  void _showAddEditModal({BookModel? book}) {
    showDialog(
      context: context,
      builder: (_) => BookForm(book: book, onSave: _saveBook),
    );
  }

  // === UI ===
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: softBackground,
      appBar: AppBar(
        title: const Text(
          'Linimasa',
          style: TextStyle(color: primaryDark, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            decoration: const BoxDecoration(
              color: secondaryMedium,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () => _showAddEditModal(),
              icon: const Icon(Icons.add, color: Colors.white),
            ),
          ),
        ],
      ),
      body: bookList.isEmpty
          ? const Center(
              child: Text(
                'Belum ada buku di linimasa.',
                style: TextStyle(color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: bookList.length,
              itemBuilder: (_, index) {
                final book = bookList[index];
                return _AnimatedTimelineItem(
                  child: TimelineItem(
                    book: book,
                    onTap: () async {
                      final result = await Navigator.pushNamed(
                        context,
                        '/detail',
                        arguments: book,
                      );

                      if (result != null && result is BookModel) {
                        setState(() {
                          final i = bookList.indexWhere(
                            (b) => b.id == result.id,
                          );
                          if (i != -1) {
                            bookList[i] = result; // ✅ SINKRON ULANG DATA
                          }
                        });
                      }
                    },
                    onEdit: () => _showAddEditModal(book: book),
                    // 🔑 PERUBAHAN UTAMA: Tambahkan Konfirmasi Dialog
                    onDelete: () async {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('Konfirmasi Hapus'),
                          content: Text(
                              'Anda yakin ingin menghapus buku "${book.title}" dari linimasa?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(ctx).pop(false),
                              child: const Text('Batal'),
                            ),
                            ElevatedButton(
                              onPressed: () => Navigator.of(ctx).pop(true),
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red),
                              child: const Text('Hapus',
                                  style: TextStyle(color: Colors.white)),
                            ),
                          ],
                        ),
                      );

                      if (confirmed == true) {
                        // Hanya hapus jika pengguna menekan 'Hapus'
                        _deleteBook(book.id);
                      }
                    },
                  ),
                );
              },
            ),
    );
  }
}

class _AnimatedTimelineItem extends StatefulWidget {
  final Widget child;

  const _AnimatedTimelineItem({required this.child});

  @override
  State<_AnimatedTimelineItem> createState() => _AnimatedTimelineItemState();
}

class _AnimatedTimelineItemState extends State<_AnimatedTimelineItem> {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _scale = 0.97),
      onTapUp: (_) => setState(() => _scale = 1.0),
      onTapCancel: () => setState(() => _scale = 1.0),
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 120),
        child: Container(
          margin: const EdgeInsets.only(bottom: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: widget.child,
        ),
      ),
    );
  }
}