import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ShoppingCart extends StatefulWidget {
  const ShoppingCart({super.key});

  @override
  State<ShoppingCart> createState() => _ShoppingCartState();
}

class _ShoppingCartState extends State<ShoppingCart> {
  // List produk yang ada di keranjang
  final List<CartItem> _cartItems = [
    CartItem(
        id: '1',
        name: 'Fresh Broccoli',
        image: 'assets/images/broccoli.jpg', 
        pricePerUnit: 2.22,
        weight: '1.50 lbs',
        quantity: 4),
    CartItem(
        id: '2',
        name: 'Grape',
        image: 'assets/images/grape.jpg', 
        pricePerUnit: 2.22,
        weight: '5.0 lbs',
        quantity: 4),
    CartItem(
        id: '3',
        name: 'Avocado',
        image: 'assets/images/avocado.jpg', 
        pricePerUnit: 2.22,
        weight: '1.50 lbs',
        quantity: 4),
    CartItem(
        id: '4',
        name: 'Peach',
        image: 'assets/images/peach2.jpg', 
        pricePerUnit: 2.22,
        weight: 'dozen',
        quantity: 4),
  ];

  // Menambah kuantitas item
  void _increaseQuantity(String id) {
    setState(() { // Rebuild UI setelah perubahan data
      final index = _cartItems.indexWhere((item) => item.id == id);
      if (index != -1) {
        _cartItems[index].quantity++;
      }
    });
  }

  // Mengurangi kuantitas item
  void _decreaseQuantity(String id) {
    setState(() { 
      final index = _cartItems.indexWhere((item) => item.id == id);
      if (index != -1 && _cartItems[index].quantity > 1) {
        _cartItems[index].quantity--;
      } else if (index != -1 && _cartItems[index].quantity == 1) {
        // Mengurangi kuantitas jadi 0, item tetap ada sampai di-swipe
         _cartItems[index].quantity--;
      }
    });
  }

  // Menghapus item dari keranjang
  void _removeItem(String id) {
    setState(() { 
      _cartItems.removeWhere((item) => item.id == id);
    });
    // Menampilkan pesan notifikasi
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Item berhasil dihapus!")),
    );
  }

  // Getter untuk menghitung subtotal total harga item
  double get _subtotal {
    return _cartItems.fold(
        0.0, (sum, item) => sum + (item.pricePerUnit * item.quantity));
  }

  final double _shippingCharges = 1.6; // Biaya pengiriman tetap

  @override
  Widget build(BuildContext context) {
    const greenColor = Color(0xFF5DBE5A);

    return Scaffold(
      backgroundColor: greenColor, 
      body: Column(
        children: [
          // Bagian AppBar kustom
          Padding(
            padding: const EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 10),
            child: Row(
              children: [
                GestureDetector( // Tombol kembali
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 24),
                ),
                const Expanded( // Judul halaman
                  child: Text(
                    "Shopping Cart",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 24), // Spacer
              ],
            ),
          ),
          // Konten utama keranjang belanja
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: _cartItems.isEmpty // Kondisi jika keranjang kosong
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Iconsax.bag_2, size: 80, color: Colors.grey.shade400),
                                const SizedBox(height: 10),
                                Text(
                                  "Your cart is empty",
                                  style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.grey.shade600),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder( // Menampilkan daftar item jika tidak kosong
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                            itemCount: _cartItems.length,
                            itemBuilder: (context, index) {
                              final item = _cartItems[index];
                              return CartItemSwipeable( // Widget custom untuk setiap item dengan swipe-to-delete
                                item: item,
                                greenColor: greenColor,
                                onIncrease: _increaseQuantity,
                                onDecrease: _decreaseQuantity,
                                onRemove: _removeItem,
                              );
                            },
                          ),
                  ),
                  // Bagian Total harga dan tombol Checkout
                  if (_cartItems.isNotEmpty) // Tampilkan hanya jika ada item
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [ 
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, -5),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row( // Subtotal
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Subtotal", style: TextStyle(color: Colors.grey.shade600, fontSize: 16)),
                              Text("\$${_subtotal.toStringAsFixed(2)}", style: const TextStyle(fontSize: 16)),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row( // Biaya pengiriman
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Shipping charges", style: TextStyle(color: Colors.grey.shade600, fontSize: 16)),
                              Text("\$${_shippingCharges.toStringAsFixed(2)}", style: const TextStyle(fontSize: 16)),
                            ],
                          ),
                          const Divider(height: 25, thickness: 1, color: Colors.black12),
                          Row( // Total akhir
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text("Total", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              Text("\$${(_subtotal + _shippingCharges).toStringAsFixed(2)}",
                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            ],
                          ),
                          const SizedBox(height: 20),
                          SizedBox( // Tombol Checkout
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: () {
                                // Aksi saat tombol checkout ditekan
                                print("Checkout tapped!");
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: greenColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                              child: const Text(
                                "Checkout",
                                style: TextStyle(color: Colors.white, fontSize: 18),
                              ),
                            ),
                          ),
                        ],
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
}

// Model data untuk setiap item di keranjang
class CartItem {
  final String id;
  final String name;
  final String image;
  final double pricePerUnit;
  final String weight;
  int quantity; // Quantity tidak final karena bisa diubah

  CartItem({
    required this.id,
    required this.name,
    required this.image,
    required this.pricePerUnit,
    required this.weight,
    this.quantity = 1,
  });
}

// Widget untuk menampilkan satu item keranjang dengan fungsionalitas swipe-to-delete
class CartItemSwipeable extends StatelessWidget {
  final CartItem item;
  final Color greenColor;
  final Function(String) onIncrease; // Callback untuk menambah kuantitas
  final Function(String) onDecrease; // Callback untuk mengurangi kuantitas
  final Function(String) onRemove; // Callback untuk menghapus item

  const CartItemSwipeable({
    super.key,
    required this.item,
    required this.greenColor,
    required this.onIncrease,
    required this.onDecrease,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible( // Widget utama untuk fungsionalitas swipe
      key: ValueKey(item.id), // Key unik untuk identifikasi item saat di-dismiss
      direction: DismissDirection.endToStart, // Hanya bisa di-swipe dari kanan ke kiri
      onDismissed: (direction) { // Dipanggil saat item berhasil di-swipe
        if (direction == DismissDirection.endToStart) {
          onRemove(item.id); // Panggil fungsi penghapusan item
        }
      },
      background: Container( // Tampilan di belakang item saat di-swipe (ikon tempat sampah)
        margin: const EdgeInsets.only(bottom: 15),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20.0),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(15),
        ),
        child: const Icon(Iconsax.trash, color: Colors.white, size: 30),
      ),
      child: Container( // Tampilan utama item keranjang
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [ 
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 8,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Row(
          children: [
            // Gambar Produk
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(
                  image: AssetImage(item.image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 15),
            // Detail Produk (nama, harga per unit, berat)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "\$${item.pricePerUnit.toStringAsFixed(2)} x ${item.quantity}",
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  Text(
                    item.name,
                    style: const TextStyle(fontSize: 16),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    item.weight,
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                  ),
                ],
              ),
            ),
            // Tombol untuk mengubah kuantitas (+/-)
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  IconButton( // Tombol kurangi kuantitas
                    icon: const Icon(Icons.remove, size: 20),
                    onPressed: () => onDecrease(item.id),
                    color: Colors.grey.shade700,
                  ),
                  Text( // Tampilan kuantitas
                    item.quantity.toString(),
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  IconButton( // Tombol tambah kuantitas
                    icon: const Icon(Icons.add, size: 20),
                    onPressed: () => onIncrease(item.id),
                    color: greenColor,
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