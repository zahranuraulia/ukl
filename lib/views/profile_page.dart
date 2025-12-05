import 'package:flutter/material.dart';
import '../controller/book_data.dart';
import 'package:ukl_xirpl7/modal/book_modal.dart';
import '../widgets/profile_info_row.dart'; // Import ProfileInfoRow
import '../widgets/history_item.dart';
import 'login_page.dart';

const Color primaryDark = Color(0xFF191834);
const Color secondaryMedium = Color(0xFF26b7cd);

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  // === DATA PROFIL ANDA ===
  final String userName = 'Zahra Nur Aulia';
  final String userClass = 'XI RPL 7';
  final String userAbsen = '35';
  final String userCP = '+62 856 0876 4779';
  final String userPhotoPath = 'assets/profile.jpg';

  @override
  Widget build(BuildContext context) {
    final List<BookModel> historyBooks = List.from(dummyBooks.reversed.take(4));

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Profil',
          style: TextStyle(color: primaryDark, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 30),

            // === Foto Profil ===
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundColor: secondaryMedium.withOpacity(0.5),
                child: ClipOval(
                  child: Image.asset(
                    userPhotoPath,
                    fit: BoxFit.cover,
                    width: 120,
                    height: 120,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.person, size: 70, color: Colors.white),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // === Nama ===
            Text(
              userName,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: primaryDark,
              ),
            ),
            const SizedBox(height: 15),

            // === Detail Info ===
            ProfileInfoRow(
              label: 'Kelas',
              value: userClass,
              icon: Icons.school_outlined,
            ),
            ProfileInfoRow(
              label: 'Absen',
              value: userAbsen,
              icon: Icons.format_list_numbered,
            ),
            ProfileInfoRow(
              label: 'CP',
              value: userCP,
              icon: Icons.phone_android,
            ),

            const SizedBox(height: 15),

            // === Tombol Edit Profile ===
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('jangan di edit profile nya'),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryDark,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Edit Profile', style: TextStyle(fontSize: 16)),
            ),
            const SizedBox(height: 10),

            // === Riwayat Pinjam (TEXT NYA) ===
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Riwayat Pinjam 📚',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: primaryDark,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // === Riwayat Pinjam (ITEM) ===
            SizedBox(
              height: 150,
              child: historyBooks.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.only(left: 16),
                        child: Text('Tidak ada riwayat pinjam.'),
                      ),
                    )
                  : ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: historyBooks.length,
                      itemBuilder: (context, index) {
                        return HistoryItem(
                          book: historyBooks[index],
                        );
                      },
                    ),
            ),
            const SizedBox(height: 20),

            // ===  Tombol Logout ===
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                      (route) => false, // hapus semua halaman sebelumnya
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red, width: 1.4),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.logout, size: 20),
                      SizedBox(width: 6),
                      Text(
                        'Logout',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
