import 'package:flutter/material.dart';

class ContactList extends StatelessWidget {
  final List<Map<String, dynamic>> contacts = [
    {
      'name': 'Budi Santoso',
      'phone': '+62 812-3456-7890',
      'status': 'online',
    },
    {
      'name': 'Sari Indah',
      'phone': '+62 813-4567-8901',
      'status': 'offline',
    },
    {
      'name': 'Rina Wijaya',
      'phone': '+62 814-5678-9012',
      'status': 'away',
    },
    {
      'name': 'David Lee',
      'phone': '+62 815-6789-0123',
      'status': 'online',
    },
    {
      'name': 'Maya Sari',
      'phone': '+62 816-7890-1234',
      'status': 'offline',
    },
  ];

  Color getStatusColor(String status) {
    switch (status) {
      case 'online':
        return Colors.green;
      case 'offline':
        return Colors.grey;
      case 'away':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  String getStatusText(String status) {
    switch (status) {
      case 'online':
        return 'Online';
      case 'offline':
        return 'Offline';
      case 'away':
        return 'Away';
      default:
        return 'Unknown';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Daftar Kontak'),
        backgroundColor: Colors.green,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            elevation: 1,
            child: ListTile(
              leading: Stack(
                children: [
                  CircleAvatar(
                    child: Icon(Icons.person, color: Colors.white),
                    backgroundColor: Colors.green,
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: getStatusColor(contacts[index]['status']),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
                ],
              ),
              title: Text(
                contacts[index]['name'],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(contacts[index]['phone']),
                  Text(
                    getStatusText(contacts[index]['status']),
                    style: TextStyle(
                      color: getStatusColor(contacts[index]['status']),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              trailing: IconButton(
                icon: Icon(Icons.phone, color: Colors.green),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Memanggil ${contacts[index]['name']}...'),
                      backgroundColor: Colors.green,
                      behavior: SnackBarBehavior.floating,
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}