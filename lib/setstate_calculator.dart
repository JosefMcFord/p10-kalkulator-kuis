import 'package:flutter/material.dart';

class SetStateCalculatorPage extends StatefulWidget {
  const SetStateCalculatorPage({super.key});

  @override
  State<SetStateCalculatorPage> createState() => _SetStateCalculatorPageState();
}

class _SetStateCalculatorPageState extends State<SetStateCalculatorPage> {
  String display = "0";
  String? num1;
  String? num2;
  String? operator;

  void inputNumber(String n) {
    setState(() {
      if (operator == null) {
        num1 = (num1 ?? "") + n;
        display = num1!;
      } else {
        num2 = (num2 ?? "") + n;
        display = num2!;
      }
    });
  }

  void inputOperator(String op) {
    setState(() => operator = op);
  }

  void clear() {
    setState(() {
      display = "0";
      num1 = null;
      num2 = null;
      operator = null;
    });
  }

  void calculate() {
    if (num1 == null || num2 == null || operator == null) return;

    double a = double.parse(num1!);
    double b = double.parse(num2!);
    double res = 0;

    switch (operator) {
      case "+":
        res = a + b;
        break;
      case "-":
        res = a - b;
        break;
      case "×":
        res = a * b;
        break;
      case "÷":
        res = b == 0 ? 0 : a / b;
        break;
    }

    setState(() {
      display = res.toString();
      num1 = res.toString();
      num2 = null;
      operator = null;
    });
  }

  Widget btn(String text,
      {bool op = false, bool eq = false, bool clr = false}) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: eq
            ? Colors.orangeAccent
            : op
                ? Colors.orange
                : clr
                    ? Colors.red
                    : Colors.grey[850],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: () {
        if (clr) return clear();
        if (eq) return calculate();
        if (op) return inputOperator(text);
        inputNumber(text);
      },
      child: Text(
        text,
        style: const TextStyle(fontSize: 28, color: Colors.white),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kalkulator SetState")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            alignment: Alignment.centerRight,
            decoration: BoxDecoration(
                color: Colors.black, borderRadius: BorderRadius.circular(12)),
            child: Text(
              display,
              style: const TextStyle(fontSize: 48, color: Colors.white),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.count(
              crossAxisCount: 4,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              padding: const EdgeInsets.all(16),
              children: [
                btn("7"),
                btn("8"),
                btn("9"),
                btn("÷", op: true),
                btn("4"),
                btn("5"),
                btn("6"),
                btn("×", op: true),
                btn("1"),
                btn("2"),
                btn("3"),
                btn("-", op: true),
                btn("0"),
                btn("C", clr: true),
                btn("=", eq: true),
                btn("+", op: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
