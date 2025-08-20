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
  String? _errorMessage; 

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
              else if (_errorMessage != null)
                Text(
                  _errorMessage!,
                  style: const TextStyle(color: Colors.red),
                )
              else if (_result.isNotEmpty)
                Text(
                  _result,
                  style: const TextStyle(fontSize: 24),
                )
              else
                const Text(""),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () async {
                  setState(() {
                    _isLoading = true;
                    _errorMessage = null; 
                    _result = '';
                  });

                  try {
                    final res = await repeat("Go"); //Hier Fehler eingben für Exception
                    setState(() {
                      _result = res;
                    });
                  } catch (e) {
                    setState(() {
                      _errorMessage = "Fehler: $e";
                    });
                  } finally {
                    setState(() {
                      _isLoading = false;
                    });
                  }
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

// Funktion aus Aufgabe 2
Future<String> repeat(String input) async {
  await Future.delayed(const Duration(seconds: 3));

  if (input == "Fehler") {
    throw Exception("Etwas ist schiefgelaufen!");
  }

  return input + input + input;
}
