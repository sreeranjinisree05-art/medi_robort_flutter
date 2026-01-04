import 'package:flutter/material.dart';

class Room extends StatelessWidget {
  Room({super.key});

  final List<Map<String, dynamic>> rooms = [
    {
      'room': '203',
      'name': 'Adnan',
      'age': 34,
      'gender': 'Male',
      'disease': 'Jaundice',
      'address': 'Areekode',
    },
    {
      'room': '204',
      'name': 'Rashith',
      'age': 72,
      'gender': 'Male',
      'disease': 'Osteoporosis',
      'address': 'Chakkarakkal',
    },
    {
      'room': '205',
      'name': 'Shivaranjini',
      'age': 7,
      'gender': 'Female',
      'disease': 'Asthma',
      'address': 'Kuthiravattam',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Room Log"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: rooms.length,
        itemBuilder: (context, index) {
          final room = rooms[index];

          return Card(
            elevation: 6,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Room Header
                  Row(
                    children: [
                      const Icon(Icons.home, color: Colors.green),
                      const SizedBox(width: 8),
                      Text(
                        "Room No: ${room['room']}",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const Divider(height: 20),

                  _infoRow(Icons.person, "Name", room['name']),
                  _infoRow(Icons.cake, "Age", room['age'].toString()),
                  _infoRow(Icons.wc, "Gender", room['gender']),
                  _infoRow(Icons.healing, "Disease", room['disease']),
                  _infoRow(Icons.location_on, "Address", room['address']),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey[700]),
          const SizedBox(width: 8),
          Text("$label: ", style: const TextStyle(fontWeight: FontWeight.w600)),
          Expanded(child: Text(value, overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }
}
