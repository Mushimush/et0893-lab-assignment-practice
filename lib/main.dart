import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Parallel Resistor Calculator by XYZ'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController _r1Controller = new TextEditingController();
  TextEditingController _r2Controller = new TextEditingController();
  double r = 0;

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 10,
          children: [
            TextField(
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.allow(RegExp(r'^\d+(\.\d*)?'))
              ],
              controller: _r1Controller,// to be declared and created in the class containing the TextField object
              decoration: const InputDecoration(
                labelText: 'Resistor 1 (ohm)',
                border: OutlineInputBorder(),
              ),
            ),
            TextField(
              keyboardType: const TextInputType.numberWithOptions(
                // decimal: true,
              ),
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.allow(RegExp(r'^\d+(\.\d*)?')),
              ],
              controller: _r2Controller,// to be declared and created in the class containing the TextField object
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
                  if(_r1Controller.text.trim().isEmpty||_r2Controller.text.isEmpty) {
                      const snackBar  = SnackBar(content: Text( ' Please key in data for both resistors'),//update msg
                      duration: Duration(seconds: 2), backgroundColor: Colors.blue,);
                      ScaffoldMessenger.of(context).showSnackBar(snackBar);
                  }else {
                    double r1 = double.parse(_r1Controller.text);
                    double r2 = double.parse(_r2Controller.text);
                    if (r1 <= 0 || r2 <= 0) {
                      if (r1 <= 0) {
                        const snackBar = SnackBar(content: Text(
                            ' Resistor 1\'s value should bigger than 0'),
                          //update msg
                          duration: Duration(seconds: 4),
                          backgroundColor: Colors.blue,);
                        ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        _r1Controller.text = '';
                      }
                      if (r2 <= 0) {
                        const snackBar = SnackBar(content: Text(
                            ' Resistor 2\'s value should bigger than 0'),
                          //update msg
                          duration: Duration(seconds: 4),
                          backgroundColor: Colors.blue,);
                        ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        _r2Controller.text = '';
                      }
                    }
                    else {
                      r = (r1 * r2) / (r1 + r2);
                      setState(() {
                        r = (r * 100).toInt() / 100;
                      });
                      print ('Total resistor is $r.');
                    }
                  }
                }, child: Text('Calculate')),
                FilledButton(onPressed: () {
                  _r1Controller.text = '';
                  _r2Controller.text = '';
                  setState(() {r = 0;});
                }, child: Text('Clear')),
              ],//children of Row
            ),
            Text('Total resistor: $r ohm.', style: TextStyle(fontSize:20)),//for display result
          ],),
      ),
           floatingActionButton: FloatingActionButton(
        onPressed: (){},
        tooltip: 'ver 1.0 created on 25/Nov/2025',
        child: const Icon(Icons.menu),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
