import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ukl_xirpl7/modal/book_modal.dart';

const Color primaryDark = Color(0xFF191834);
const Color secondaryMedium = Color(0xFF26b7cd);

class BookForm extends StatefulWidget {
  final BookModel? book;
  final Function(BookModel) onSave;

  const BookForm({super.key, this.book, required this.onSave});

  @override
  State<BookForm> createState() => _BookFormState();
}

class _BookFormState extends State<BookForm> {
  // 🔑 Kunci 1: GlobalKey untuk mengelola status Form
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _publisherController = TextEditingController();
  final _overviewController = TextEditingController();

  double rating = 3;
  String status = "Available";
  String? imagePath;
  String? _imageError; 

  @override
  void initState() {
    super.initState();

    if (widget.book != null) {
      _titleController.text = widget.book!.title;
      _publisherController.text = widget.book!.publisher;
      _overviewController.text = widget.book!.overview;
      rating = widget.book!.voteAverage;
      status = widget.book!.status;
      imagePath = widget.book!.posterPath;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _publisherController.dispose();
    _overviewController.dispose();
    super.dispose();
  }

  // === Ambil foto dari galeri ===
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final XFile? image =
        await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);

    if (image != null) {
      setState(() {
        imagePath = image.path;
        _imageError = null; 
      });
    }
  }

  void _submit() {
    
    final formIsValid = _formKey.currentState!.validate();
    
    setState(() {
      _imageError = imagePath == null ? 'Wajib memilih sampul buku.' : null;
    });

    
    if (formIsValid && imagePath != null) {
      final book = BookModel(
        id: widget.book?.id ?? 0,
        title: _titleController.text,
        publisher: _publisherController.text,
        overview: _overviewController.text,
        status: status,
        voteAverage: rating,
        posterPath: imagePath!, 
      );

      widget.onSave(book);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.book == null ? 'Tambah Buku' : 'Edit Buku'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // === INPUT SAMPUL BUKU ===
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 120,
                  width: 90,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(8),
                    border: _imageError != null
                        ? Border.all(color: Colors.red, width: 2)
                        : null,
                  ),
                  child: imagePath == null
                      ? const Icon(Icons.add_a_photo, size: 30, color: Colors.grey)
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(
                            File(imagePath!),
                            height: 120,
                            width: 90,
                            fit: BoxFit.cover,
                          ),
                        ),
                ),
              ),
              if (_imageError != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    _imageError!,
                    style: const TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ),

              const SizedBox(height: 18),

              // === FIELD JUDUL DENGAN VALIDASI ===
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Judul Buku',
                  border: OutlineInputBorder(),
                ),
                // 🔑 Kunci 4: Validator - mengembalikan pesan error jika input kosong
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Judul tidak boleh kosong.';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // === FIELD PENERBIT (Diubah menjadi TextFormField) ===
              TextFormField(
                controller: _publisherController,
                decoration: const InputDecoration(
                  labelText: 'Penerbit',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Penerbit tidak boleh kosong.';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // === FIELD SINOPSIS (Diubah menjadi TextFormField) ===
              TextFormField(
                controller: _overviewController,
                decoration: const InputDecoration(
                  labelText: 'Sinopsis',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Sinopsis tidak boleh kosong.';
                  }
                  return null;
                },
                maxLines: 3,
                minLines: 1,
              ),

              const SizedBox(height: 16),

              // === RATING SLIDER ===
              Row(
                children: [
                  const Text('Rating:'),
                  Expanded(
                    child: Slider(
                      value: rating,
                      min: 1,
                      max: 5,
                      divisions: 4,
                      label: rating.toStringAsFixed(1),
                      onChanged: (value) {
                        setState(() => rating = value);
                      },
                      activeColor: primaryDark,
                    ),
                  ),
                  Text(rating.toStringAsFixed(1), style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
              
              const SizedBox(height: 12),

              // === STATUS DROPDOWN ===
              Row(
                children: [
                  const Text('Status:'),
                  const SizedBox(width: 20),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: status,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 8)
                      ),
                      items: const [
                        DropdownMenuItem(value: "Available", child: Text("Available")),
                        DropdownMenuItem(value: "Borrowed", child: Text("Borrowed")),
                      ],
                      onChanged: (value) {
                        setState(() => status = value!);
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Batal", style: TextStyle(color: Colors.red)),
        ),
        ElevatedButton(
          onPressed: _submit,
          style: ElevatedButton.styleFrom(
            backgroundColor: secondaryMedium,
          ),
          child: Text(
            widget.book == null ? "Tambah" : "Simpan",
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }
}