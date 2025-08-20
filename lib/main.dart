import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: GoButtonScreen(),
    );
  }
}

class GoButtonScreen extends StatefulWidget {
  @override
  _GoButtonScreenState createState() => _GoButtonScreenState();
}

class _GoButtonScreenState extends State<GoButtonScreen> {
  String _text = "Drück mich!";

  // Funktion aus Aufgabe 2
  String repeatText(String input) {
    return input + input + input;
  }

  void _onButtonPressed() {
    setState(() {
      _text = repeatText("Go");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Button Demo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _text,
              style: TextStyle(fontSize: 32),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _onButtonPressed,
              child: Text("Los!"),
            ),
          ],
        ),
      ),
    );
  }
}

