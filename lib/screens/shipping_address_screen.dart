import 'package:flutter/material.dart';
import '../models/checkout_manager.dart';
import 'payment_method_screen.dart';

class ShippingAddressScreen extends StatefulWidget {
  const ShippingAddressScreen({super.key});

  @override
  State<ShippingAddressScreen> createState() => _ShippingAddressScreenState();
}

class _ShippingAddressScreenState extends State<ShippingAddressScreen> {
  late TextEditingController _countryController;
  late TextEditingController _cityController;
  late TextEditingController _postcodeController;
  late TextEditingController _streetController;

  @override
  void initState() {
    super.initState();
    final checkout = CheckoutManager.instance;
    _countryController = TextEditingController(text: checkout.country);
    _cityController = TextEditingController(text: checkout.city);
    _postcodeController = TextEditingController(text: checkout.postcode);
    _streetController = TextEditingController(text: checkout.street);
  }

  @override
  void dispose() {
    _countryController.dispose();
    _cityController.dispose();
    _postcodeController.dispose();
    _streetController.dispose();
    super.dispose();
  }

  void _saveAndNext() {
    if (_countryController.text.isEmpty ||
        _cityController.text.isEmpty ||
        _postcodeController.text.isEmpty ||
        _streetController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    CheckoutManager.instance.updateAddress(
      country: _countryController.text,
      city: _cityController.text,
      postcode: _postcodeController.text,
      street: _streetController.text,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const PaymentMethodScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Back Button Row
            Padding(
              padding: const EdgeInsets.only(left: 8, top: 8),
              child: TextButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(
                  Icons.chevron_left,
                  color: Color(0xFF2D2D7F),
                  size: 28,
                ),
                label: const Text(
                  'Back',
                  style: TextStyle(
                    color: Color(0xFF2D2D7F),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),

            // Screen Title
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Shipping Adress',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF2D2D7F),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Form Fields Scrollable Area
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInputField(
                      label: 'Country',
                      controller: _countryController,
                      suffixIcon: const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: Color(0xFF2D2D7F),
                        size: 24,
                      ),
                    ),
                    const SizedBox(height: 24),
                    _buildInputField(
                      label: 'Town / City',
                      controller: _cityController,
                    ),
                    const SizedBox(height: 24),
                    _buildInputField(
                      label: 'Postcode',
                      controller: _postcodeController,
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 24),
                    _buildInputField(
                      label: 'Street',
                      controller: _streetController,
                    ),
                    const SizedBox(height: 32),
                    Text(
                      'This will be your default shipping address.\nThis will be your default billing address.',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[400],
                        height: 1.6,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Footer Button
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _saveAndNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3D3D9E),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Next',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    Widget? suffixIcon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.grey[400],
          ),
        ),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xFF2D2D7F),
          ),
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(vertical: 8),
            suffixIcon: suffixIcon,
            suffixIconConstraints: const BoxConstraints(
              minHeight: 24,
              minWidth: 24,
            ),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: Colors.grey[300]!,
                width: 1.0,
              ),
            ),
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(
                color: Color(0xFF3D3D9E),
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
