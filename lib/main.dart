import 'package:flutter/material.dart';
import 'Todo.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'ToDo Application',
            style: TextStyle(fontSize: 25),
          ),
          centerTitle: true,
          actions: [
            Switch(
              value: isDarkMode,
              onChanged: (value) {
                setState(() {
                  isDarkMode = value;
                });
              },
            ),
            Icon(
              isDarkMode ? Icons.dark_mode : Icons.light_mode,
            ),
            const SizedBox(width: 15),
          ],
        ),
        body: const Todo(),
      ),
    );
  }
}
