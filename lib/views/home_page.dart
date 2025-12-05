
import 'package:flutter/material.dart';
import 'package:ukl_xirpl7/controller/book_data.dart'; 
import 'package:ukl_xirpl7/modal/book_modal.dart';
import 'package:ukl_xirpl7/views/detail_page.dart'; 
import 'package:ukl_xirpl7/widgets/carousel_slider_widget.dart'; 

const Color primaryDark = Color(0xFF191834);
const Color secondaryMedium = Color(0xFF26b7cd);
const Color accentColor = Color(0xFF61bdaf);

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Widget _buildBookSection(String title, List<BookModel> books, {bool isDetailed = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 10, bottom: 8),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 18, 
              fontWeight: FontWeight.bold, 
              color: primaryDark
            ),
          ),
        ),
        SizedBox(
          height: isDetailed ? 320 : 250, // Sesuaikan ketinggian
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 16),
            itemCount: books.length,
            itemBuilder: (context, index) {
              return _BookItemBox(book: books[index], isDetailed: isDetailed); 
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('SmartLib', style: TextStyle(color: primaryDark, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none, color: primaryDark),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // === 1. Search Bar ===
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: 'Cari buku, penulis, atau penerbit...',
                    border: InputBorder.none,
                    icon: Icon(Icons.search, color: primaryDark),
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 20),

            // === 2.MANGGIL WIDGET CAROUSEL YANG BARU ===
            CarouselSliderWidget(imagePaths: carouselImages),
            const SizedBox(height: 20),
            
            // === 3. Kategori Buku ===
            _buildBookSection( 
              'Terakhir Diakses 📖', 
              dummyBooks.reversed.take(4).toList(), 
              isDetailed: false,
            ),
            
            _buildBookSection( 
              'Rekomendasi ✨', 
              dummyBooks.take(4).toList(), 
              isDetailed: false,
            ),
            
            _buildBookSection( 
              'Populer 🔥', 
              dummyBooks.toList(), 
              isDetailed: true,
            ),
          ],
        ),
      ),
    );
  }
}

// === Widget Box Produk (Dipanggil dari _buildBookSection) ===
class _BookItemBox extends StatelessWidget {
  final BookModel book;
  final bool isDetailed; 

  const _BookItemBox({required this.book, this.isDetailed = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailPage(book: book),
          ),
        );
      },
      child: Container(
        width: 140,
        margin: const EdgeInsets.only(right: 12, bottom: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 3), 
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
              child: Image.asset(
                book.posterPath,
                height: 150,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 150,
                  color: Colors.grey,
                  child: const Center(child: Icon(Icons.book_outlined, color: Colors.white)),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: primaryDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    book.overview,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 4),

                  if (isDetailed) ...[
                    Text(
                      'Publisher: ${book.publisher}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Status: ${book.status}',
                      style: TextStyle(
                        fontSize: 11, 
                        fontWeight: FontWeight.bold,
                        color: book.status == 'Available' ? accentColor : Colors.red.shade400,
                      ),
                    ),
                  ],
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        book.voteAverage.toString(),
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}