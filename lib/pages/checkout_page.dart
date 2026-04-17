import 'package:flutter/material.dart';

class CheckoutPage extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;

  const CheckoutPage({super.key, required this.cartItems});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();
  final Color navyColor = const Color(0xFF1A234E);

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  String? _selectedCourier;
  String _paymentMethod = 'Bank Transfer';
  bool _useInsurance = false;

  final double _shippingFee = 25000;
  final double _insuranceFee = 5000;

  // Fungsi helper untuk membersihkan string harga menjadi double
  double _parsePrice(dynamic rawPrice) {
    if (rawPrice == null) return 0;
    if (rawPrice is num) return rawPrice.toDouble();
    if (rawPrice is String) {
      // Menghapus "Rp", titik, dan spasi
      String cleaned = rawPrice.replaceAll(RegExp(r'[^0-9]'), '');
      return double.tryParse(cleaned) ?? 0;
    }
    return 0;
  }

  double get _productSubtotal {
    return widget.cartItems.fold(0, (sum, item) {
      final price = _parsePrice(item['price']);
      final qty = (item['quantity'] ?? item['qty'] ?? 1).toDouble();
      return sum + (price * qty);
    });
  }

  double get _totalPayment {
    double total = _productSubtotal + _shippingFee;
    if (_useInsurance) total += _insuranceFee;
    return total;
  }

  void _processCheckout() {
    if (_formKey.currentState!.validate()) {
      if (_selectedCourier == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please select a shipping courier first!"),
            backgroundColor: Colors.orange,
          ),
        );
        return;
      }

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 60),
              const SizedBox(height: 15),
              const Text(
                "Order Placed!",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 10),
              Text(
                "Order for ${_nameController.text} is being processed.\nTotal: Rp ${_totalPayment.toStringAsFixed(0)}",
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: navyColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: const Text("OK", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDE6E2),
      appBar: AppBar(
        title: const Text(
          "CHECKOUT",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
        backgroundColor: navyColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionTitle("Shipping Information"),
              const SizedBox(height: 15),
              _buildTextField(
                label: "Full Name",
                controller: _nameController,
                icon: Icons.person_outline,
              ),
              _buildTextField(
                label: "Phone Number",
                controller: _phoneController,
                icon: Icons.phone_android,
                keyboardType: TextInputType.phone,
              ),
              _buildTextField(
                label: "Shipping Address",
                controller: _addressController,
                icon: Icons.location_on_outlined,
              ),
              const SizedBox(height: 25),
              _sectionTitle("Shipping Courier"),
              const SizedBox(height: 10),
              _buildCourierDropdown(),
              const SizedBox(height: 25),
              _sectionTitle("Product Review"),
              const SizedBox(height: 10),
              ...widget.cartItems.map((item) => _buildProductCard(item)),
              const SizedBox(height: 25),
              _sectionTitle("Payment Method"),
              _buildRadioPayment("Bank Transfer", Icons.account_balance),
              _buildRadioPayment("E-Wallet", Icons.wallet),
              _buildRadioPayment("Cash on Delivery (COD)", Icons.handshake),
              const SizedBox(height: 20),
              _buildInsuranceSwitch(),
              const SizedBox(height: 25),
              _sectionTitle("Payment Details"),
              const SizedBox(height: 10),
              _buildPaymentDetails(),
              const SizedBox(height: 30),
              _buildOrderButton(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> item) {
    double itemPrice = _parsePrice(
      item['price'],
    ); // Membersihkan harga per item

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              item['img'] ?? '',
              width: 55,
              height: 55,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 55,
                height: 55,
                color: Colors.grey[200],
                child: Icon(Icons.shopping_bag, color: navyColor),
              ),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['name'] ?? 'Product Name',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  "Quantity: ${item['quantity'] ?? item['qty'] ?? 1}",
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ),
          Text(
            "Rp ${itemPrice.toStringAsFixed(0)}",
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ],
      ),
    );
  }

  // Widget helper lainnya tetap sama...
  Widget _sectionTitle(String title) => Text(
    title,
    style: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.bold,
      color: navyColor,
    ),
  );

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: (v) => v == null || v.isEmpty ? "$label is required" : null,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: navyColor),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildCourierDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedCourier,
          hint: const Text("Select Courier"),
          isExpanded: true,
          items: [
            'JNE Express',
            'J&T Express',
            'SiCepat',
            'GoSend',
          ].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
          onChanged: (val) => setState(() => _selectedCourier = val),
        ),
      ),
    );
  }

  Widget _buildRadioPayment(String value, IconData icon) {
    return RadioListTile(
      title: Text(value, style: const TextStyle(fontSize: 14)),
      secondary: Icon(icon, color: navyColor, size: 20),
      value: value,
      groupValue: _paymentMethod,
      activeColor: navyColor,
      onChanged: (val) => setState(() => _paymentMethod = val.toString()),
    );
  }

  Widget _buildInsuranceSwitch() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: SwitchListTile(
        title: const Text(
          "Shipping Insurance",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        subtitle: const Text(
          "Protect your item from damage",
          style: TextStyle(fontSize: 11),
        ),
        value: _useInsurance,
        activeColor: navyColor,
        onChanged: (val) => setState(() => _useInsurance = val),
      ),
    );
  }

  Widget _buildPaymentDetails() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _priceRow("Subtotal for Products", _productSubtotal),
          _priceRow("Subtotal Shipping", _shippingFee),
          if (_useInsurance) _priceRow("Shipping Insurance", _insuranceFee),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Total Payment",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text(
                "Rp ${_totalPayment.toStringAsFixed(0)}",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.orange,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _priceRow(String label, double price) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          Text(
            "Rp ${price.toStringAsFixed(0)}",
            style: const TextStyle(fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: _processCheckout,
        style: ElevatedButton.styleFrom(
          backgroundColor: navyColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: const Text(
          "CONFIRM ORDER",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
