import 'package:flutter/material.dart';
import '../data_produk.dart';

class FormProdukPage extends StatefulWidget {
  final Map<String, dynamic>? produk;
  final int? index;

  const FormProdukPage({super.key, this.produk, this.index});

  @override
  State<FormProdukPage> createState() => _FormProdukPageState();
}

class _FormProdukPageState extends State<FormProdukPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  // 1. Bikin controller baru buat input gambar
  final TextEditingController _imgController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.produk != null) {
      _nameController.text = widget.produk!['name'];
      _priceController.text = widget.produk!['price'].toString();

      // 2. Isi nilai gambar kalau lagi mode Edit produk
      _imgController.text = widget.produk!['img'] ?? '';
    } else {
      // Kasih nilai default kalau lagi Add produk baru biar user ada bayangan
      _imgController.text = 'assets/images/default.png';
    }
  }

  void _saveData() {
    if (_formKey.currentState!.validate()) {
      final String name = _nameController.text;
      final int price = int.parse(_priceController.text);

      // 3. Ambil data teks dari form gambar
      final String img = _imgController.text;

      final Map<String, dynamic> newData = {
        'name': name,
        'price': price,
        'displayPrice':
            'Rp ${price.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}',
        'img': img, // 4. Masukin ke daftar data produk yang mau disave
        'category': 'New Arrival',
        'qty': 1,
      };

      setState(() {
        if (widget.index != null) {
          globalProducts[widget.index!] = newData;
        } else {
          globalProducts.add(newData);
        }
      });
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.produk == null ? "Add Product" : "Edit Product"),
        backgroundColor: const Color(0xFF1A234E),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        // Tambahin ini biar kalau keyboard muncul gak nabrak
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: "Product Name"),
                validator: (value) => value!.isEmpty ? "Cannot be empty" : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(
                  labelText: "Price (Numbers only)",
                ),
                keyboardType: TextInputType.number,
                validator: (value) => value!.isEmpty ? "Cannot be empty" : null,
              ),
              const SizedBox(height: 15),
              // 5. Ini tampilan inputan buat Gambarnya
              TextFormField(
                controller: _imgController,
                decoration: const InputDecoration(
                  labelText: "Image Path / URL",
                  hintText: "Contoh: assets/images/nama_tas.png",
                ),
                validator: (value) => value!.isEmpty ? "Cannot be empty" : null,
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: _saveData,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A234E),
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text(
                  "SAVE PRODUCT",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
