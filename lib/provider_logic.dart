import 'package:flutter/material.dart';

class CalculatorProvider extends ChangeNotifier {
  String display = "0";
  String? num1;
  String? num2;
  String? operator;

  void inputNumber(String n) {
    if (operator == null) {
      num1 = (num1 ?? "") + n;
      display = num1!;
    } else {
      num2 = (num2 ?? "") + n;
      display = num2!;
    }
    notifyListeners();
  }

  void inputOperator(String op) {
    operator = op;
    notifyListeners();
  }

  void clear() {
    display = "0";
    num1 = null;
    num2 = null;
    operator = null;
    notifyListeners();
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

    display = res.toString();
    num1 = res.toString();
    num2 = null;
    operator = null;

    notifyListeners();
  }
}
