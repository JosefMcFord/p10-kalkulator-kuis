import 'package:flutter/material.dart';
import 'provider_logic.dart';
import 'package:provider/provider.dart';

class ProviderCalculatorPage extends StatelessWidget {
  const ProviderCalculatorPage({super.key});

  Widget btn(BuildContext context, String text,
      {bool op = false, bool eq = false, bool clr = false}) {
    final calc = context.read<CalculatorProvider>();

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
        if (clr) return calc.clear();
        if (eq) return calc.calculate();
        if (op) return calc.inputOperator(text);
        calc.inputNumber(text);
      },
      child: Text(
        text,
        style: const TextStyle(fontSize: 28, color: Colors.white),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final calc = context.watch<CalculatorProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Kalkulator Provider")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            alignment: Alignment.centerRight,
            decoration: BoxDecoration(
                color: Colors.black, borderRadius: BorderRadius.circular(12)),
            child: Text(
              calc.display,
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
                btn(context, "7"),
                btn(context, "8"),
                btn(context, "9"),
                btn(context, "÷", op: true),
                btn(context, "4"),
                btn(context, "5"),
                btn(context, "6"),
                btn(context, "×", op: true),
                btn(context, "1"),
                btn(context, "2"),
                btn(context, "3"),
                btn(context, "-", op: true),
                btn(context, "0"),
                btn(context, "C", clr: true),
                btn(context, "=", eq: true),
                btn(context, "+", op: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
