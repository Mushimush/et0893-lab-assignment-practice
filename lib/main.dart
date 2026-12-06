import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Root widget: sets the title, theme and home page.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Parallel Resistor Calculator by XYZ'),
    );
  }
}

// Stateful, because the result changes when a button is clicked.
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Read the text typed into each box.
  final TextEditingController _r1Controller = TextEditingController();
  final TextEditingController _r2Controller = TextEditingController();
  double r = 0; // total resistance shown on screen

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16), // space around the page
        child: Column(
          spacing: 10,
          children: [
            TextField(
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              controller: _r1Controller,
              decoration: const InputDecoration(
                labelText: 'Resistor 1 (ohm)',
                border: OutlineInputBorder(),
              ),
            ),
            TextField(
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              controller: _r2Controller,
              decoration: const InputDecoration(
                labelText: "Resistor 2 (ohm)",
                border: OutlineInputBorder(),
              ),
            ),
            Row(
              spacing: 10,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FilledButton(onPressed: () {
                  // Check 1: a box is empty
                  if(_r1Controller.text.trim().isEmpty||_r2Controller.text.isEmpty) {
                      const snackBar  = SnackBar(content: Text( ' Please key in data for both resistors'),
                      duration: Duration(seconds: 2), backgroundColor: Colors.blue,);
                      ScaffoldMessenger.of(context).showSnackBar(snackBar);
                  }else {
                    // tryParse gives null (instead of crashing) if the text is not a number
                    double? r1 = double.tryParse(_r1Controller.text);
                    double? r2 = double.tryParse(_r2Controller.text);
                    // Check 2: a value is not a number
                    if (r1 == null || r2 == null) {
                      const snackBar = SnackBar(content: Text(' Please key in valid numbers'),
                        duration: Duration(seconds: 2), backgroundColor: Colors.blue,);
                      ScaffoldMessenger.of(context).showSnackBar(snackBar);
                    }
                    // Check 3: a value is 0 or less (show a message and empty that box)
                    else if (r1 <= 0 || r2 <= 0) {
                      if (r1 <= 0) {
                        const snackBar = SnackBar(content: Text(
                            ' Resistor 1\'s value should bigger than 0'),
                          duration: Duration(seconds: 4),
                          backgroundColor: Colors.blue,);
                        ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        _r1Controller.text = '';
                      }
                      if (r2 <= 0) {
                        const snackBar = SnackBar(content: Text(
                            ' Resistor 2\'s value should bigger than 0'),
                          duration: Duration(seconds: 4),
                          backgroundColor: Colors.blue,);
                        ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        _r2Controller.text = '';
                      }
                    }
                    else {
                      // R = (R1 x R2) / (R1 + R2)
                      r = (r1 * r2) / (r1 + r2);
                      // Cut to 2 decimal places and redraw the screen
                      setState(() {
                        r = (r * 100).toInt() / 100;
                      });
                    }
                  }
                }, child: Text('Calculate')),
                // Clear: empty both boxes and reset the result
                FilledButton(onPressed: () {
                  _r1Controller.text = '';
                  _r2Controller.text = '';
                  setState(() {r = 0;});
                }, child: Text('Clear')),
              ],
            ),
            Text('Total resistor: $r ohm.', style: TextStyle(fontSize:20)),
          ],),
      ),
           floatingActionButton: FloatingActionButton(
        onPressed: (){},
        tooltip: 'ver 1.0 created on 25/Nov/2025',
        child: const Icon(Icons.menu),
      ),
    );
  }
}
