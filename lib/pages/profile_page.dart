import 'package:flutter/material.dart';
import 'cart_page.dart';
import 'wishlist_page.dart';
import 'produk_page.dart'; // Import halaman CRUD

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final Color navyColor = const Color(0xFF1A234E);
  final Color accentColor = const Color(0xFFDCC9C0);

  // Snackbar untuk fitur yang belum dibuat
  void _showComingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("$feature feature will be available soon!"),
        backgroundColor: navyColor,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDE6E2),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- HEADER SECTION ---
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: navyColor,
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(50),
                    ),
                  ),
                ),
                Positioned(top: 120, child: _buildProfileImage()),
              ],
            ),

            const SizedBox(height: 70),
            Text(
              "Mossdoom Premium User",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: navyColor,
              ),
            ),
            const Text(
              "user@mossdoom.store",
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),

            const SizedBox(height: 30),

            // --- STATS CARD ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                children: [
                  _buildStatItem("Orders", "12"),
                  const SizedBox(width: 15),
                  _buildStatItem("Vouchers", "5"),
                  const SizedBox(width: 15),
                  _buildStatItem("Points", "1.2k"),
                ],
              ),
            ),

            const SizedBox(height: 35),

            // --- MENU UTAMA ---
            _buildMenuSection("Shopping Activity", [
              _ProfileMenuTile(
                icon: Icons.shopping_cart_outlined,
                title: "My Cart",
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CartPage()),
                ),
              ),
              _ProfileMenuTile(
                icon: Icons.favorite_border,
                title: "My Wishlist",
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const WishlistPage()),
                ),
              ),
            ]),

            // --- MENU CRUD (KHUSUS MINI PROJECT) ---
            _buildMenuSection("Admin Tools", [
              _ProfileMenuTile(
                icon: Icons.inventory_2_outlined,
                title: "Product Management (CRUD)",
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProdukPage()),
                ),
              ),
            ]),

            // --- MENU PENGATURAN ---
            _buildMenuSection("Preferences", [
              _ProfileMenuTile(
                icon: Icons.location_on_outlined,
                title: "Shipping Address",
                onTap: () => _showComingSoon("Shipping Address"),
              ),
              _ProfileMenuTile(
                icon: Icons.settings_outlined,
                title: "Settings",
                onTap: () => _showComingSoon("Settings"),
              ),
              _ProfileMenuTile(
                icon: Icons.help_outline,
                title: "Help Center",
                onTap: () => _showComingSoon("Help Center"),
              ),
            ]),

            const SizedBox(height: 30),

            // --- LOGOUT ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: _buildLogoutButton(),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileImage() {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: CircleAvatar(
        radius: 60,
        backgroundColor: accentColor,
        child: Icon(Icons.person, size: 70, color: navyColor),
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: navyColor,
              ),
            ),
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuSection(String sectionTitle, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 30, bottom: 10, top: 10),
          child: Text(
            sectionTitle.toUpperCase(),
            style: TextStyle(
              color: navyColor.withOpacity(0.5),
              fontWeight: FontWeight.bold,
              fontSize: 11,
              letterSpacing: 1.2,
            ),
          ),
        ),
        ...items,
      ],
    );
  }

  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: OutlinedButton.icon(
        onPressed: () => Navigator.of(
          context,
        ).pushNamedAndRemoveUntil('/', (route) => false),
        icon: const Icon(Icons.logout_rounded, size: 20),
        label: const Text(
          "Logout Account",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.redAccent,
          side: const BorderSide(color: Colors.redAccent, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }
}

class _ProfileMenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _ProfileMenuTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(15),
          splashColor: const Color(0xFF1A234E).withOpacity(0.1),
          child: ListTile(
            leading: Icon(icon, color: const Color(0xFF1A234E)),
            title: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A234E),
                fontSize: 15,
              ),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 14,
              color: Colors.grey,
            ),
          ),
        ),
      ),
    );
  }
}
