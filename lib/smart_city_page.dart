import 'package:flutter/material.dart';

class SmartCityPage extends StatelessWidget {
  const SmartCityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: const Text(
          'Smart City Services',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Container(
        color: Colors.grey[50], // Very light grey background for the page body
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SmartServiceCard(
                title: 'Smart Lighting with Alexa',
                image: 'assets/smart_light.jpg',
                description: // Description is still passed for the bottom sheet
                'Control your home lighting with voice commands using Alexa-powered smart lights.',
                heroTag: 'smart_light_hero', // Unique tag for Hero animation
              ),
              const SizedBox(height: 16), // Consistent spacing between cards
              SmartServiceCard(
                title: 'Smart Fan Control with Alexa',
                image: 'assets/fan.png',
                description:
                'Adjust fan speed and schedule operations with Alexa voice integration.',
                heroTag: 'smart_fan_hero',
              ),
              const SizedBox(height: 16),
              SmartServiceCard(
                title: 'Cloud Modem & Router Setup',
                image: 'assets/router.png',
                description:
                'Install and configure modems & routers with cloud storage backup solutions.',
                heroTag: 'cloud_modem_hero',
              ),
              const SizedBox(height: 16),
              SmartServiceCard(
                title: 'Smart Lock Installation',
                image: 'assets/smartlock.png',
                description:
                'Secure your home with advanced smart locks, keyless entries, and remote access control.',
                heroTag: 'smart_lock_hero',
              ),
              const SizedBox(height: 16),
              SmartServiceCard(
                title: 'Robot Vacuum Cleaner Service',
                image: 'assets/img.png', // Check if this is the correct asset for robot vacuum
                description:
                'Smart vacuum setup and maintenance for automated home cleaning solutions.',
                heroTag: 'robot_vacuum_hero',
              ),
              const SizedBox(height: 16),
              SmartServiceCard(
                title: 'Smart Camera Security & Privacy',
                image: 'assets/camara.png', // Check if this is the correct asset for camera
                description:
                'Setup and secure smart cameras for home surveillance and privacy protection.',
                heroTag: 'smart_camera_hero',
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3, // SmartCity page is at index 3
        onTap: (index) {
          // Use Navigator.pushReplacementNamed to replace the current route
          // and prevent a growing navigation stack when using bottom nav.
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, '/config');
              break;
            case 1:
              Navigator.pushReplacementNamed(context, '/homesupply');
              break;
            case 2:
              Navigator.pushReplacementNamed(context, '/plumbing');
              break;
            case 3:
            // Already on SmartCityPage, no action needed
              break;
            case 4: // New: Account Page
              Navigator.pushReplacementNamed(context, '/account');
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
          BottomNavigationBarItem( // New Account Page item
            icon: Icon(Icons.person), // Icon related to user/account
            label: 'Account',
          ),
        ],
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed, // Ensures all items are visible
      ),
    );
  }
}

// Updated Widget: SmartServiceCard (no changes from last request)
class SmartServiceCard extends StatelessWidget {
  final String title;
  final String image;
  final String description; // Still needed for the bottom sheet
  final String heroTag; // Unique tag for Hero animation

  const SmartServiceCard({
    super.key,
    required this.title,
    required this.image,
    required this.description,
    required this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      clipBehavior: Clip.antiAlias,
      color: const Color(0xFFE0E0E0), // Card background color is light grey
      child: InkWell(
        onTap: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => SmartServiceBottomSheet(
              title: title,
              image: image,
              description: description,
              heroTag: heroTag,
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded( // Title takes available space
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87, // Text color is dark for contrast
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16), // Space between text and icon/image
              const Icon(
                Icons.arrow_forward_ios,
                color: Colors.black54, // Icon color is dark for contrast
                size: 18,
              ),
              const SizedBox(width: 16), // Space between icon and image
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  image,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 80,
                      height: 80,
                      color: Colors.grey[300],
                      child: const Icon(Icons.image_not_supported, size: 40, color: Colors.grey),
                    );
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

// SmartServiceBottomSheet - Book Now button color changed
class SmartServiceBottomSheet extends StatelessWidget {
  final String title;
  final String image;
  final String description;
  final String heroTag;

  const SmartServiceBottomSheet({
    super.key,
    required this.title,
    required this.image,
    required this.description,
    required this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 5,
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: Colors.grey[400],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              Hero(
                tag: heroTag,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    image,
                    width: double.infinity,
                    height: 250,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: double.infinity,
                        height: 250,
                        color: Colors.grey[300],
                        child: const Icon(Icons.image_not_supported, size: 80, color: Colors.grey),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 25),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  backgroundColor: const Color(0xFF9E9E9E), // Changed to dark grey
                  foregroundColor: Colors.white, // Text color remains white
                  elevation: 5,
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Booking for "$title" initiated!')),
                  );
                  Navigator.pop(context);
                },
                child: const Text(
                  'Book Now',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
