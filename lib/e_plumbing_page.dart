import 'package:flutter/material.dart';

class EPlumbingPage extends StatefulWidget {
  const EPlumbingPage({super.key});

  @override
  State<EPlumbingPage> createState() => _EPlumbingPageState();
}

class _EPlumbingPageState extends State<EPlumbingPage> {
  int _selectedIndex = 2;

  final List<Map<String, String>> services = [
    {
      'title': 'One Day Plumbing Service',
      'image': 'assets/one.png',
    },
    {
      'title': 'One Damaged Pipes Rearrange\nService',
      'image': 'assets/ra.png',
    },
    {
      'title': 'Proper Wiring For House\nConnection Service',
      'image': 'assets/wirerework.png',
    },
    {
      'title': 'Leakage Problem Recativation\nService',
      'image': 'assets/leakage.png',
    },
    {
      'title': 'Separate New Connection Plumbing\nService',
      'image': 'assets/sa.png',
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

  void _onBookNow(String serviceTitle) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Booked: $serviceTitle')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("E-PLUMBING", style: TextStyle(fontWeight: FontWeight.bold)),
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
              elevation: 10,
              margin: const EdgeInsets.only(bottom: 18),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            service['title']!,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Image.asset(
                          service['image']!,
                          width: 90,
                          height: 90,
                          fit: BoxFit.cover,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF9E9E9E),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          elevation: 2,
                        ),
                        onPressed: () => _onBookNow(service['title']!),
                        icon: const Icon(Icons.book_online, size: 18),
                        label: const Text(
                          'Book Now',
                          style: TextStyle(fontSize: 14),
                        ),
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
        selectedItemColor: Colors.black,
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
