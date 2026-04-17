import '../data_produk.dart';
import 'package:flutter/material.dart';
import 'cart_page.dart';
import 'wishlist_page.dart';
import 'detail_produk_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  final Color navyColor = const Color(0xFF1A234E);
  RangeValues _currentRangeValues = const RangeValues(0, 1500000);

  List<Map<String, dynamic>> _filteredProducts = [];

  @override
  void initState() {
    _filteredProducts = List.from(globalProducts);
    super.initState();
  }

  void _runFilter() {
    setState(() {
      _filteredProducts = globalProducts.where((item) {
        final matchesName = item["name"].toLowerCase().contains(
          _searchController.text.toLowerCase(),
        );
        final matchesPrice =
            item["price"] >= _currentRangeValues.start &&
            item["price"] <= _currentRangeValues.end;
        return matchesName && matchesPrice;
      }).toList();
    });
  }

  Map<String, dynamic> _prepareDataForExternalPage(
    Map<String, dynamic> product,
  ) {
    Map<String, dynamic> data = Map.from(product);
    return data;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDE6E2),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  // Banner Section
                  Container(
                    width: double.infinity,
                    height: 120,
                    margin: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      gradient: LinearGradient(
                        colors: [navyColor, const Color(0xFF303F82)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: Stack(
                        children: [
                          Positioned(
                            right: -30,
                            top: -20,
                            child: Container(
                              width: 130,
                              height: 130,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.05),
                              ),
                            ),
                          ),
                          Positioned(
                            right: 10,
                            bottom: -40,
                            child: Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.03),
                              ),
                            ),
                          ),
                          const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "MOSSDOOM",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 4,
                                  ),
                                ),
                                Text(
                                  "EXCLUSIVE COLLECTIONS",
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 10,
                                    letterSpacing: 2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Search & Action Buttons
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: TextField(
                              controller: _searchController,
                              onChanged: (_) => _runFilter(),
                              textAlignVertical: TextAlignVertical.center,
                              decoration: InputDecoration(
                                hintText: "Search collections...",
                                prefixIcon: Icon(
                                  Icons.search,
                                  color: navyColor,
                                ),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.fromLTRB(
                                  15,
                                  0,
                                  15,
                                  3,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        _iconActionBtn(
                          Icons.favorite_border,
                          () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const WishlistPage(),
                            ),
                          ).then((_) => setState(() {})),
                        ),
                        const SizedBox(width: 8),
                        _iconActionBtn(
                          Icons.shopping_cart_outlined,
                          () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const CartPage(),
                            ),
                          ).then((_) => setState(() {})),
                        ),
                      ],
                    ),
                  ),
                  // Price Range Slider
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 25,
                      vertical: 20,
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Price Range",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Max: Rp ${_currentRangeValues.end.round()}",
                              style: TextStyle(
                                color: navyColor,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        RangeSlider(
                          values: _currentRangeValues,
                          min: 0,
                          max: 1500000,
                          activeColor: navyColor,
                          inactiveColor: Colors.white,
                          onChanged: (val) {
                            setState(() {
                              _currentRangeValues = val;
                              _runFilter();
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Product Grid
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.72, // Diatur agar pas dengan konten bawah
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) =>
                      _buildProductCard(_filteredProducts[index]),
                  childCount: _filteredProducts.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _iconActionBtn(IconData icon, VoidCallback onTap) {
    return Container(
      height: 50,
      width: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: IconButton(
        icon: Icon(icon, color: navyColor, size: 22),
        onPressed: onTap,
      ),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product) {
    bool isFavorited = globalWishlistItems.any(
      (item) => item['name'] == product['name'],
    );

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                DetailProdukPage(product: _prepareDataForExternalPage(product)),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  // PENYESUAIAN GAMBAR: Menggunakan double.infinity agar penuh
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                    child: product['img'].toString().startsWith('http')
                        ? Image.network(
                            product['img'],
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                            errorBuilder: (c, e, s) =>
                                const Center(child: Icon(Icons.broken_image)),
                          )
                        : Image.asset(
                            product['img'],
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                            errorBuilder: (c, e, s) =>
                                const Center(child: Icon(Icons.broken_image)),
                          ),
                  ),
                  // PENYESUAIAN POSISI WISHLIST: Dipojokkan
                  Positioned(
                    top: 5,
                    right: 5,
                    child: CircleAvatar(
                      backgroundColor: Colors.white.withOpacity(0.5),
                      radius: 16,
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        icon: Icon(
                          isFavorited ? Icons.favorite : Icons.favorite_border,
                          color: isFavorited ? Colors.red : navyColor,
                          size: 18,
                        ),
                        onPressed: () {
                          setState(() {
                            if (isFavorited) {
                              globalWishlistItems.removeWhere(
                                (e) => e['name'] == product['name'],
                              );
                            } else {
                              globalWishlistItems.add(
                                _prepareDataForExternalPage(product),
                              );
                            }
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product['name'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    product['displayPrice'],
                    style: TextStyle(
                      color: navyColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => setState(() {
                              if (product['qty'] > 1) product['qty']--;
                            }),
                            child: Icon(
                              Icons.remove_circle_outline,
                              size: 18,
                              color: Colors.grey[600],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            child: Text(
                              product['qty'].toString(),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => setState(() {
                              product['qty']++;
                            }),
                            child: Icon(
                              Icons.add_circle_outline,
                              size: 18,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            int idx = globalCartItems.indexWhere(
                              (e) => e['name'] == product['name'],
                            );
                            if (idx != -1) {
                              globalCartItems[idx]['qty'] += product['qty'];
                            } else {
                              globalCartItems.add(
                                _prepareDataForExternalPage(product),
                              );
                            }
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text("Added to Cart!"),
                              backgroundColor: navyColor,
                              duration: const Duration(milliseconds: 500),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        child: CircleAvatar(
                          radius: 14,
                          backgroundColor: navyColor,
                          child: const Icon(
                            Icons.add_shopping_cart,
                            size: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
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
