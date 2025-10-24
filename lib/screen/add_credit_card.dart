import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// saya gunakan 'StatefulWidget' karena ada elemen yang berubah, seperti input teks dan tombol switch.
class AddCreditCard extends StatefulWidget {
  const AddCreditCard({super.key});

  @override
  State<AddCreditCard> createState() => _AddCreditCardPageState();
}

class _AddCreditCardPageState extends State<AddCreditCard> {
  // variabel untuk mengontrol status toggle "Save this card". Defaultnya true (disimpan).
  bool _saveCard = true; 

  // variabel-variabel ini akan menampilkan data di tampilan kartu kredit (placeholder awal).
  String _cardNumber = "XXXX XXXX XXXX 8790"; 
  String _cardHolder = "RUSSELL AUSTIN"; 
  String _expiryDate = "01/22"; 

   @override
  Widget build(BuildContext context) {
    const greenColor = Color(0xFF5DBE5A);
    const darkGreenColor = Color(0xFF4CAF50);

    return Scaffold(
      backgroundColor: Colors.white, 
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0, 
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            // tombol kembali
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Add Credit Card",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView( // memungkinkan konten di-scroll jika terlalu panjang.
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, 
          children: [
            // memanggil widget yang akan menampilkan desain kartu kredit virtual.
            _buildCreditCardDisplay(greenColor, darkGreenColor), 
            const SizedBox(height: 30), 

            _buildTextField(
              hintText: "Name on the card",
              icon: Icons.person_outline,
              onChanged: (value) {
                // saat nama diketik, tampilan nama di kartu virtual akan diperbarui.
                setState(() {
                  _cardHolder = value.toUpperCase().isEmpty ? "CARD HOLDER" : value.toUpperCase();
                });
              },
            ),
            const SizedBox(height: 15),
            // field input untuk nomor kartu.
            _buildTextField(
              hintText: "Card number",
              icon: Icons.credit_card_outlined,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly, // memastikan hanya digit
                CardNumberInputFormatter(), // format otomatis spasi setiap 4 digit.
              ],
              onChanged: (value) {
                // saat nomor diketik, tampilan nomor di kartu virtual akan diperbarui.
                setState(() {
                  _cardNumber = value.isEmpty ? "XXXX XXXX XXXX XXXX" : value;
                });
              },
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    hintText: "Month / Year",
                    icon: Icons.calendar_today_outlined,
                    keyboardType: TextInputType.number, 
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      ExpiryDateInputFormatter(), // format otomatis dengan slash (/)
                    ],
                    onChanged: (value) {
                      // saat tanggal diketik, tampilan tanggal di kartu virtual akan diperbarui.
                      setState(() {
                        _expiryDate = value.isEmpty ? "MM/YY" : value;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildTextField(
                    hintText: "cvv",
                    icon: Icons.lock_outline,
                    keyboardType: TextInputType.number, 
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(3), 
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // bagian untuk opsi "Save this card" dengan Switch.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Save this card",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                Switch(
                  value: _saveCard, 
                  onChanged: (value) {
                    setState(() {
                      _saveCard = value;
                    });
                  },
                  activeColor: greenColor, 
                ),
              ],
            ),
            const SizedBox(height: 30),

            // tombol "Add credit card"
            SizedBox(
              width: double.infinity, 
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  print("Add credit card button pressed!");
                  Navigator.pop(context); 
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: greenColor, 
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15), 
                  ),
                ),
                child: const Text(
                  "Add credit card",
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // widget pembantu untuk membuat field input teks yang konsisten.
  Widget _buildTextField({
    required String hintText, // Teks placeholder.
    required IconData icon, // Ikon di awal field.
    TextInputType keyboardType = TextInputType.text, // Tipe keyboard.
    List<TextInputFormatter>? inputFormatters, // Format input (misal spasi nomor kartu).
    Function(String)? onChanged, // Aksi saat teks berubah.
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        onChanged: onChanged,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.grey.shade700),
          hintText: hintText,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
        ),
      ),
    );
  }

  // widget untuk menampilkan desain kartu kredit virtual.
  Widget _buildCreditCardDisplay(Color startColor, Color endColor) { 
    return Container(
      width: double.infinity,
      height: 200,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient( 
          colors: [
            Color(0xFF86D58C), 
            Color(0xFF5DBE5A), 
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5DBE5A).withOpacity(0.4),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack( // menggunakan Stack untuk menumpuk elemen-elemen di atas kartu.
        children: [
          Positioned(
            top: 0,
            left: 0,
            child: Row(
              children: [
                Container(
                  width: 35,
                  height: 35,
                  decoration: const BoxDecoration(
                    color: Color(0xFFEB001B),
                    shape: BoxShape.circle,
                  ),
                ),
                Transform.translate(
                  offset: const Offset(-15, 0), 
                  child: Container(
                    width: 35,
                    height: 35,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF79E1B),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: Icon(Icons.more_vert, color: Colors.white.withOpacity(0.7)),
          ),
          // lingkaran transparan dekoratif di pojok kanan atas.
          Positioned(
            top: 10,
            right: -20,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
            ),
          ),
          // menampilkan nomor kartu yang diperbarui dari input pengguna.
          Positioned(
            bottom: 40,
            left: 0,
            child: Text(
              _cardNumber, 
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.5, 
              ),
            ),
          ),
          // menampilkan label "CARD HOLDER" dan nama pemegang kartu.
          Positioned(
            bottom: 15,
            left: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "CARD HOLDER",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 10,
                  ),
                ),
                Text(
                  _cardHolder, 
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          // menampilkan label "EXPIRES" dan tanggal kadaluarsa.
          Positioned(
            bottom: 15,
            right: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "EXPIRES",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 10,
                  ),
                ),
                Text(
                  _expiryDate, 
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          // elemen dekoratif kecil di kartu.
          Positioned(
            top: 40, 
            right: 30, 
            child: Container(
              width: 15,
              height: 15,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.4),
                borderRadius: BorderRadius.circular(5), 
              ),
            ),
          ),
           Positioned(
            top: 55, 
            right: 15, 
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Custom Formatter untuk nomor kartu kredit: menambahkan spasi setiap 4 digit.
class CardNumberInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) {
      return newValue.copyWith(text: '');
    }

    var newText = newValue.text;
    if (newText.length > 16) { 
      newText = newText.substring(0, 16);
    }

    var buffer = StringBuffer();
    for (int i = 0; i < newText.length; i++) {
      buffer.write(newText[i]);
      var nonZeroIndex = i + 1;
      if (nonZeroIndex % 4 == 0 && nonZeroIndex != newText.length) {
        buffer.write(' '); 
      }
    }

    var string = buffer.toString();
    return newValue.copyWith(
      text: string,
      selection: TextSelection.collapsed(offset: string.length), 
    );
  }
}

// Custom Formatter untuk tanggal kadaluarsa kartu: menambahkan slash (/) setelah 2 digit pertama.
class ExpiryDateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) {
      return newValue.copyWith(text: '');
    }

    var newText = newValue.text;
    if (newText.length > 4) { 
      newText = newText.substring(0, 4);
    }

    var buffer = StringBuffer();
    for (int i = 0; i < newText.length; i++) {
      buffer.write(newText[i]);
      if (i == 1 && newText.length > 2) { 
        buffer.write('/');
      }
    }

    var string = buffer.toString();
    return newValue.copyWith(
      text: string,
      selection: TextSelection.collapsed(offset: string.length),
    );
  }
}