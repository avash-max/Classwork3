
import 'package:material_ui/material_ui.dart';

class StudentDetailsPage extends StatefulWidget {
  const StudentDetailsPage({super.key});

  @override
  State<StudentDetailsPage> createState() =>
      _StudentDetailsPageState();
}

class _StudentDetailsPageState
    extends State<StudentDetailsPage> {

  List<Map<String, String>> students = [
    {
      'name': 'Ram Sharma',
      'address': 'Kathmandu',
      'phone': '9800000001',
    },
    {
      'name': 'Sita Thapa',
      'address': 'Pokhara',
      'phone': '9800000002',
    },
    {
      'name': 'Hari Karki',
      'address': 'Lalitpur',
      'phone': '9800000003',
    },
    {
      'name': 'Gita Rai',
      'address': 'Bhaktapur',
      'phone': '9800000004',
    },
  ];

  void deleteStudent(int index) {

    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Student'),

          content: const Text(
            'Are you sure you want to delete this student?',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text('Cancel'),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),

              onPressed: () {
                setState(() {
                  students.removeAt(index);
                });

                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Student deleted successfully'),
                  ),
                );
              },

              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Details'),
      ),

      body: students.isEmpty
          ? const Center(
              child: Text('No Student Found'),
            )

          : ListView.builder(
              itemCount: students.length,

              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.all(10),

                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text('${index + 1}'),
                    ),

                    title: Text(
                      students[index]['name']!,
                    ),

                    subtitle: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [
                        Text(
                          'Address: ${students[index]['address']}',
                        ),

                        Text(
                          'Phone: ${students[index]['phone']}',
                        ),
                      ],
                    ),

                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),

                      onPressed: () {
                        deleteStudent(index);
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}

