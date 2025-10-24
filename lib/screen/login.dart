import 'package:flutter/material.dart';
import '../routes.dart'; // Mengimpor rute aplikasi.

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool showPassword = false; // Mengontrol visibilitas password.
  bool rememberMe = false; // Mengontrol status toggle "Remember me".

  final emailController = TextEditingController(); // Controller untuk input email.
  final passwordController = TextEditingController(); // Controller untuk input password.

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView( // Memungkinkan konten dapat digulir jika terlalu panjang.
        child: Column(
          children: [
            // Gambar di bagian atas halaman login.
            Image.asset(
              'assets/images/login_image.jpg',
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Welcome back!',
                    style: TextStyle(fontSize: 24,
                    fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  const Text('Sign in to your account'),
                  const SizedBox(height: 20),

                  // Input Email dengan ikon prefix.
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Email Address',
                      prefixIcon: const Icon(Icons.email_outlined,
                      color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Input Password dengan ikon toggle visibilitas.
                  TextField(
                    obscureText: !showPassword, // Sembunyikan/tampilkan teks.
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock_outline,
                      color: Colors.grey),
                      suffixIcon: IconButton(
                        icon: Icon(
                          showPassword ? Icons.visibility : // Ubah ikon sesuai status.
                          Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            showPassword = !showPassword; // Toggle status visibilitas.
                          });
                        },
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Baris untuk "Remember me" (Switch) dan "Forgot password?".
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Switch "Remember me".
                      Row(
                        children: [
                          Switch(
                            value: rememberMe, // Status dikontrol oleh variabel rememberMe.
                            onChanged: (newValue) {
                              setState(() {
                                rememberMe = newValue; // Update status saat switch diubah.
                              });
                            },
                            activeColor: Colors.green, // Warna saat aktif.
                            inactiveThumbColor: const Color.fromARGB(255, 214, 214, 214),
                            inactiveTrackColor: const Color.fromARGB(255, 234, 234, 234).withOpacity(0.5),
                          ),
                          const Text(
                            'Remember me',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      // Tombol "Forgot password?" untuk navigasi.
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, Routes.forgotPassword); // Navigasi ke halaman lupa password.
                        },
                        child: const Text(
                          'Forgot password?',
                          style: TextStyle(
                            color: Color.fromARGB(255, 39, 145, 232),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // Tombol LOGIN.
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 0),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Colors.white, Color.fromARGB(255, 83, 224, 7)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            spreadRadius: 1,
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell( // Memberikan efek visual saat ditekan.
                          onTap: () {
                            // Setelah login berhasil, arahkan ke halaman utama ('/').
                            Navigator.pushReplacementNamed(context, '/');
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(vertical: 14),
                            child: Text(
                              'Login',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color.fromARGB(255, 255, 255, 255),
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Tombol "Don't have an account? Sign up".
                  Center(
                    child: TextButton(
                      onPressed: () {}, // Belum ada aksi untuk sign up.
                      child: const Text("Don't have an account? Sign up"),
                    ),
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