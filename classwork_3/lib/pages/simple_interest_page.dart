
import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() =>
      _SimpleInterestPageState();
}

class _SimpleInterestPageState
    extends State<SimpleInterestPage> {

  final principalController = TextEditingController();
  final timeController = TextEditingController();
  final rateController = TextEditingController();

  String result = '';

  void calculateInterest() {
    double p =
        double.tryParse(principalController.text) ?? 0;

    double t =
        double.tryParse(timeController.text) ?? 0;

    double r =
        double.tryParse(rateController.text) ?? 0;

    double interest = (p * t * r) / 100;

    setState(() {
      result =
          'Simple Interest: ${interest.toStringAsFixed(2)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple Interest'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: principalController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Principal Amount',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: timeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Time (Years)',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: rateController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Rate (%)',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calculateInterest,
              child: const Text('Calculate Interest'),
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
