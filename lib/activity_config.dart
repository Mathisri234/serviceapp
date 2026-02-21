import 'package:flutter/material.dart';
import 'home_supply_page.dart';
import 'plumbing_page.dart';
import 'smart_city_page.dart';
import 'account_page.dart'; // Import the AccountPage

class ActivityConfig extends StatefulWidget {
  const ActivityConfig({Key? key}) : super(key: key);

  @override
  State<ActivityConfig> createState() => _ActivityConfigState();
}

class _ActivityConfigState extends State<ActivityConfig> {
  int _selectedIndex = 0; // ActivityConfig is the Home tab, so index 0

  void _onItemTapped(int index) {
    // Only update state if the selected index changes, to avoid unnecessary rebuilds
    if (_selectedIndex == index) {
      // If already on the selected tab, do nothing (or pop to root of that tab's stack if applicable)
      return;
    }

    setState(() {
      _selectedIndex = index;
    });

    // Use pushReplacementNamed for bottom navigation to prevent building up a large stack
    // This replaces the current route on the navigation stack with the new one.
    switch (index) {
      case 0:
      // If the current route is not '/config', navigate to it.
      // This prevents an unnecessary push if already on the Home tab.
        if (ModalRoute.of(context)?.settings.name != '/config') {
          Navigator.pushReplacementNamed(context, '/config');
        }
        break;
      case 1:
        Navigator.pushReplacementNamed(context, '/homesupply');
        break;
      case 2:
        Navigator.pushReplacementNamed(context, '/plumbing');
        break;
      case 3:
        Navigator.pushReplacementNamed(context, '/smartcity');
        break;
      case 4: // Navigate to Account Page
        Navigator.pushReplacementNamed(context, '/account'); // CHANGED: Used '/account'
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    double cardHeight = MediaQuery.of(context).size.height * 0.22;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Services',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        // Optional: Remove back arrow if this is the root page
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildServiceCard(
              title: 'Electric Home Supply',
              imagePath: 'assets/home1.png', // Ensure this path is correct
              height: cardHeight,
              onTap: () {
                // For direct card taps, use pushNamed to add to stack, allowing back navigation
                Navigator.pushNamed(context, '/homesupply');
              },
            ),
            const SizedBox(height: 20),
            _buildServiceCard(
              title: 'Plumbing Services',
              imagePath: 'assets/plumbing1.png', // Ensure this path is correct
              height: cardHeight,
              onTap: () {
                Navigator.pushNamed(context, '/plumbing');
              },
            ),
            const SizedBox(height: 20),
            _buildServiceCard(
              title: 'Advanced SmartCity',
              imagePath: 'assets/advhome1.png', // Ensure this path is correct
              height: cardHeight,
              onTap: () {
                Navigator.pushNamed(context, '/smartcity');
              },
            ),
            const SizedBox(height: 20),
            _buildServiceCard(
              title: 'User-Account',
              imagePath: 'assets/account.png', // **IMPORTANT: Update this path to your actual account image**
              height: cardHeight,
              onTap: () {
                Navigator.pushNamed(context, '/account'); // CHANGED: Used '/account'
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.blueAccent, // Color for the selected item
        unselectedItemColor: Colors.grey,     // Color for unselected items
        type: BottomNavigationBarType.fixed, // Ensures all items are visible and evenly spaced
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.electrical_services),
            label: 'Supply',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.plumbing),
            label: 'Plumbing',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.apartment),
            label: 'SmartCity',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person), // Icon for Account
            label: 'Account',
          ),
        ],
      ),
    );
  }

  // Helper method to build consistent service cards
  Widget _buildServiceCard({
    required String title,
    required String imagePath,
    required double height,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        elevation: 8,
        color: Colors.grey.shade300, // Card background color
        child: Container(
          height: height,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(100), // Makes the image circular
                child: Image.asset(
                  imagePath,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover, // Ensures the image covers the area
                  // You might want to add error handling for image loading
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.error, size: 80); // Fallback icon
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}