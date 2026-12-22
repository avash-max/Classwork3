
import 'package:material_ui/material_ui.dart';

class CircleAreaPage extends StatefulWidget {
  const CircleAreaPage({super.key});

  @override
  State<CircleAreaPage> createState() =>
      _CircleAreaPageState();
}

class _CircleAreaPageState extends State<CircleAreaPage> {
  final radiusController = TextEditingController();

  String result = '';

  void calculateArea() {
    double radius =
        double.tryParse(radiusController.text) ?? 0;

    double area = 3.14159 * radius * radius;

    setState(() {
      result = 'Area of Circle: ${area.toStringAsFixed(2)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Area of Circle'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: radiusController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter Radius',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calculateArea,
              child: const Text('Calculate Area'),
            ),

            const SizedBox(height: 20),

            Text(
              result,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
