import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Determine the current index for the bottom navigation bar.
    // Since AccountPage is the 5th item (index 4) in the bottom nav,
    // we set the currentIndex to 4.
    const int _selectedIndex = 4;

    return Scaffold(
      backgroundColor: Colors.grey[100], // Slightly darker grey for overall page background
      appBar: AppBar(
        title: const Text(
          'My Account',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white, // AppBar remains white for clean header
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- Enhanced User Header Section ---
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30.0, horizontal: 16.0),
              decoration: BoxDecoration(
                color: const Color(0xFFE0E0E0), // Changed header background to light grey
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // User Logo
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                        radius: 55,
                        backgroundColor: Colors.blueAccent,
                        child: const Icon(
                          Icons.person,
                          size: 70,
                          color: Colors.white,
                        ),
                      ),
                      // Optional: Edit icon on avatar
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: () {
                            print('Edit Avatar tapped');
                            // TODO: Implement logic to change profile picture
                          },
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.blueAccent, width: 2),
                            ),
                            child: const Icon(
                              Icons.edit,
                              color: Colors.blueAccent,
                              size: 18,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // User Name
                  const Text(
                    'User Name',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87, // Dark text for contrast
                    ),
                  ),
                  const SizedBox(height: 4),
                  // User Email
                  const Text(
                    'user.email@example.com',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black54, // Slightly darker grey for email
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Edit Profile Button
                  ElevatedButton.icon(
                    onPressed: () {
                      print('Edit Profile button tapped');
                      // TODO: Navigate to Edit Profile Page
                    },
                    icon: const Icon(Icons.settings, size: 20),
                    label: const Text('Edit Profile'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    ),
                  ),
                ],
              ),
            ),
            // --- End Enhanced User Header Section ---

            const SizedBox(height: 20), // Spacing between header and options

            // --- List of Account Options ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  _buildAccountOptionCard(
                    context,
                    icon: Icons.receipt_long,
                    title: 'Booking Order',
                    onTap: () {
                      print('Booking Order tapped');
                      // TODO: Navigate to Booking Order History page
                    },
                  ),
                  _buildAccountOptionCard(
                    context,
                    icon: Icons.help_outline,
                    title: 'Order Clarification',
                    onTap: () {
                      print('Order Clarification tapped');
                      // TODO: Navigate to Order Clarification/Support page
                    },
                  ),
                  _buildAccountOptionCard(
                    context,
                    icon: Icons.location_on_outlined,
                    title: 'Address',
                    onTap: () {
                      print('Address tapped');
                      // TODO: Navigate to Address Management page
                    },
                  ),
                  _buildAccountOptionCard(
                    context,
                    icon: Icons.playlist_add,
                    title: 'Add list',
                    onTap: () {
                      print('Add list tapped');
                      // TODO: Navigate to Add List functionality/page
                    },
                  ),
                  const SizedBox(height: 20), // Spacing before Logout
                  _buildAccountOptionCard(
                    context,
                    icon: Icons.logout,
                    title: 'Log out',
                    textColor: Colors.red, // Highlight logout text
                    iconColor: Colors.red, // Highlight logout icon
                    onTap: () {
                      print('Log out tapped');
                      // TODO: Implement actual logout functionality (e.g., clear user session, navigate to login screen)
                      // Example: Navigator.pushReplacementNamed(context, '/login');
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20), // Bottom padding
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex, // Set current index for this page
        onTap: (index) {
          // Use Navigator.pushReplacementNamed for consistent bottom navigation behavior
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, '/config');
              break;
            case 1:
              Navigator.pushReplacementNamed(context, '/homesupply');
              break;
            case 2:
            // If on a sub-plumbing page and plumbing tab is tapped, go to main plumbing page
              if (ModalRoute.of(context)?.settings.name != '/plumbing') {
                Navigator.pushReplacementNamed(context, '/plumbing');
              }
              break;
            case 3:
              Navigator.pushReplacementNamed(context, '/smartcity');
              break;
            case 4:
            // Already on AccountPage, no action needed
              break;
          }
        },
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
          BottomNavigationBarItem( // Account Page item
            icon: Icon(Icons.person),
            label: 'Account',
          ),
        ],
        selectedItemColor: Colors.blue, // Example selected color
        unselectedItemColor: Colors.grey, // Example unselected color
        type: BottomNavigationBarType.fixed, // Ensures all items are visible
      ),
    );
  }

  // Helper widget to build each account option as a Card with ListTile
  Widget _buildAccountOptionCard(BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color textColor = Colors.black87,
    Color iconColor = Colors.blueAccent, // Default icon color for options
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 0.0),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: const Color(0xFFE0E0E0), // Changed card background to light grey
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        leading: Icon(icon, color: iconColor, size: 28),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: textColor,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.black54), // Darker grey for arrow
        onTap: onTap,
      ),
    );
  }
}
