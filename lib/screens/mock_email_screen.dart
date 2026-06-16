import 'package:flutter/material.dart';
import 'new_password_screen.dart';

class MockEmailScreen extends StatelessWidget {
  final String email;
  const MockEmailScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF2D2D7F)),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.move_to_inbox_outlined, color: Colors.black54),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.black54),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.mail_outline, color: Colors.black54),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black54),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Subject row
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'Recover account',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1E2022),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Yellow Chevron Badge
                  Icon(
                    Icons.play_arrow,
                    color: Colors.amber[700],
                    size: 16,
                  ),
                  const SizedBox(width: 6),
                  // Inbox Badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'Inbox',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.star_border, color: Colors.black38),
                    onPressed: () {},
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Sender profile block
              Row(
                children: [
                  // Orange avatar
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: const Color(0xFFEF6C4A),
                    child: const Text(
                      'S',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Sender Info
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          const Text(
                            'Shopin',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1E2022),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '17:56',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Text(
                            'to me',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(width: 2),
                          const Icon(
                            Icons.keyboard_arrow_down,
                            size: 14,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.reply, color: Colors.black54),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.more_vert, color: Colors.black54),
                    onPressed: () {},
                  ),
                ],
              ),
              const SizedBox(height: 48),

              // Email content body
              const Text(
                'Reset your Shopin\npassword',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF2D2D7F),
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 28),

              const Text(
                'Hi Gabriel,',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF2D2D7F),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 24),

              const Text(
                "We've received a request to reset your password.",
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF2D2D7F),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),

              const Text(
                'Click the button below to setup a new password.',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF2D2D7F),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 28),

              const Text(
                'This link will expire in 1 hour.',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF2D2D7F),
                ),
              ),
              Row(
                children: [
                  const Text(
                    "If you didn't initiate this change, please ",
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF2D2D7F),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: const Text(
                      'email',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: const Text(
                      'us',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const Text(
                    " and let us know.",
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF2D2D7F),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 48),

              // Reset Password Button inside email
              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const NewPasswordScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3D3D9E),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                  ),
                  child: const Text(
                    'Reset Password',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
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
