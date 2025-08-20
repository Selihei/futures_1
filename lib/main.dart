import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GoButtonScreen();
  }
}

class GoButtonScreen extends StatefulWidget {
  @override
  _GoButtonScreenState createState() => _GoButtonScreenState();
}

class _GoButtonScreenState extends State<GoButtonScreen> {
  bool _isLoading = false;
  String _result = '';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_isLoading)
                const CircularProgressIndicator()
              else if (_result.isNotEmpty)
                Text(_result)
              else
                const Text(""),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () async {
                  setState(() {
                    _isLoading = true;
                  });

                  final res = await repeat("Go");

                  setState(() {
                    _result = res;
                    _isLoading = false;
                  });
                },
                child: const Text('Go'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//Funktion aus Ausgabe 2
Future<String> repeat(String input) async {
  await Future.delayed(const Duration(seconds: 3));
  return input + input + input;
}
