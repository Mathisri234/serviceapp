import 'package:flutter/material.dart';

class HomeSupplyPage extends StatelessWidget {
  const HomeSupplyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Electric Service for Home'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              buildServiceCard('assets/bulb1.png', 'Light Installation'),
              buildServiceCard('assets/fan4.png', 'Fan Installation'),
              buildServiceCard('assets/ac1.png', 'AC Service'),
              buildServiceCard('assets/wiree.png', 'Wiring and Rewiring'),
              buildServiceCard('assets/waterheater.png', 'Water Heater'),
              buildServiceCard('assets/gas1.png', 'Gas Service'),
              buildServiceCard('assets/switch1.png', 'Switch Services'),
              buildServiceCard('assets/fuse.png', 'Fuse Repair'),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, '/config');
              break;
            case 1:
              break;
            case 2:
              Navigator.pushReplacementNamed(context, '/plumbing');
              break;
            case 3:
              Navigator.pushReplacementNamed(context, '/smartcity');
              break;
            case 4:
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
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Account',
          ),
        ],
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  // Helper method for creating service cards
  Widget buildServiceCard(String imagePath, String title) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      margin: const EdgeInsets.only(bottom: 16),
      child: SizedBox(
        height: 200,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                imagePath,
                width: 100,
                height: 100,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
