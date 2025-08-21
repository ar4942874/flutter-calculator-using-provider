import 'package:flutter/material.dart';
import 'package:flutter_calculator_using_provider/calculator_provider.dart';
import 'package:provider/provider.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      height: 350,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(width: 2, color: Colors.grey)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Container(
            decoration: BoxDecoration(
                color: Colors.grey, borderRadius: BorderRadius.circular(12)),
            width: 280,
            height: 50,
            child: Consumer<CalculatorProvider>(
              builder: (context, value, child) {
                return Center(
                    child: Text(
                  value.data,
                  style: const TextStyle(fontSize: 20),
                ));
              },
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FloatingActionButton(
                onPressed: () {
                  context.read<CalculatorProvider>().appendNumber(7);
                },
                tooltip: '7',
                child: const Text('7'),
              ),
              const SizedBox(
                width: 15,
              ),
              FloatingActionButton(
                onPressed: () {
                  context.read<CalculatorProvider>().appendNumber(8);
                },
                tooltip: '8',
                child: const Text('8'),
              ),
              const SizedBox(
                width: 15,
              ),
              FloatingActionButton(
                onPressed: () {
                  context.read<CalculatorProvider>().appendNumber(9);
                },
                tooltip: '9',
                child: const Text('9'),
              ),
              const SizedBox(
                width: 15,
              ),
              FloatingActionButton(
                onPressed: () {
                  context.read<CalculatorProvider>().operatorPressed('*');
                },
                tooltip: '*',
                child: const Text('*'),
              )
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FloatingActionButton(
                onPressed: () {
                  context.read<CalculatorProvider>().appendNumber(4);
                },
                tooltip: '4',
                child: const Text('4'),
              ),
              const SizedBox(
                width: 15,
              ),
              FloatingActionButton(
                onPressed: () {
                  context.read<CalculatorProvider>().appendNumber(5);
                },
                tooltip: '5',
                child: const Text('5'),
              ),
              const SizedBox(
                width: 15,
              ),
              FloatingActionButton(
                onPressed: () {
                  context.read<CalculatorProvider>().appendNumber(6);
                },
                tooltip: '6',
                child: const Text('6'),
              ),
              const SizedBox(
                width: 15,
              ),
              FloatingActionButton(
                onPressed: () {
                  context.read<CalculatorProvider>().operatorPressed('-');
                },
                tooltip: '-',
                child: const Text('-'),
              )
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FloatingActionButton(
                onPressed: () {
                  context.read<CalculatorProvider>().appendNumber(1);
                },
                tooltip: '1',
                child: const Text('1'),
              ),
              const SizedBox(
                width: 15,
              ),
              FloatingActionButton(
                onPressed: () {
                  context.read<CalculatorProvider>().appendNumber(2);
                },
                tooltip: '2',
                child: const Text('2'),
              ),
              const SizedBox(
                width: 15,
              ),
              FloatingActionButton(
                onPressed: () {
                  context.read<CalculatorProvider>().appendNumber(3);
                },
                tooltip: '3',
                child: const Text('3'),
              ),
              const SizedBox(
                width: 15,
              ),
              FloatingActionButton(
                onPressed: () {
                  context.read<CalculatorProvider>().operatorPressed('+');
                },
                tooltip: '+',
                child: const Text('+'),
              )
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FloatingActionButton(
                onPressed: () {
                  context.read<CalculatorProvider>().operatorPressed('%');
                },
                tooltip: '%',
                child: const Text('%'),
              ),
              const SizedBox(
                width: 15,
              ),
              FloatingActionButton(
                onPressed: () {
                  context.read<CalculatorProvider>().appendNumber(0);
                },
                tooltip: '0',
                child: const Text('0'),
              ),
              const SizedBox(
                width: 15,
              ),
              FloatingActionButton(
                onPressed: () {
                  // context.read<CalculatorProvider>().addText();
                },
                tooltip: '.',
                child: const Text('.'),
              ),
              const SizedBox(
                width: 15,
              ),
              FloatingActionButton(
                onPressed: () {
                  context.read<CalculatorProvider>().equalPressed();
                },
                tooltip: '=',
                child: const Text('='),
              )
            ],
          ),
        ],
      ),
    );
  }
}
