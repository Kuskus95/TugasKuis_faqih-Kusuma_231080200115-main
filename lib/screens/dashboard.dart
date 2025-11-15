import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
        backgroundColor: Colors.indigo,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Bagian atas: GridView kategori
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.0,
                ),
                itemCount: 6,
                itemBuilder: (context, index) {
                  List<Map<String, dynamic>> categories = [
                    {'icon': Icons.school, 'name': 'Kuliah', 'color': Colors.blue},
                    {'icon': Icons.assignment, 'name': 'Tugas', 'color': Colors.green},
                    {'icon': Icons.quiz, 'name': 'Kuis', 'color': Colors.orange},
                    {'icon': Icons.event, 'name': 'Jadwal', 'color': Colors.purple},
                    {'icon': Icons.grade, 'name': 'Nilai', 'color': Colors.red},
                    {'icon': Icons.library_books, 'name': 'Materi', 'color': Colors.teal},
                  ];
                  
                  return Card(
                    elevation: 2,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          categories[index]['icon'],
                          size: 40,
                          color: categories[index]['color'],
                        ),
                        SizedBox(height: 8),
                        Text(
                          categories[index]['name'],
                          style: TextStyle(fontSize: 12),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          
          // Bagian tengah: Card informasi singkat
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Card(
                elevation: 4,
                color: Colors.indigo[50],
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Informasi Hari Ini',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo,
                        ),
                      ),
                      SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(Icons.assignment, color: Colors.red, size: 16),
                          SizedBox(width: 8),
                          Text('2 Tugas belum dikumpulkan'),
                        ],
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.quiz, color: Colors.orange, size: 16),
                          SizedBox(width: 8),
                          Text('1 Kuis minggu depan'),
                        ],
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.schedule, color: Colors.green, size: 16),
                          SizedBox(width: 8),
                          Text('Jadwal: Pemrograman Mobile'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          
          // Bagian bawah: ListTile aktivitas terakhir
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'Aktivitas Terakhir',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        child: ListView.builder(
                          itemCount: 5,
                          itemBuilder: (context, index) {
                            List<Map<String, dynamic>> activities = [
                              {'activity': 'Mengerjakan tugas Flutter', 'time': '2 jam yang lalu'},
                              {'activity': 'Mengikuti kuis UI/UX', 'time': '4 jam yang lalu'},
                              {'activity': 'Review materi GridView', 'time': '1 hari yang lalu'},
                              {'activity': 'Praktikum Card Widget', 'time': '1 hari yang lalu'},
                              {'activity': 'Studi kasus ListTile', 'time': '2 hari yang lalu'},
                            ];
                            
                            return ListTile(
                              leading: CircleAvatar(
                                child: Icon(Icons.check, size: 16, color: Colors.white),
                                radius: 16,
                                backgroundColor: Colors.green,
                              ),
                              title: Text(activities[index]['activity']),
                              subtitle: Text(activities[index]['time']),
                              trailing: Icon(Icons.arrow_forward_ios, size: 16),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}