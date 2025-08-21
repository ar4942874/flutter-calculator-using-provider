import 'package:flutter/material.dart';

class CalculatorProvider extends ChangeNotifier {
  double _result = 0.0;
  List<double> list = [];
  String data = '0';
  double firstOperand = 0.0;
  double secondOperand = 0.0;
  String operator = '';
  bool isOperator = false;

  void appendNumber(double number) {
    if (!isOperator) {
      list.add(number);
      data = list.join("");
      notifyListeners();
    } else {
      list = [];
      isOperator = false;
      list.add(number);
      data = list.join("");
      notifyListeners();
    }
  }

  void operatorPressed(String op) {
    firstOperand = double.parse(data);
    operator = op;
    data = '0';
    isOperator = true;
    notifyListeners();
  }

  void equalPressed() {
    switch (operator) {
      case '+':
        secondOperand = double.parse(data);
        _result = firstOperand + secondOperand;
        data = _result.toString();
        list = [];
        notifyListeners();
        break;
      case '-':
        secondOperand = double.parse(data);
        _result = firstOperand - secondOperand;
        data = _result.toString();
        list = [];
        notifyListeners();
        break;
      case '%':
        secondOperand = double.parse(data);
        _result = firstOperand % secondOperand;
        data = _result.toString();
        list = [];
        notifyListeners();
        break;
      case '*':
        secondOperand = double.parse(data);
        _result = firstOperand * secondOperand;
        data = _result.toString();
        list = [];
        notifyListeners();
        break;
      default:
    }
  }
}
