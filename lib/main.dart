import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final List<Map<String, dynamic>> students = [
    {'name': 'Liam Cruz', 'grade': 'Grade 10'},
    {'name': 'Ava Reyes', 'grade': 'Grade 11'},
    {'name': 'Noah Santos', 'grade': 'Grade 12'},
    {'name': 'Emma Dela Cruz', 'grade': 'Grade 10'},
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Student Information List'),
          backgroundColor: Colors.blueAccent,
        ),
        body: ListView.builder(
          itemCount: students.length,
          itemBuilder: (context, index) {
            final student = students[index];

            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                leading: const Icon(Icons.person, color: Colors.blue),
                title: Text(student['name']),
                subtitle: Text(student['grade']),
                trailing: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content:
                            Text('Message sent to ${student['name']}.'),
                      ),
                    );
                  },
                  child: const Text('Message'),
                ),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          '${student['name']} is in ${student['grade']}.'),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
