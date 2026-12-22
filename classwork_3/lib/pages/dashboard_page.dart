
import 'package:material_ui/material_ui.dart';
import 'arithmetic_page.dart';
import 'circle_area_page.dart';
import 'simple_interest_page.dart';
import 'student_details_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Classwork 3'),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const Text(
              'Welcome to Classwork 3',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            dashboardButton(
              context,
              '1.1 Arithmetic',
              Icons.calculate,
              const ArithmeticPage(),
            ),

            dashboardButton(
              context,
              '1.2 Area of Circle',
              Icons.circle_outlined,
              const CircleAreaPage(),
            ),

            dashboardButton(
              context,
              '1.3 Simple Interest',
              Icons.money,
              const SimpleInterestPage(),
            ),

            dashboardButton(
              context,
              '1.4 Student Details',
              Icons.people,
              const StudentDetailsPage(),
            ),
          ],
        ),
      ),
    );
  }

  Widget dashboardButton(
    BuildContext context,
    String title,
    IconData icon,
    Widget page,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),

      child: ElevatedButton.icon(
        icon: Icon(icon),
        label: Text(title),

        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.all(18),
        ),

        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => page,
            ),
          );
        },
      ),
    );
  }
}
