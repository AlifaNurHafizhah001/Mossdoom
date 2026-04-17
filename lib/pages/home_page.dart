import 'package:flutter/material.dart';
import 'search_page.dart';
import 'cart_page.dart';
import 'wishlist_page.dart';
import 'produk_page.dart';
import '../data_produk.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  static const Color navyColor = Color(0xFF1A234E);

  void _onItemTapped(int index) => setState(() => _selectedIndex = index);

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(milliseconds: 800),
        backgroundColor: navyColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // TANGKAP DATA USERNAME DARI LOGIN PAGE
    final String userLogin =
        ModalRoute.of(context)?.settings.arguments as String? ??
        "Alifa Nur Hafizhah";

    final List<Widget> pages = [
      _buildHomeContent(),
      const SearchPage(),
      const CartPage(),
      const WishlistPage(),
      _buildProfileContent(userLogin), // Kirim nama ke profil
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFEDE6E2),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.notifications_none, color: Colors.white),
          onPressed: () => _showSnackBar("No new notifications."),
        ),
        title: const Text(
          "MOSSDOOM STORE",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
        backgroundColor: navyColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () => Navigator.of(
              context,
            ).pushNamedAndRemoveUntil('/welcome', (route) => false),
          ),
        ],
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: navyColor,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Wishlist',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildHomeContent() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBanner(),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              "Categories",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: navyColor,
              ),
            ),
          ),
          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              children: [
                _categoryItem("Sling Bag", Icons.shopping_bag_outlined),
                _categoryItem("Shoulder", Icons.work_outline),
                _categoryItem("Backpack", Icons.backpack_outlined),
                _categoryItem("Wallet", Icons.account_balance_wallet_outlined),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Text(
              "Best Seller",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: navyColor,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.65,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),
              itemCount: globalProducts.length,
              itemBuilder: (context, index) =>
                  _buildEnhancedProductCard(globalProducts[index]),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildBanner() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(15),
      height: 160,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [navyColor, Color(0xFF3E4A89)],
              ),
              borderRadius: BorderRadius.circular(25),
            ),
          ),
          Positioned(
            right: -10,
            bottom: -10,
            child: Icon(
              Icons.local_mall,
              size: 150,
              color: Colors.white.withOpacity(0.1),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Limited Offer",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const Text(
                  "Discount Up To 50%",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                SizedBox(
                  height: 36,
                  child: ElevatedButton(
                    onPressed: () => _onItemTapped(1),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: navyColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      "Shop Now",
                      style: TextStyle(fontWeight: FontWeight.bold),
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

  Widget _buildEnhancedProductCard(Map<String, dynamic> product) {
    bool isFavorited = globalWishlistItems.any(
      (item) => item['name'] == product['name'],
    );
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  child: product['img'].toString().startsWith('http')
                      // Kalau link dari internet, pake Image.network
                      ? Image.network(
                          product['img'],
                          fit: BoxFit.cover,
                          width: double.infinity,
                          errorBuilder: (c, e, s) => const Icon(
                            Icons.broken_image,
                            size: 50,
                            color: Colors.grey,
                          ),
                        )
                      // Kalau lokal, tetep pake Image.asset
                      : Image.asset(
                          product['img'],
                          fit: BoxFit.cover,
                          width: double.infinity,
                          errorBuilder: (c, e, s) => const Icon(
                            Icons.broken_image,
                            size: 50,
                            color: Colors.grey,
                          ),
                        ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product['name'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      "Rp ${product['price'].toString()}",
                      style: const TextStyle(
                        color: navyColor,
                        fontWeight: FontWeight.bold,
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
                              child: const Icon(
                                Icons.remove_circle_outline,
                                size: 20,
                                color: Colors.grey,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                              ),
                              child: Text(
                                product['qty'].toString(),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () => setState(() => product['qty']++),
                              child: const Icon(
                                Icons.add_circle_outline,
                                size: 20,
                                color: Colors.grey,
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
                                globalCartItems.add(Map.from(product));
                              }
                            });
                            _showSnackBar("Added to Cart!");
                          },
                          child: const CircleAvatar(
                            radius: 15,
                            backgroundColor: navyColor,
                            child: Icon(
                              Icons.add_shopping_cart,
                              size: 15,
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
          Positioned(
            top: 5,
            right: 5,
            child: IconButton(
              icon: Icon(
                isFavorited ? Icons.favorite : Icons.favorite_border,
                color: isFavorited ? Colors.red : navyColor,
              ),
              onPressed: () {
                setState(() {
                  if (isFavorited) {
                    globalWishlistItems.removeWhere(
                      (e) => e['name'] == product['name'],
                    );
                    _showSnackBar("Removed from Wishlist");
                  } else {
                    globalWishlistItems.add(Map.from(product));
                    _showSnackBar("Added to Wishlist!");
                  }
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _categoryItem(String name, IconData icon) {
    return GestureDetector(
      onTap: () => _onItemTapped(1),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 8),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(icon, color: navyColor, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileContent(String name) {
    // Menerima parameter name
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 30),
          const CircleAvatar(
            radius: 45,
            backgroundColor: Colors.white,
            child: Icon(Icons.person_outline, size: 50, color: navyColor),
          ),
          const SizedBox(height: 15),
          Text(
            name,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ), // Tampilan nama dinamis
          const Text(
            "admin@gmail.com",
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 25),
          _profileMenuItem(Icons.shopping_bag_outlined, "My Orders"),
          _profileMenuItem(Icons.favorite_outline, "Wishlist"),
          _profileMenuItem(
            Icons.inventory_2_outlined,
            "Product Management (CRUD)",
          ),
          _profileMenuItem(Icons.settings_outlined, "Settings"),
        ],
      ),
    );
  }

  Widget _profileMenuItem(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: navyColor, size: 22),
        title: Text(title, style: const TextStyle(fontSize: 14)),
        trailing: const Icon(Icons.chevron_right, size: 20),
        onTap: () {
          if (title == "Wishlist") {
            _onItemTapped(3);
          } else if (title == "Product Management (CRUD)") {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProdukPage()),
            ).then((value) {
              // Ini trigger rahasianya! Pas lo pencet 'back' dari halaman CRUD,
              // dia bakal otomatis nge-refresh UI Beranda lo pakai data terbaru.
              setState(() {});
            });
          } else {
            _showSnackBar("$title feature coming soon!");
          }
        },
      ),
    );
  }
}
