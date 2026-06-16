import 'package:flutter/material.dart';
import '../models/cart.dart';

class CongratulationsScreen extends StatefulWidget {
  const CongratulationsScreen({super.key});

  @override
  State<CongratulationsScreen> createState() => _CongratulationsScreenState();
}

class _CongratulationsScreenState extends State<CongratulationsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      CartManager.instance.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: const Color(0xFFFBE8DB),
      body: Stack(
        children: [
          // Background blobs
          CustomPaint(
            size: size,
            painter: _BlobPainter(),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  const Spacer(flex: 3),
                  // Celebration messages
                  const Text(
                    'Congratulations',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF2D2D7F),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'Your order has been successfully placed.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        color: Color(0xFF2D2D7F),
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const Spacer(flex: 4),

                  // Bottom Button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        // Pop back to the catalog (which is the root screen)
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
                        'Continue Shopping',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Re-using the blob painter from splash screen for design consistency
class _BlobPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final topPaint = Paint()..color = const Color(0xFFEF6C4A);
    final topPath = Path()
      ..moveTo(size.width * 0.6, 0)
      ..cubicTo(
        size.width * 0.58, size.height * 0.02,
        size.width * 0.62, size.height * 0.08,
        size.width * 0.72, size.height * 0.12,
      )
      ..cubicTo(
        size.width * 0.82, size.height * 0.16,
        size.width * 0.95, size.height * 0.14,
        size.width, size.height * 0.16,
      )
      ..lineTo(size.width, 0)
      ..close();
    canvas.drawPath(topPath, topPaint);

    final peachPaint = Paint()..color = const Color(0xFFF5D0B5).withOpacity(0.7);
    final peachPath = Path()
      ..moveTo(0, size.height * 0.68)
      ..cubicTo(
        size.width * 0.15, size.height * 0.62,
        size.width * 0.45, size.height * 0.58,
        size.width * 0.65, size.height * 0.65,
      )
      ..cubicTo(
        size.width * 0.85, size.height * 0.72,
        size.width * 1.0, size.height * 0.70,
        size.width, size.height * 0.72,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(peachPath, peachPaint);

    final yellowPaint = Paint()..color = const Color(0xFFE8A838);
    final yellowPath = Path()
      ..moveTo(0, size.height * 0.70)
      ..cubicTo(
        size.width * 0.05, size.height * 0.62,
        size.width * 0.18, size.height * 0.56,
        size.width * 0.30, size.height * 0.60,
      )
      ..cubicTo(
        size.width * 0.48, size.height * 0.66,
        size.width * 0.42, size.height * 0.82,
        size.width * 0.28, size.height * 0.88,
      )
      ..cubicTo(
        size.width * 0.14, size.height * 0.93,
        0, size.height * 0.90,
        0, size.height * 0.85,
      )
      ..close();
    canvas.drawPath(yellowPath, yellowPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
