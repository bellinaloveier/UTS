import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart'; 
import 'package:smooth_star_rating_nsafe/smooth_star_rating.dart'; // Widget rating bintang

class Product {
  final String productName;
  final String productImage;
  final String productPrice;
  final String productWeight;

  Product({
    required this.productName,
    required this.productImage,
    required this.productPrice,
    required this.productWeight,
  });

  //override operator == dan hashCode penting untuk membandingkan objek produk
  // terutama jika akan disimpan dalam Set (misal: daftar favorit)
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Product &&
          runtimeType == other.runtimeType &&
          productName == other.productName &&
          productImage == other.productImage &&
          productPrice == other.productPrice &&
          productWeight == other.productWeight;


  @override
  int get hashCode => productName.hashCode ^ productImage.hashCode ^ productPrice.hashCode ^ productWeight.hashCode;

}

//halaman detail produk.
class ProductDetail extends StatefulWidget {
  final String productName;
  final String productImage;
  final String productPrice;
  final String productWeight;
  final bool isFavoriteInitial; //parameter untuk status favorit awal

  const ProductDetail({
    super.key,
    required this.productName,
    required this.productImage,
    required this.productPrice,
    required this.productWeight,
    this.isFavoriteInitial = false,
  });

  @override
  State<ProductDetail> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetail> {
  int _quantity = 1; // Menyimpan kuantitas produk yang akan dibeli.
  late bool _isFavorite; // State lokal untuk mengelola status favorit produk ini.

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.isFavoriteInitial; // Menginisialisasi status favorit dari parameter.
  }

  @override
  Widget build(BuildContext context) {
    const greenColor = Color(0xFF5DBE5A); 

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack( // Menggunakan Stack untuk menumpuk elemen gambar dan detail produk.
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              widget.productImage,
              height: MediaQuery.of(context).size.height * 0.45, 
              fit: BoxFit.contain,
            ),
          ),
          // Kontainer detail produk yang menutupi bagian bawah gambar.
          Positioned(
            top: MediaQuery.of(context).size.height * 0.4,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)), 
              ),
              child: SingleChildScrollView( 
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Baris untuk harga, berat, dan tombol favorit.
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.productPrice,
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                widget.productWeight,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Tombol Favorite.
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _isFavorite = !_isFavorite;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              _isFavorite ? Icons.favorite : Icons.favorite_border, 
                              color: _isFavorite ? Colors.red : Colors.grey, 
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      widget.productName,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Rating bintang dan jumlah review
                    Row(
                      children: [
                        SmoothStarRating(
                          starCount: 5,
                          rating: 4.5,
                          size: 20.0,
                          filledIconData: Icons.star,
                          halfFilledIconData: Icons.star_half,
                          defaultIconData: Icons.star_border,
                          color: Colors.orange,
                          borderColor: Colors.orange,
                          spacing: 0.0,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          "4.5",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          " (89 reviews)",
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Deskripsi produk.
                    Text(
                      "Organic Mountain works as a seller for many organic growers of organic lemons. Organic lemons are easy to spot in your produce aisle. They are just like regular lemons, but they will usually have a few more scars on the outside of the lemon skin. Organic lemons are considered to be the world's finest lemon for juicing. ",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey.shade700,
                        height: 1.5,
                      ),
                    ),
                    // Tombol "more" untuk deskripsi.
                    GestureDetector(
                      onTap: () {
                        print("Read more description!");
                      },
                      child: const Text(
                        "more",
                        style: TextStyle(
                          color: greenColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    // Pengatur kuantitas (Quantity).
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Quantity",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove, color: Colors.grey),
                                onPressed: () {
                                  setState(() {
                                    if (_quantity > 1) _quantity--; // Kurangi kuantitas, minimal 1.
                                  });
                                },
                              ),
                              Text(
                                _quantity.toString(),
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              IconButton(
                                icon: const Icon(Icons.add, color: Colors.grey),
                                onPressed: () {
                                  setState(() {
                                    _quantity++; // Tambah kuantitas.
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    // Tombol "Add to cart".
                    GestureDetector(
                      onTap: () {
                        print("Added $_quantity x ${widget.productName} to cart!");
                      },
                      child: Container(
                        height: 55,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: greenColor,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Text(
                              "Add to cart",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 10),
                            Icon(Iconsax.shopping_bag, color: Colors.white, size: 24),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
          // Tombol kembali
          Positioned(
            top: 40,
            left: 16,
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context, _isFavorite);
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 5,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: const Icon(Icons.arrow_back, color: Colors.black, size: 24),
              ),
            ),
          ),
        ],
      ),
    );
  }
}