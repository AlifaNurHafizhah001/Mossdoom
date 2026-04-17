import 'package:flutter/material.dart';
import '../data_produk.dart'; // Import pusat data
import 'form_produk_page.dart';

class ProdukPage extends StatefulWidget {
  const ProdukPage({super.key});

  @override
  State<ProdukPage> createState() => _ProdukPageState();
}

class _ProdukPageState extends State<ProdukPage> {
  final Color navyColor = const Color(0xFF1A234E);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mossdoom Inventory"),
        backgroundColor: navyColor,
        foregroundColor: Colors.white,
      ),
      body: globalProducts.isEmpty
          ? const Center(child: Text("Belum ada produk."))
          : ListView.builder(
              itemCount: globalProducts.length,
              itemBuilder: (context, index) {
                final produk = globalProducts[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ListTile(
                    leading: Image.asset(
                      produk['img'],
                      width: 50,
                      errorBuilder: (c, e, s) => const Icon(Icons.image),
                    ),
                    title: Text(
                      produk['name'],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(produk['displayPrice']),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => FormProdukPage(
                                  produk: produk,
                                  index: index,
                                ),
                              ),
                            );
                            setState(() {});
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              globalProducts.removeAt(index);
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: navyColor,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FormProdukPage()),
          );
          setState(() {});
        },
      ),
    );
  }
}
