import 'package:flutter/material.dart';

class WPlumbingPage extends StatefulWidget {
  const WPlumbingPage({Key? key}) : super(key: key);

  @override
  State<WPlumbingPage> createState() => _WPlumbingPageState();
}

class _WPlumbingPageState extends State<WPlumbingPage> {
  int _selectedIndex = 2;

  final List<Map<String, String>> services = [
    {
      'title': 'One Day Water Plumbing Service',
      'image': 'assets/onedaypipe.png',
    },
    {
      'title': 'Water Pipe Leak Rearrangement\nService',
      'image': 'assets/leakpipe.png',
    },
    {
      'title': 'Water pipes leakage (inside wall) plumbing Service',
      'image': 'assets/insidewallpipe.png',
    },
    {
      'title': 'New Water pipes Connection Plumbing Service',
      'image': 'assets/newpipe.png',
    },
    {
      'title': 'Damaged Water Pipes plumbing Service',
      'image': 'assets/damagepipe.png',
    },
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, '/config');
        break;
      case 1:
        Navigator.pushReplacementNamed(context, '/homesupply');
        break;
      case 2:
        if (ModalRoute.of(context)?.settings.name != '/plumbing') {
          Navigator.pushReplacementNamed(context, '/plumbing');
        }
        break;
      case 3:
        Navigator.pushReplacementNamed(context, '/smartcity');
        break;
      case 4:
        Navigator.pushReplacementNamed(context, '/account');
        break;
    }
  }

  void _handleBookNow(String serviceTitle) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Book Now tapped for $serviceTitle')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("W-PLUMBING", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
        child: Column(
          children: services.map((service) {
            return Card(
              color: const Color(0xFFE0E0E0),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              elevation: 5,
              margin: const EdgeInsets.only(bottom: 18),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            service['title']!,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () {
                              _handleBookNow(service['title']!);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF9E9E9E),
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                              textStyle: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              foregroundColor: Colors.white,
                            ),
                            child: const Text('Book Now'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        service['image']!,
                        width: 90,
                        height: 90,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 90,
                            height: 90,
                            color: Colors.grey[300],
                            child: const Icon(Icons.broken_image, size: 40, color: Colors.grey),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.electrical_services), label: 'Supply'),
          BottomNavigationBarItem(icon: Icon(Icons.plumbing), label: 'Plumbing'),
          BottomNavigationBarItem(icon: Icon(Icons.apartment), label: 'SmartCity'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
        ],
      ),
    );
  }
}
