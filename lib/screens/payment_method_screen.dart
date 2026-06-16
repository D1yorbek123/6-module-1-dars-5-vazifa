import 'package:flutter/material.dart';
import '../models/checkout_manager.dart';
import 'checkout_screen.dart';

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  late String _selectedType;
  late TextEditingController _nameController;
  late TextEditingController _cardController;
  late TextEditingController _expiryController;
  late TextEditingController _cvcController;
  late bool _isDefaultPayment;

  @override
  void initState() {
    super.initState();
    final checkout = CheckoutManager.instance;
    _selectedType = checkout.paymentType;
    _nameController = TextEditingController(text: checkout.cardholderName);
    _cardController = TextEditingController(text: checkout.cardNumber);
    _expiryController = TextEditingController(text: checkout.expiryDate);
    _cvcController = TextEditingController(text: checkout.cvc);
    _isDefaultPayment = checkout.isDefaultPayment;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _cardController.dispose();
    _expiryController.dispose();
    _cvcController.dispose();
    super.dispose();
  }

  void _saveAndNext() {
    if (_nameController.text.isEmpty ||
        _cardController.text.isEmpty ||
        _expiryController.text.isEmpty ||
        _cvcController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    CheckoutManager.instance.updatePayment(
      paymentType: _selectedType,
      cardholderName: _nameController.text,
      cardNumber: _cardController.text,
      expiryDate: _expiryController.text,
      cvc: _cvcController.text,
      isDefaultPayment: _isDefaultPayment,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const CheckoutSummaryScreen(),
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
                'Payment Method',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF2D2D7F),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Main Content Area
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Payment Selector cards row
                    Row(
                      children: [
                        Expanded(
                          child: _buildPaymentSelectorCard(
                            type: 'PayPal',
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'P',
                                  style: TextStyle(
                                    color: Colors.blue[800],
                                    fontStyle: FontStyle.italic,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 18,
                                  ),
                                ),
                                Text(
                                  'y',
                                  style: TextStyle(
                                    color: Colors.blue[800],
                                    fontStyle: FontStyle.italic,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 18,
                                  ),
                                ),
                                Text(
                                  'P',
                                  style: TextStyle(
                                    color: Colors.blue[400],
                                    fontStyle: FontStyle.italic,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 18,
                                  ),
                                ),
                                Text(
                                  'al',
                                  style: TextStyle(
                                    color: Colors.blue[400],
                                    fontStyle: FontStyle.italic,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildPaymentSelectorCard(
                            type: 'Mastercard',
                            child: Center(
                              child: SizedBox(
                                width: 32,
                                height: 20,
                                child: Stack(
                                  children: [
                                    Container(
                                      width: 20,
                                      height: 20,
                                      decoration: const BoxDecoration(
                                        color: Color(0xFFEB001B),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    Positioned(
                                      left: 12,
                                      child: Container(
                                        width: 20,
                                        height: 20,
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFF79E1B)
                                              .withOpacity(0.85),
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildPaymentSelectorCard(
                            type: 'Visa',
                            child: Center(
                              child: Text(
                                'VISA',
                                style: TextStyle(
                                  color: _selectedType == 'Visa'
                                      ? Colors.white
                                      : const Color(0xFF1A1F71),
                                  fontStyle: FontStyle.italic,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 18,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),

                    // Inputs
                    _buildInputField(
                      label: 'Name',
                      controller: _nameController,
                    ),
                    const SizedBox(height: 24),
                    _buildInputField(
                      label: 'Card number',
                      controller: _cardController,
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 24),
                    _buildInputField(
                      label: 'Expiry Date',
                      controller: _expiryController,
                    ),
                    const SizedBox(height: 24),
                    _buildInputField(
                      label: 'CVC',
                      controller: _cvcController,
                      obscureText: true,
                    ),
                    const SizedBox(height: 32),

                    // Checkbox Row
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _isDefaultPayment = !_isDefaultPayment;
                        });
                      },
                      child: Row(
                        children: [
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _isDefaultPayment
                                  ? const Color(0xFF3D3D9E)
                                  : Colors.transparent,
                              border: Border.all(
                                color: _isDefaultPayment
                                    ? const Color(0xFF3D3D9E)
                                    : Colors.grey[400]!,
                                width: 2,
                              ),
                            ),
                            child: _isDefaultPayment
                                ? const Center(
                                    child: Icon(
                                      Icons.check,
                                      color: Colors.white,
                                      size: 12,
                                    ),
                                  )
                                : null,
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Set as your default payment method',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF2D2D7F),
                            ),
                          ),
                        ],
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

  Widget _buildPaymentSelectorCard({
    required String type,
    required Widget child,
  }) {
    final isSelected = _selectedType == type;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedType = type;
        });
      },
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF3D3D9E) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? null
              : Border.all(color: Colors.grey[200]!, width: 1.5),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFF3D3D9E).withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  )
                ]
              : null,
        ),
        child: child,
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    bool obscureText = false,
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
          obscureText: obscureText,
          keyboardType: keyboardType,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xFF2D2D7F),
          ),
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(vertical: 8),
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
