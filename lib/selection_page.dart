import 'package:flutter/material.dart';
import 'package:project/dual_login_page.dart'; // ✅ For user verification login
// You can import technician_dashboard.dart if it's a custom widget.

class SelectionPage extends StatelessWidget {
  const SelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Choose Your Role',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40),
                _buildRoleCard(
                  context,
                  title: 'User Login',
                  imagePath: 'assets/user_avatar.png',
                  backgroundColor: const Color(0xFFF1F8E9), // Soft Green
                  textColor: const Color(0xFF558B2F), // Olive Green
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DualLoginPage(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                _buildRoleCard(
                  context,
                  title: 'Technician Login',
                  imagePath: 'assets/technician_avatar.png',
                  backgroundColor: const Color(0xFFE8EAF6), // Pale Indigo
                  textColor: const Color(0xFF3F51B5), // Indigo
                  onTap: () {
                    Navigator.pushReplacementNamed(
                      context,
                      '/technician_dashboard',
                    );
                  },
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRoleCard(
      BuildContext context, {
        required String title,
        required String imagePath,
        required Color backgroundColor,
        required Color textColor,
        required VoidCallback onTap,
      }) {
    double imageHeight = 80;

    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      color: backgroundColor,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            const SizedBox(height: 15),
            ClipRRect(
              borderRadius: BorderRadius.circular(imageHeight / 2),
              child: Image.asset(
                imagePath,
                width: imageHeight,
                height: imageHeight,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.broken_image,
                    size: imageHeight,
                    color: Colors.grey,
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: onTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black87,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Click'),
            ),
          ],
        ),
      ),
    );
  }
}
