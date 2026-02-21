import 'package:flutter/material.dart';

class PlumbingPage extends StatefulWidget {
  const PlumbingPage({Key? key}) : super(key: key);

  @override
  State<PlumbingPage> createState() => _PlumbingPageState();
}

class _PlumbingPageState extends State<PlumbingPage> {
  int _selectedIndex = 2; // Plumbing is at index 2

  void _onItemTapped(int index) {
    if (_selectedIndex == index) return;

    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, '/config');
        break;
      case 1:
        Navigator.pushReplacementNamed(context, '/homesupply');
        break;
      case 2:
      // Already on PlumbingPage
        break;
      case 3:
        Navigator.pushReplacementNamed(context, '/smartcity');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Get the screen width to make cards responsive squares
    double screenWidth = MediaQuery.of(context).size.width;
    // Define a width for the square card, e.g., 80% of screen width
    // or a fixed value if you prefer less responsiveness here.
    // For two cards in a column, a large portion of the width might be too much.
    // Let's aim for a card width that allows for padding.
    double cardSize = screenWidth * 0.6; // Example: 60% of screen width

    return Scaffold(
      appBar: AppBar(
        title: const Text('Plumbing Services'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center( // Center the column of cards
        child: SingleChildScrollView( // Added for smaller screens if content overflows
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Center cards vertically
            children: [
              // Removed Spacers to allow cards to define their space,
              // or you can add SizedBox for specific spacing.
              // const Spacer(flex: 4), // Push content down to yellow area

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
                child: Column(
                  children: [
                    ServiceCard(
                      title: 'E-Plumbing',
                      imagePath: 'assets/ppp.png', // Ensure this asset exists
                      onTap: () {
                        Navigator.pushNamed(context, '/eplumbing');
                      },
                      size: cardSize, // Pass the calculated size
                    ),
                    const SizedBox(height: 20),
                    ServiceCard(
                      title: 'W-Plumbing',
                      imagePath: 'assets/www.png', // Ensure this asset exists
                      onTap: () {
                        Navigator.pushNamed(context, '/wplumbing');
                      },
                      size: cardSize, // Pass the calculated size
                    ),
                  ],
                ),
              ),
              // const Spacer(flex: 3),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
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
        ],
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final String title;
  final String imagePath;
  final VoidCallback onTap;
  final double size; // Added size property for square dimensions

  const ServiceCard({
    Key? key,
    required this.title,
    required this.imagePath,
    required this.onTap,
    required this.size, // Make size required
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: SizedBox( // To enforce square shape
        width: size,
        height: size,
        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          color: Colors.grey[200], // Changed to light grey (e.g., grey.shade200)
          child: Padding(
            padding: const EdgeInsets.all(16.0), // Adjusted padding
            child: Column( // Changed Row to Column for better layout in a square
              mainAxisAlignment: MainAxisAlignment.spaceBetween, // Distribute space
              crossAxisAlignment: CrossAxisAlignment.center, // Center items horizontally
              children: [
                Expanded( // Text takes available space
                  child: Center( // Center the text
                    child: Text(
                      title,
                      textAlign: TextAlign.center, // Center text if it wraps
                      style: const TextStyle(
                        fontSize: 18, // Adjust font size as needed for square
                        fontWeight: FontWeight.w600,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10), // Spacing between text and image
                Image.asset(
                  imagePath,
                  width: size * 0.4,  // Image size relative to card size
                  height: size * 0.4, // Image size relative to card size
                  fit: BoxFit.contain,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}