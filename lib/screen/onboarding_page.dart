import 'package:flutter/material.dart';
import '../routes.dart'; 

class OnboardingContent {
  final String imagePath;
  final String title;
  final String description;

  OnboardingContent({
    required this.imagePath,
    required this.title,
    required this.description,
  });
}

// Halaman Onboarding dengan slide-slide pengantar aplikasi.
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  // PageController untuk mengontrol perpindahan halaman di PageView.
  final PageController _pageController = PageController(initialPage: 0);
  int _currentPage = 0; // Melacak indeks halaman yang sedang ditampilkan.

  final List<OnboardingContent> _onboardingData = [
    OnboardingContent(
      imagePath: 'assets/images/shop.jpg',
      title: 'Buy Grocery',
      description: 'Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy',
    ),
    OnboardingContent(
      imagePath: 'assets/images/fastdelivery.jpg',
      title: 'Fast Delivery',
      description: 'Cepat dan efisien, pesanan Anda akan sampai di depan pintu dengan aman.',
    ),
    OnboardingContent(
      imagePath: 'assets/images/payment.jpg',
      title: 'Easy Payment',
      description: 'Berbagai metode pembayaran yang mudah dan aman untuk transaksi Anda.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack( // Menggunakan Stack agar elemen-elemen bisa ditumpuk (PageView, indikator, tombol).
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _onboardingData.length,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page; // Memperbarui indeks halaman aktif.
              });
            },
            itemBuilder: (context, index) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                    child: Image.asset(
                      _onboardingData[index].imagePath,
                      height: 280,
                    ),
                  ),

                  const SizedBox(height: 30),

                  Text(
                    _onboardingData[index].title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      _onboardingData[index].description,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ),

                  // Spasi untuk menjaga jarak deskripsi dari indikator titik.
                  const SizedBox(height: 120),
                ],
              );
            },
          ),

          Positioned(
            bottom: 100, // Jarak dari bawah.
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _onboardingData.length,
                (index) => _dot(index == _currentPage), // Membuat titik aktif/non-aktif.
              ),
            ),
          ),

          // Tombol "Skip" dan "Next/Get Started"
          Positioned(
            bottom: 30, // Jarak dari bawah.
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Tombol "Skip".
                  TextButton(
                    onPressed: () {
                      // Langsung navigasi ke halaman welcome.
                      Navigator.pushReplacementNamed(context, Routes.welcome);
                    },
                    child: const Text(
                      'Skip',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),

                  // Tombol "Next" atau "Get Started".
                  TextButton(
                    onPressed: () {
                      if (_currentPage < _onboardingData.length - 1) {
                        // Jika bukan halaman terakhir, pindah ke halaman berikutnya.
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeIn,
                        );
                      } else {
                        // Jika halaman terakhir, navigasi ke halaman welcome.
                        Navigator.pushReplacementNamed(context, Routes.welcome);
                      }
                    },
                    child: Text(
                      _currentPage == _onboardingData.length - 1 ? 'Get Started' : 'Next',
                      style: const TextStyle(
                        color: Color(0xFF4CAF50), 
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget helper untuk membuat titik indikator halaman.
  Widget _dot(bool active) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: active ? 20 : 8, // Titik aktif lebih panjang.
      height: 8,
      decoration: BoxDecoration(
        color: active ? const Color(0xFF4CAF50) : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose(); // Pastikan PageController dibersihkan.
    super.dispose();
  }
}