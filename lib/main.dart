import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ukl_xirpl7/views/splash_screen.dart';
import 'package:ukl_xirpl7/views/login_page.dart';
import 'package:ukl_xirpl7/views/main_nav_screen.dart';
import 'package:ukl_xirpl7/views/detail_page.dart';
import 'package:ukl_xirpl7/modal/book_modal.dart';

void main() {
  runApp(const MyApp());
}
      
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SmartLib',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme,
        ),
      ),

      initialRoute: '/splash',

      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login': (context) => const LoginPage(),
        '/main': (context) => const MainNavScreen(),
      },

      onGenerateRoute: (settings) {
        if (settings.name == '/detail') {
          final book = settings.arguments as BookModel;
          return MaterialPageRoute(
            builder: (context) => DetailPage(book: book),
          );
        }
        return null;
      },
    );
  }
}
   