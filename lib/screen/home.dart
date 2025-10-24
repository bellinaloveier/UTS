import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart'; 
import 'package:uts/screen/category_list_page.dart';
import 'package:uts/screen/product_detail.dart';
import 'package:uts/screen/shopping_cart.dart';
import 'package:uts/screen/add_credit_card.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0; //mengontrol tab yang aktif di bottom nav bar.

  //daftar widget untuk Bottom Navigation Bar (di luar Home Screen).
  static const List<Widget> _widgetOptions = <Widget>[
    Text("Home"), 
    Text("Categories"), 
    Text("Profile"),  
  ];

  //logika saat item di bottom nav bar ditekan.
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index; //mngupdate index yang aktif.
    });

    //logika navigasi berdasarkan index yang dipilih.
    if (index == 1) { 
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const CategoryListPage()),
      );
    } else if (index == 2) { 
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AddCreditCard()),
      );
    }
  }

  //widget helper untuk membangun setiap item di bottom nav bar (dengan efek lingkaran).
  Widget _buildNavItemWithCircle(IconData icon, int index, Color activeColor, {bool isCart = false}) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        if (isCart) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ShoppingCart()),
          );
        } else {
          _onItemTapped(index); 
        }
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected && !isCart ? activeColor.withOpacity(0.15) : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: isSelected && !isCart ? activeColor : Colors.grey.shade600,
          size: 26,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const greenColor = Color(0xFF5DBE5A); 

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: _selectedIndex == 0
            ? const _HomeScreenContent()
            : Center(child: _widgetOptions.elementAt(_selectedIndex)),
      ),

      // Bottom navigation bar utama.
      bottomNavigationBar: Container(
        height: 65,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            )
          ],
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(20)), 
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItemWithCircle(Iconsax.home, 0, greenColor), 
            _buildNavItemWithCircle(Iconsax.category, 1, greenColor), 
            _buildNavItemWithCircle(Iconsax.user, 2, greenColor), 
            _buildNavItemWithCircle(Iconsax.bag_2, 3, greenColor, isCart: true),
          ],
        ),
      ),
    );
  }
}
class BannerContent {
  final String imagePath;
  final String promoText;

  BannerContent({required this.imagePath, required this.promoText});
}

//konten utama untuk halaman Home.
class _HomeScreenContent extends StatefulWidget {
  const _HomeScreenContent({Key? key}) : super(key: key);

  @override
  __HomeScreenContentState createState() => __HomeScreenContentState();
}

class __HomeScreenContentState extends State<_HomeScreenContent> {
  final PageController _bannerPageController = PageController(initialPage: 0);
  int _currentBannerIndex = 0; //mengontrol indikator titik banner.

  //daftar data banner promo.
  final List<BannerContent> _banners = [
    BannerContent(
      imagePath: 'assets/images/banner.jpg',
      promoText: "20% off on your\nfirst purchase",
    ),
    BannerContent(
      imagePath: 'assets/images/free.png',
      promoText: "Free delivery for\norders over \$50",
    ),
    BannerContent(
      imagePath: 'assets/images/cashback.png',
      promoText: "Get 10% cashback\nthis week!",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search bar.
          Container(
            height: 45,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(Icons.search, color: Colors.grey),
                const SizedBox(width: 8),
                const Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Search keywords..",
                      border: InputBorder.none,
                    ),
                  ),
                ),
                Icon(Iconsax.setting_4, color: Colors.grey.shade700), 
              ],
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            height: 200,
            child: PageView.builder(
              controller: _bannerPageController,
              itemCount: _banners.length,
              onPageChanged: (index) {
                setState(() {
                  _currentBannerIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      Image.asset(
                        _banners[index].imagePath,
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Container(
                        height: 200,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.black.withOpacity(0.4),
                              Colors.transparent
                            ],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                        ),
                      ),
                      Padding( 
                        padding: const EdgeInsets.only(left: 20),
                        child: Text(
                          _banners[index].promoText,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 15,
                        left: 20,
                        child: Row(
                          children: List.generate(_banners.length, (dotIndex) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: dotIndex == _currentBannerIndex ? Colors.white : Colors.white.withOpacity(0.5),
                              shape: BoxShape.circle,
                            ),
                          )),
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 25),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Categories",
                style: TextStyle(fontSize: 18,
                fontWeight: FontWeight.bold),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder:
                    (context) => const CategoryListPage()),
                  );
                },
                child: Icon(Icons.arrow_forward_ios,
                color: Colors.grey.shade600, size: 18),
              ),
            ],
          ),
          const SizedBox(height: 10),

          SizedBox(
            height: 90,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                CategoryItem(icon: Icons.local_florist, label: "Vegetables", color: Color.fromARGB(255, 194, 255, 153)),
                CategoryItem(icon: Icons.apple, label: "Fruits", color: Color.fromARGB(255, 247, 137, 83)),
                CategoryItem(icon: Icons.local_drink, label: "Beverages", color: Color.fromARGB(255, 255, 224, 152)),
                CategoryItem(icon: Icons.store, label: "Grocery", color: Color.fromARGB(255, 146, 193, 255)),
                CategoryItem(icon: Icons.oil_barrel, label: "Edible oil", color: Color.fromARGB(255, 251, 255, 132)),
                CategoryItem(icon: Icons.home, label: "Househ.", color: Color.fromARGB(255, 248, 203, 222)),
              ],
            ),
          ),

          const SizedBox(height: 25),

          //Featured products
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Featured products",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              GestureDetector(
                onTap: () {
                  print("Featured products 'See All' tapped!");
                },
                child: Icon(Icons.arrow_forward_ios, color: Colors.grey.shade600, size: 18),
              ),
            ],
          ),
          const SizedBox(height: 10),

          GridView.count(
            crossAxisCount: 2, 
            shrinkWrap: true,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 0.75, 
            children: [
              GestureDetector(
                onTap: () {
                  //navigasi ke halaman detail produk.
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProductDetail(
                        productName: "Fresh Peach",
                        productImage: "assets/images/peach2.jpg",
                        productPrice: "\$2.22",
                        productWeight: "1.50 lbs",
                      ),
                    ),
                  );
                },
                child: const ProductCard(
                  name: "Fresh Peach",
                  price: "\$8.00",
                  image: "assets/images/peach.jpg",
                  weight: "dozen",
                ),
              ),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProductDetail(
                        productName: "Fresh Avocado",
                        productImage: "assets/images/avocado.jpg",
                        productPrice: "\$7.00",
                        productWeight: "2.0 lbs",
                      ),
                    ),
                  );
                },
                child: const ProductCard(
                  name: "Avocado",
                  price: "\$7.00",
                  image: "assets/images/avocado.jpg",
                  weight: "2.0 lbs",
                ),
              ),
              
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProductDetail(
                        productName: "Sweet Grapes",
                        productImage: "assets/images/grape.jpg",
                        productPrice: "\$10.00",
                        productWeight: "2.0 lbs",
                      ),
                    ),
                  );
                },
                child: const ProductCard(
                  name: "Grape",
                  price: "\$10.00",
                  image: "assets/images/grape.jpg",
                  weight: "2.0 lbs",
                ),
              ),
              
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProductDetail(
                        productName: "Strawberry",
                        productImage: "assets/images/strawberry.jpg",
                        productPrice: "\$12.00",
                        productWeight: "1.0 lbs",
                      ),
                    ),
                  );
                },
                child: const ProductCard(
                  name: "Strawberry",
                  price: "\$12.00",
                  image: "assets/images/strawberry.jpg",
                  weight: "1.0 lbs",
                ),
              ),
            ],
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _bannerPageController.dispose(); 
    super.dispose();
  }
}

//widget untuk setiap item kategori horizontal.
class CategoryItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const CategoryItem({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.black54),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Colors.black87),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

//widget untuk setiap kartu produk.
class ProductCard extends StatelessWidget {
  final String name;
  final String price;
  final String image;
  final String weight;

  const ProductCard({
    super.key,
    required this.name,
    required this.price,
    required this.image,
    required this.weight,
  });

  @override
  Widget build(BuildContext context) {
    const greenColor = Color(0xFF5DBE5A);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 5,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gambar produk.
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(15)),
              child: Image.asset(
                image,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(price, style: const TextStyle(
                  fontWeight: FontWeight.bold)),
                Text(name, style: const TextStyle(fontSize: 15)),
                Text(weight, style: TextStyle(
                  color: Colors.grey.shade600, fontSize: 12)),
                const SizedBox(height: 8),

                //tombol "Add to cart".
                GestureDetector(
                  onTap: () {
                    print("Added $name to cart!");
                  },
                  child: Container(
                    alignment: Alignment.center,
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: greenColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Iconsax.shopping_bag,
                        color: Colors.white, size: 18),
                        SizedBox(width: 5),
                        Text(
                          "Add to cart",
                          style: TextStyle(color: Colors.white,
                          fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}