import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/cart.dart';
import 'shipping_address_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: AnimatedBuilder(
          animation: CartManager.instance,
          builder: (context, _) {
            final cart = CartManager.instance;
            final items = cart.items;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.only(left: 8, top: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton.icon(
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
                      if (items.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(right: 16),
                          child: IconButton(
                            onPressed: () async {
                              final confirm = await _showConfirmDialog(
                                context: context,
                                title: 'Empty Cart',
                                description:
                                    'Are you sure you want to delete all items in your cart?',
                                confirmText: 'Empty Cart',
                                cancelText: 'Cancel',
                              );
                              if (confirm == true) {
                                cart.clear();
                              }
                            },
                            icon: const Icon(
                              Icons.delete_outline_rounded,
                              color: Color(0xFF2D2D7F),
                              size: 26,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Your Cart',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF2D2D7F),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${cart.totalCount} items',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[500],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Main Content (Empty or List)
                Expanded(
                  child: items.isEmpty
                      ? const _EmptyCartView()
                      : ListView.separated(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 8),
                          itemCount: items.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: 24),
                          itemBuilder: (context, index) {
                            final product = items.keys.elementAt(index);
                            final quantity = items[product]!;
                            return _CartItemRow(
                              product: product,
                              quantity: quantity,
                            );
                          },
                        ),
                ),

                // Checkout Footer
                if (items.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: SizedBox(
                      width: double.infinity,
                      height: 64,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ShippingAddressScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF3D3D9E),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Check Out',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white70,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              '\$${cart.totalPrice.toStringAsFixed(0)}',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<bool?> _showConfirmDialog({
    required BuildContext context,
    required String title,
    required String description,
    required String confirmText,
    required String cancelText,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          backgroundColor: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF2D2D7F),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          side: const BorderSide(
                              color: Color(0xFF3D3D9E), width: 1.5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          cancelText,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF3D3D9E),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(context).pop(true),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF3D3D9E),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          confirmText,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CartItemRow extends StatelessWidget {
  final Product product;
  final int quantity;

  const _CartItemRow({
    required this.product,
    required this.quantity,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Image box
        Container(
          width: 88,
          height: 88,
          decoration: BoxDecoration(
            color: product.bgColor,
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.all(16),
          child: Image.asset(
            product.image,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(width: 16),
        // Details
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                product.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF2D2D7F),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  // Delete item button
                  GestureDetector(
                    onTap: () async {
                      final displayTitle = product.name.length > 20
                          ? '${product.name.substring(0, 20)}...'
                          : product.name;
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (context) => Dialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          backgroundColor: Colors.white,
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Delete "$displayTitle"',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF2D2D7F),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Are you sure you want to delete "${product.name}" from your cart?',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[600],
                                    height: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                Row(
                                  children: [
                                    Expanded(
                                      child: OutlinedButton(
                                        onPressed: () =>
                                            Navigator.of(context).pop(false),
                                        style: OutlinedButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 14),
                                          side: const BorderSide(
                                              color: Color(0xFF3D3D9E),
                                              width: 1.5),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(14),
                                          ),
                                        ),
                                        child: const Text(
                                          'Cancel',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFF3D3D9E),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: ElevatedButton(
                                        onPressed: () =>
                                            Navigator.of(context).pop(true),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              const Color(0xFF3D3D9E),
                                          foregroundColor: Colors.white,
                                          elevation: 0,
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 14),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(14),
                                          ),
                                        ),
                                        child: const Text(
                                          'Delete',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                      if (confirm == true) {
                        CartManager.instance.deleteProduct(product);
                      }
                    },
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0F4FA),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.delete_outline_rounded,
                        color: Color(0xFF9E9E9E),
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Quantity
                  Text(
                    '$quantity',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF2D2D7F),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Increase quantity button
                  GestureDetector(
                    onTap: () {
                      CartManager.instance.addItem(product);
                    },
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0F4FA),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.add,
                        color: Color(0xFF2D2D7F),
                        size: 20,
                      ),
                    ),
                  ),
                  const Spacer(),
                  // Price
                  Text(
                    '\$${(product.price * quantity).toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF2D2D7F),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _EmptyCartView extends StatelessWidget {
  const _EmptyCartView();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: CustomPaint(
              size: const Size(120, 100),
              painter: _ShoppingCartPainter(),
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            'Your cart is empty',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: Color(0xFF2D2D7F),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Looking for ideas?',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[500],
            ),
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF3D3D9E),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Explore New Products',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ShoppingCartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey[400]!
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final basketPath = Path()
      ..moveTo(size.width * 0.25, size.height * 0.3) // top back
      ..lineTo(size.width * 0.7, size.height * 0.3)  // top front
      ..lineTo(size.width * 0.62, size.height * 0.6) // bottom front
      ..lineTo(size.width * 0.32, size.height * 0.6) // bottom back
      ..close();
    canvas.drawPath(basketPath, paint);

    // Vertical grid lines
    canvas.drawLine(Offset(size.width * 0.35, size.height * 0.3),
        Offset(size.width * 0.4, size.height * 0.6), paint);
    canvas.drawLine(Offset(size.width * 0.48, size.height * 0.3),
        Offset(size.width * 0.48, size.height * 0.6), paint);
    canvas.drawLine(Offset(size.width * 0.58, size.height * 0.3),
        Offset(size.width * 0.55, size.height * 0.6), paint);

    // Horizontal grid lines
    canvas.drawLine(Offset(size.width * 0.27, size.height * 0.4),
        Offset(size.width * 0.68, size.height * 0.4), paint);
    canvas.drawLine(Offset(size.width * 0.3, size.height * 0.5),
        Offset(size.width * 0.64, size.height * 0.5), paint);

    // Handle
    final handlePath = Path()
      ..moveTo(size.width * 0.25, size.height * 0.3)
      ..lineTo(size.width * 0.18, size.height * 0.25)
      ..lineTo(size.width * 0.12, size.height * 0.25);
    canvas.drawPath(handlePath, paint);

    // Frame/Legs
    final legsPath = Path()
      ..moveTo(size.width * 0.32, size.height * 0.6)
      ..lineTo(size.width * 0.35, size.height * 0.75)
      ..lineTo(size.width * 0.62, size.height * 0.75)
      ..moveTo(size.width * 0.62, size.height * 0.6)
      ..lineTo(size.width * 0.62, size.height * 0.75);
    canvas.drawPath(legsPath, paint);

    // Wheels
    final wheelPaint = Paint()
      ..color = Colors.grey[700]!
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
        Offset(size.width * 0.35, size.height * 0.78), 5.0, wheelPaint);
    canvas.drawCircle(
        Offset(size.width * 0.62, size.height * 0.78), 5.0, wheelPaint);

    final wheelOutline = Paint()
      ..color = Colors.grey[400]!
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawCircle(
        Offset(size.width * 0.35, size.height * 0.78), 5.0, wheelOutline);
    canvas.drawCircle(
        Offset(size.width * 0.62, size.height * 0.78), 5.0, wheelOutline);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
