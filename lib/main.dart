import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple Calculator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String display = '0';
  String previousNumber = '';
  String operation = '';
  bool shouldResetDisplay = false;

  void _onButtonPressed(String buttonText) {
    setState(() {
      if (buttonText == 'C') {
        display = '0';
        previousNumber = '';
        operation = '';
        shouldResetDisplay = false;
      } else if (buttonText == '=') {
        if (previousNumber.isNotEmpty && operation.isNotEmpty) {
          double num1 = double.parse(previousNumber);
          double num2 = double.parse(display);
          double result = 0;

          switch (operation) {
            case '+':
              result = num1 + num2;
              break;
            case '-':
              result = num1 - num2;
              break;
            case '×':
              result = num1 * num2;
              break;
            case '÷':
              result = num1 / num2;
              break;
          }

          display = result.toStringAsFixed(2).replaceAll(RegExp(r'\.?0+$'), '');
          previousNumber = '';
          operation = '';
          shouldResetDisplay = true;
        }
      } else if (['+', '-', '×', '÷'].contains(buttonText)) {
        if (previousNumber.isNotEmpty && operation.isNotEmpty && !shouldResetDisplay) {
          double num1 = double.parse(previousNumber);
          double num2 = double.parse(display);
          double result = 0;

          switch (operation) {
            case '+':
              result = num1 + num2;
              break;
            case '-':
              result = num1 - num2;
              break;
            case '×':
              result = num1 * num2;
              break;
            case '÷':
              result = num1 / num2;
              break;
          }

          display = result.toStringAsFixed(2).replaceAll(RegExp(r'\.?0+$'), '');
        }

        previousNumber = display;
        operation = buttonText;
        shouldResetDisplay = true;
      } else if (buttonText == '⌫') {
        if (display.length > 1) {
          display = display.substring(0, display.length - 1);
        } else {
          display = '0';
        }
      } else {
        // Number button
        if (shouldResetDisplay || display == '0') {
          display = buttonText;
          shouldResetDisplay = false;
        } else {
          display += buttonText;
        }
      }
    });
  }

  Widget _buildButton(String text, {Color? color, int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          onPressed: () => _onButtonPressed(text),
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Colors.grey[300],
            foregroundColor: Colors.black,
            padding: const EdgeInsets.all(24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple Calculator'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Display
          Container(
            padding: const EdgeInsets.all(16),
            alignment: Alignment.centerRight,
            child: Text(
              display,
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Divider(height: 1),

          // Buttons
          Expanded(
            child: Column(
              children: [
                // Row 1: C, ⌫, ÷, ×
                Expanded(
                  child: Row(
                    children: [
                      _buildButton('C', color: Colors.red[300]),
                      _buildButton('⌫', color: Colors.orange[300]),
                      _buildButton('÷', color: Colors.blue[300]),
                      _buildButton('×', color: Colors.blue[300]),
                    ],
                  ),
                ),

                // Row 2: 7, 8, 9, -
                Expanded(
                  child: Row(
                    children: [
                      _buildButton('7'),
                      _buildButton('8'),
                      _buildButton('9'),
                      _buildButton('-', color: Colors.blue[300]),
                    ],
                  ),
                ),

                // Row 3: 4, 5, 6, +
                Expanded(
                  child: Row(
                    children: [
                      _buildButton('4'),
                      _buildButton('5'),
                      _buildButton('6'),
                      _buildButton('+', color: Colors.blue[300]),
                    ],
                  ),
                ),

                // Row 4: 1, 2, 3, =
                Expanded(
                  child: Row(
                    children: [
                      _buildButton('1'),
                      _buildButton('2'),
                      _buildButton('3'),
                      _buildButton('=', color: Colors.green[300], flex: 1),
                    ],
                  ),
                ),

                // Row 5: 0, .
                Expanded(
                  child: Row(
                    children: [
                      _buildButton('0', flex: 2),
                      _buildButton('.'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
