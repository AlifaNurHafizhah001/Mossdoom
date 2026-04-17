// data_produk.dart
import 'package:flutter/material.dart';

// Definisi variabel global di level top-level (di luar class)
List<Map<String, dynamic>> globalWishlistItems = [];
List<Map<String, dynamic>> globalCartItems = [];
List<Map<String, dynamic>> globalProducts = [
  {
    'name': 'Tas Wanita Narrie Bag',
    'price': 229000,
    'displayPrice': 'Rp 299.000',
    'img': 'assets/images/Tas Wanita Narrie Bag.png',
    'category': 'Sling Bag',
    'qty': 1,
  },
  {
    'name': 'Tas Wanita Doce Bag',
    'price': 244999,
    'displayPrice': 'Rp 244.999',
    'img': 'assets/images/Tas Wanita Doce Bag.png',
    'category': 'Sling Bag',
    'qty': 1,
  },
  {
    'name': 'Tas Wanita Renee Bag',
    'price': 179000,
    'displayPrice': 'Rp 179.000',
    'img': 'assets/images/Tas Wanita Renee Bag.png',
    'category': 'Shoulder Bag',
    'qty': 1,
  },
  {
    'name': 'Tas Wanita Gradien Hand Bag',
    'price': 278999,
    'displayPrice': 'Rp 278.999',
    'img': 'assets/images/Tas Wanita Gradien Hand Bag.png',
    'category': 'Sling Bag',
    'qty': 1,
  },
  {
    'name': 'Tas Selempang Wanita Balerie',
    'price': 184999,
    'displayPrice': 'Rp 184.999',
    'img': 'assets/images/Tas Selempang Wanita Balerie.png',
    'category': 'Shoulder Bag',
    'qty': 1,
  },
  {
    'name': 'Tas Wanita Marcia Bag',
    'price': 203999,
    'displayPrice': 'Rp 203.999',
    'img': 'assets/images/Tas Wanita Marcia Bag.png',
    'category': 'Sling Bag',
    'qty': 1,
  },
  {
    'name': 'Tas Ransel Wanita Breton Backpack',
    'price': 209000,
    'displayPrice': 'Rp 209.000',
    'img': 'assets/images/Tas Ransel Wanita Breton Backpack.png',
    'category': 'Backpack',
    'qty': 1,
  },
  {
    'name': 'Nora Card Holder Dompet Mini Wanita',
    'price': 202000,
    'displayPrice': 'Rp 56.900',
    'img': 'assets/images/Nora Card Holder Dompet Mini Wanita.png',
    'category': 'Wallet',
    'qty': 1,
  },
  // ... data lainnya
];
