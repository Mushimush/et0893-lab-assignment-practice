import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _r1Controller = TextEditingController();
  final _r2Controller = TextEditingController();
  final _messenger = GlobalKey<ScaffoldMessengerState>();
  double total = 0;

  void showMessage(String message) {
    final snackBar = SnackBar(
      content: Text(message),
      duration: Duration(seconds: 2),
      backgroundColor: Colors.blue,
    );
    _messenger.currentState!.showSnackBar(snackBar);
  }

  void calculate() {
    if (_r1Controller.text.trim().isEmpty ||
        _r2Controller.text.trim().isEmpty) {
      showMessage("Please key in both values");
      return;
    }

    // tryParse gives null if the text is not a number
    double? r1 = double.tryParse(_r1Controller.text);
    double? r2 = double.tryParse(_r2Controller.text);
    if (r1 == null || r2 == null || r1 <= 0 || r2 <= 0) {
      showMessage("Please key in numbers bigger than 0");
      return;
    }

    setState(() {
      total = (r1 * r2) / (r1 + r2);
    });
  }

  void clear() {
    _r1Controller.clear();
    _r2Controller.clear();
    setState(() {
      total = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      scaffoldMessengerKey: _messenger,
      home: Scaffold(
        appBar: AppBar(title: Text("Parallel Resistor Calculator")),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            spacing: 10,
            children: [
              TextField(
                controller: _r1Controller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Resistor 1 (ohm)",
                  border: OutlineInputBorder(),
                ),
              ),
              TextField(
                controller: _r2Controller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Resistor 2 (ohm)",
                  border: OutlineInputBorder(),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: calculate,
                      child: Text('Calculate'),
                    ),
                  ),
                  Expanded(
                    child: FilledButton(onPressed: clear, child: Text('Clear')),
                  ),
                ],
              ),
              Text(
                "Total resistance: ${total.toStringAsFixed(2)} ohm",
                style: TextStyle(fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
