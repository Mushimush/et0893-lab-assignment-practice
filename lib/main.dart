// material.dart gives us the Material Design widgets: Scaffold, AppBar, TextField, FilledButton, SnackBar...
import 'package:flutter/material.dart';
// services.dart gives us TextInputFormatter, used to control what can be typed into a TextField
import 'package:flutter/services.dart';

// main() is where every Dart program starts
void main() {
  // runApp() takes our root widget (MyApp) and shows it on the screen
  runApp(const MyApp());
}

// StatelessWidget is a widget that does NOT change after it is built
// MyApp only sets up the app (title, colours, first page), so it never needs to change
class MyApp extends StatelessWidget {
  // Constructor; super.key passes the optional key up to the parent class
  const MyApp({super.key});

  // build() describes what this widget looks like; Flutter calls it to draw the widget
  @override
  Widget build(BuildContext context) {
    // MaterialApp is the top of a Material Design app (theme, navigation, home page)
    return MaterialApp(
      // Title used by the operating system (e.g. the browser tab name), not shown in the app bar
      title: 'Flutter Demo',
      // ThemeData sets the look of the whole app
      theme: ThemeData(
        // fromSeed() makes a full set of matching colours from one colour (deep purple)
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // home is the first page shown; we pass the app bar title into MyHomePage
      home: const MyHomePage(title: 'Parallel Resistor Calculator by XYZ'),
    );
  }
}

// StatefulWidget is a widget that CAN change and rebuild during its lifetime
// We need one here because the result text changes after the user clicks Calculate or Clear
class MyHomePage extends StatefulWidget {
  // Constructor; "required this.title" means a title MUST be given when MyHomePage is created
  const MyHomePage({super.key, required this.title});

  // The title passed in from MyApp; final means it cannot be changed after it is set
  final String title;

  // createState() creates the State object that holds the data that can change
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// The State class holds the changing data (state) and the build method for the page
// The underscore (_) makes the class private to this file
class _MyHomePageState extends State<MyHomePage> {
  // A TextEditingController reads (and can change) the text inside a TextField
  // One controller for each box: _r1Controller for Resistor 1, _r2Controller for Resistor 2
  // ("new" is optional in Dart; TextEditingController() alone does the same thing)
  TextEditingController _r1Controller = new TextEditingController();
  TextEditingController _r2Controller = new TextEditingController();
  // r holds the total resistance shown on screen; it starts at 0
  double r = 0;

  // build() is run again every time setState() is called, so the screen shows the new value of r
  @override
  Widget build(BuildContext context) {
    // Scaffold gives the basic page layout: app bar at the top, body, floating button
    return Scaffold(
      // AppBar is the bar at the top of the page
      appBar: AppBar(
        // inversePrimary is a light shade of the theme colour, used as the app bar background
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // widget.title reads the title stored in MyHomePage (the StatefulWidget above)
        title: Text(widget.title),
      ),
      // Padding adds 16 pixels of space on all four sides, so nothing touches the screen edges
      body: Padding(
        padding: const EdgeInsets.all(16),
        // Column places its children one below the other
        child: Column(
          // spacing: 10 puts a 10-pixel gap between each child
          spacing: 10,
          children: [
            // First text box: Resistor 1
            TextField(
              // Shows a number keyboard (with a decimal point) on a phone
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              // inputFormatters control what the user is allowed to type
              inputFormatters: <TextInputFormatter>[
                // Only allow digits with an optional decimal part, e.g. 12 or 34.2
                // Letters and minus signs are blocked as you type
                FilteringTextInputFormatter.allow(RegExp(r'^\d+(\.\d*)?'))
              ],
              // Link this box to _r1Controller, so we can read what was typed
              controller: _r1Controller,
              // InputDecoration sets the label and the border of the box
              decoration: const InputDecoration(
                // Label shown inside the box (it moves up when you type)
                labelText: 'Resistor 1 (ohm)',
                // Draws a rectangle border around the box
                border: OutlineInputBorder(),
              ),
            ),
            // Second text box: Resistor 2 (same as above, linked to _r2Controller)
            TextField(
              // decimal: true is commented out, so phones show a number keyboard without "."
              keyboardType: const TextInputType.numberWithOptions(
                // decimal: true,
              ),
              // Same filter as Resistor 1: digits and an optional decimal part only
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.allow(RegExp(r'^\d+(\.\d*)?')),
              ],
              // Link this box to _r2Controller
              controller: _r2Controller,
              decoration: const InputDecoration(
                labelText: "Resistor 2 (ohm)",
                border: OutlineInputBorder(),
              ),
            ),
            // Row places its children side by side: the Calculate and Clear buttons
            Row(
              // 10-pixel gap between the two buttons
              spacing: 10,
              // Centre the buttons across the screen
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Calculate button; the code inside onPressed runs when it is clicked
                FilledButton(onPressed: () {
                  // CHECK 1: is either box empty?
                  // .text is what was typed; .trim() removes spaces; .isEmpty is true if nothing is left
                  // || means OR: true if Resistor 1 is empty OR Resistor 2 is empty
                  if(_r1Controller.text.trim().isEmpty||_r2Controller.text.isEmpty) {
                      // A SnackBar is a short message that pops up at the bottom of the screen
                      // It shows for 2 seconds, on a blue background
                      const snackBar  = SnackBar(content: Text( ' Please key in data for both resistors'),
                      duration: Duration(seconds: 2), backgroundColor: Colors.blue,);
                      // ScaffoldMessenger shows the SnackBar on this page
                      ScaffoldMessenger.of(context).showSnackBar(snackBar);
                  }else {
                    // Both boxes have something, so change the text (String) into numbers (double)
                    // double.parse() would crash on letters, but the input filter already blocks them
                    double r1 = double.parse(_r1Controller.text);
                    double r2 = double.parse(_r2Controller.text);
                    // CHECK 2: is either value 0 (or less)?
                    if (r1 <= 0 || r2 <= 0) {
                      // Resistor 1 is 0: show a message and empty the Resistor 1 box
                      if (r1 <= 0) {
                        // \' lets us put an apostrophe inside a string that uses ' quotes
                        const snackBar = SnackBar(content: Text(
                            ' Resistor 1\'s value should bigger than 0'),
                          // This message stays for 4 seconds
                          duration: Duration(seconds: 4),
                          backgroundColor: Colors.blue,);
                        ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        // Setting .text to '' empties the box
                        _r1Controller.text = '';
                      }
                      // Resistor 2 is 0: same as above for the Resistor 2 box
                      if (r2 <= 0) {
                        const snackBar = SnackBar(content: Text(
                            ' Resistor 2\'s value should bigger than 0'),
                          duration: Duration(seconds: 4),
                          backgroundColor: Colors.blue,);
                        ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        _r2Controller.text = '';
                      }
                    }
                    // Both values are valid, so calculate
                    else {
                      // Parallel resistors: R = (R1 x R2) / (R1 + R2)
                      r = (r1 * r2) / (r1 + r2);
                      // setState() tells Flutter the data changed, so build() runs again and shows the new r
                      setState(() {
                        // Keep 2 decimal places by cutting off the rest (not rounding):
                        // x100, drop the decimals with toInt(), then /100. Example: 6.6666 -> 666 -> 6.66
                        r = (r * 100).toInt() / 100;
                      });
                      // print() writes to the Debug Console (for checking only; the user does not see it)
                      print ('Total resistor is $r.');
                    }
                  }
                }, child: Text('Calculate')),
                // Clear button: empty both boxes and set the result back to 0
                FilledButton(onPressed: () {
                  _r1Controller.text = '';
                  _r2Controller.text = '';
                  // setState() so the screen shows "Total resistor: 0.0 ohm." again
                  setState(() {r = 0;});
                }, child: Text('Clear')),
              ],
            ),
            // The result; $r puts the value of r into the text, e.g. "Total resistor: 8.88 ohm."
            Text('Total resistor: $r ohm.', style: TextStyle(fontSize:20)),
          ],),
      ),
           // FloatingActionButton is the round button at the bottom right
           // onPressed: (){} does nothing; the tooltip shows when you hover over it
           floatingActionButton: FloatingActionButton(
        onPressed: (){},
        tooltip: 'ver 1.0 created on 25/Nov/2025',
        // Icons.menu is the three-line "hamburger" icon
        child: const Icon(Icons.menu),
      ),
    );
  }
}
