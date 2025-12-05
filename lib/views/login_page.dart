import 'package:flutter/material.dart';
import 'package:ukl_xirpl7/views/main_nav_screen.dart';
import 'package:ukl_xirpl7/widgets/costum_button.dart';

const Color primaryDark = Color(0xFF191834);
const Color secondaryMedium = Color(0xFF26b7cd);

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String _errorMessage = '';

  bool _isPasswordVisible = false; 
  final String _correctEmail = 'user@smartlib.com';
  final String _correctPassword = '123';

  void _handleLogin() {
    setState(() => _errorMessage = '');

    if (_emailController.text == _correctEmail &&
        _passwordController.text == _correctPassword) {
      Navigator.pushReplacementNamed(context, '/main');
    } else {
      setState(() {
        _errorMessage = 'Masukkan Password / Username yang sesuai';
      });
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [primaryDark, secondaryMedium],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              children: [
                // === LOGO ===
                Image.asset('assets/logo.png', height: 95),
                const SizedBox(height: 16),

                const Text(
                  'SmartLib',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const Text(
                  'Perpustakaan Digital',
                  style: TextStyle(color: Colors.white70),
                ),

                const SizedBox(height: 40),

                // === CARD LOGIN ===
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // === JUDUL LOGIN ===
                      const Text(
                        'Login',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: primaryDark,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // === EMAIL ===
                      TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: 'Email',
                          prefixIcon: const Icon(Icons.email),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          hintText: 'user@smartlib.com',
                        ),
                      ),

                      const SizedBox(height: 16),

                      // === PASSWORD ===
                      TextField(
                        controller: _passwordController,
                        obscureText: !_isPasswordVisible, 
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: const Icon(Icons.lock),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                              color: primaryDark,
                            ),
                            onPressed: () {
                              setState(() {
                                _isPasswordVisible = !_isPasswordVisible; 
                              });
                            },
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      if (_errorMessage.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 10.0),
                          child: Text(
                            _errorMessage,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                      const SizedBox(height: 22),

                      // === TOMBOL LOGIN ===
                      CustomButton(
                        text: 'Login',
                        color: primaryDark,
                        textColor: Colors.white,
                        isBold: true,
                        onTap: _handleLogin,
                      ),

                      const SizedBox(height: 14),

                      CustomButton(
                        text: 'Daftar',
                        color: secondaryMedium,
                        textColor: Colors.white,
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Halaman Pendaftaran Belum Tersedia'),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}