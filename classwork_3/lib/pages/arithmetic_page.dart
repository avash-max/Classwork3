
import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() =>
      _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final firstNumber = TextEditingController();
  final secondNumber = TextEditingController();

  String result = '';

  void calculate(String operation) {
    double num1 = double.tryParse(firstNumber.text) ?? 0;
    double num2 = double.tryParse(secondNumber.text) ?? 0;

    double answer = 0;

    if (operation == '+') {
      answer = num1 + num2;
    } else if (operation == '-') {
      answer = num1 - num2;
    } else if (operation == '*') {
      answer = num1 * num2;
    } else if (operation == '/') {
      if (num2 == 0) {
        setState(() {
          result = 'Cannot divide by zero';
        });
        return;
      }

      answer = num1 / num2;
    }

    setState(() {
      result = 'Result: $answer';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Arithmetic'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: firstNumber,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter First Number',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: secondNumber,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter Second Number',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            Wrap(
              spacing: 10,
              children: [
                ElevatedButton(
                  onPressed: () => calculate('+'),
                  child: const Text('+'),
                ),

                ElevatedButton(
                  onPressed: () => calculate('-'),
                  child: const Text('-'),
                ),

                ElevatedButton(
                  onPressed: () => calculate('*'),
                  child: const Text('*'),
                ),

                ElevatedButton(
                  onPressed: () => calculate('/'),
                  child: const Text('/'),
                ),
              ],
            ),

            const SizedBox(height: 25),

            Text(
              result,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
