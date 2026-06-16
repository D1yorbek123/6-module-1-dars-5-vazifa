import 'package:flutter/material.dart';
import 'mock_email_screen.dart';

class InstructionsSentScreen extends StatelessWidget {
  final String email;
  const InstructionsSentScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBE8DB),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // Back Button
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.arrow_back_ios_new,
                      color: Color(0xFF2D2D7F),
                      size: 20,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Back',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2D2D7F),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(flex: 2),

              // Mini Blobs Graphic in center
              Center(
                child: CustomPaint(
                  size: const Size(160, 120),
                  painter: _MiniBlobPainter(),
                ),
              ),
              const SizedBox(height: 48),

              // Title
              const Center(
                child: Text(
                  'Instructions sent!',
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF2D2D7F),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Subtitle description
              const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    'Check your inbox and follow the\ninstructions to reset your password.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF2D2D7F),
                      height: 1.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const Spacer(flex: 3),

              // Go to Email Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MockEmailScreen(email: email),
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
                  child: const Text(
                    'Go to Email',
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
    );
  }
}

class _MiniBlobPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // 1. Light peach blob in background
    final peachPaint = Paint()..color = const Color(0xFFF5D0B5).withOpacity(0.6);
    final peachPath = Path()
      ..moveTo(size.width * 0.2, size.height * 0.4)
      ..cubicTo(
        size.width * 0.1, size.height * 0.2,
        size.width * 0.4, size.height * 0.1,
        size.width * 0.5, size.height * 0.3,
      )
      ..cubicTo(
        size.width * 0.6, size.height * 0.5,
        size.width * 0.3, size.height * 0.6,
        size.width * 0.2, size.height * 0.4,
      )
      ..close();
    canvas.drawPath(peachPath, peachPaint);

    // 2. Yellow blob on the right
    final yellowPaint = Paint()..color = const Color(0xFFE8A838);
    final yellowPath = Path()
      ..moveTo(size.width * 0.55, size.height * 0.4)
      ..cubicTo(
        size.width * 0.65, size.height * 0.25,
        size.width * 0.9, size.height * 0.3,
        size.width * 0.85, size.height * 0.55,
      )
      ..cubicTo(
        size.width * 0.8, size.height * 0.75,
        size.width * 0.45, size.height * 0.65,
        size.width * 0.55, size.height * 0.4,
      )
      ..close();
    canvas.drawPath(yellowPath, yellowPaint);

    // 3. Orange blob in the middle/left
    final orangePaint = Paint()..color = const Color(0xFFEF6C4A);
    final orangePath = Path()
      ..moveTo(size.width * 0.3, size.height * 0.5)
      ..cubicTo(
        size.width * 0.25, size.height * 0.3,
        size.width * 0.55, size.height * 0.2,
        size.width * 0.6, size.height * 0.45,
      )
      ..cubicTo(
        size.width * 0.65, size.height * 0.7,
        size.width * 0.35, size.height * 0.75,
        size.width * 0.3, size.height * 0.5,
      )
      ..close();
    canvas.drawPath(orangePath, orangePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
