import 'package:flutter/material.dart';
import '../routes.dart'; 

class WelcomeContent {
  final String imagePath;
  final String title;
  final String description;
  final Color backgroundColor;

  WelcomeContent({
    required this.imagePath,
    required this.title,
    required this.description,
    required this.backgroundColor,
  });
}

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final PageController _pageController = PageController(initialPage: 0); // Kontroler untuk menggeser halaman
  int _currentPage = 0; // Indeks halaman yang sedang aktif

  final List<WelcomeContent> _welcomeData = [
    WelcomeContent(
      imagePath: 'assets/images/delivery_man.png',
      title: 'Premium Food\nAt Your Doorstep',
      description: 'Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy',
      backgroundColor: const Color.fromARGB(255, 199, 254, 172),
    ),
    WelcomeContent(
      imagePath: 'assets/images/vegetable.jpg',
      title: 'Fresh & Organic\nEveryday',
      description: 'Kami menyediakan pilihan buah dan sayur segar langsung dari petani terbaik.',
      backgroundColor: const Color.fromARGB(255, 220, 217, 213), 
    ),
    WelcomeContent(
      imagePath: 'assets/images/sale.png',
      title: 'Unlock Best Deals\nAnd Discounts',
      description: 'Dapatkan penawaran spesial dan diskon menarik setiap hari untuk belanja Anda.',
      backgroundColor: const Color.fromARGB(255, 255, 255, 255), 
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height; 

    return Scaffold(
      backgroundColor: _welcomeData[_currentPage].backgroundColor, 
      body: Stack( // Menggunakan Stack untuk menumpuk widget
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _welcomeData.length,
            onPageChanged: (int page) { 
              setState(() {
                _currentPage = page;
              });
            },
            itemBuilder: (context, index) {
              return Column(
                children: [
                  Expanded(
                    flex: 6, 
                    child: Container(
                      color: _welcomeData[index].backgroundColor,
                      child: Image.asset(
                        _welcomeData[index].imagePath,
                        fit: BoxFit.cover,
                        alignment: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 4, // Mengisi 40% ruang vertikal
                    child: Container(
                      color: Colors.transparent, 
                    ),
                  ),
                ],
              );
            },
          ),

          // putih bagian bawah layar
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: screenHeight * 0.53, // Tinggi 53% dari tinggi layar
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only( 
                  topLeft: Radius.circular(170),
                  topRight: Radius.circular(170),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  // Judul slide aktif
                  Text(
                    _welcomeData[_currentPage].title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Deskripsi slide aktif
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Text(
                      _welcomeData[_currentPage].description,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ),
                  const SizedBox(height: 25),
                  // Indikator titik (dot indicator) untuk halaman
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _welcomeData.length,
                      (index) => _dot(index == _currentPage), // Titik aktif diberi warna berbeda
                    ),
                  ),
                  const Spacer(), // Mendorong widget di atasnya ke atas dan di bawahnya ke bawah

                  // Tombol "Get started"
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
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
                      child: Material( // Menggunakan Material dan InkWell untuk efek splash
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            Navigator.pushReplacementNamed(context, Routes.home);
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(vertical: 14),
                            child: Text(
                              'Get started',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color(0xFF4CAF50),
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30), 
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // titik indikator halaman
  Widget _dot(bool active) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: active ? 16 : 8, // Titik aktif lebih lebar
      height: 8,
      decoration: BoxDecoration(
        color: active ? const Color(0xFF4CAF50) : Colors.grey.shade300, 
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose(); 
    super.dispose();
  }
}