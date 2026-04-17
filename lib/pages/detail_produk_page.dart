import 'package:flutter/material.dart';
import 'checkout_page.dart';

class DetailProdukPage extends StatefulWidget {
  final Map<String, dynamic> product;

  const DetailProdukPage({super.key, required this.product});

  @override
  State<DetailProdukPage> createState() => _DetailProdukPageState();
}

class _DetailProdukPageState extends State<DetailProdukPage> {
  // Variabel untuk menyimpan status wishlist
  bool isWishlisted = false;

  @override
  Widget build(BuildContext context) {
    final Color navyColor = const Color(0xFF1A234E);

    return Scaffold(
      backgroundColor: const Color(0xFFEDE6E2),
      appBar: AppBar(
        title: const Text(
          "Detail Produk",
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Section
            Stack(
              children: [
                Image.asset(
                  widget.product['img'] ?? '',
                  width: double.infinity,
                  height: 400,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 400,
                    color: Colors.grey[300],
                    child: const Icon(Icons.image_not_supported, size: 50),
                  ),
                ),
                Positioned(
                  top: 20,
                  right: 20,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      // LOGIKA WISHLIST DISINI
                      icon: Icon(
                        isWishlisted ? Icons.favorite : Icons.favorite_border,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        setState(() {
                          isWishlisted = !isWishlisted;
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product['displayPrice'] ??
                        widget.product['price'] ??
                        "Rp 0",
                    style: TextStyle(
                      fontSize: 24,
                      color: navyColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.product['name'] ?? "Nama Produk",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Divider(),

                  _buildDetailRow(
                    "Category",
                    widget.product['category'] ?? "Tas Wanita",
                  ),
                  _buildDetailRow("Stock", "Available (12)"),
                  _buildDetailRow("Weight", "500 grams"),

                  const SizedBox(height: 20),
                  const Text(
                    "Deskripsi Produk",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Original MOSSDOOM bag with an elegant design. Suitable for both formal and casual occasions. Made from high-quality synthetic leather that is durable and easy to clean.",
                    style: TextStyle(color: Colors.black87, height: 1.5),
                  ),

                  const SizedBox(height: 120),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomSheet: Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: navyColor,
            minimumSize: const Size.fromHeight(50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CheckoutPage(
                  cartItems: [
                    {
                      ...widget.product,
                      'price':
                          widget.product['price'] ??
                          widget.product['displayPrice'],
                      'quantity': 1,
                    },
                  ],
                ),
              ),
            );
          },
          child: const Text(
            "CHECKOUT NOW",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(label, style: const TextStyle(color: Colors.grey)),
          ),
          Text(": $value", style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
