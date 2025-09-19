import 'package:flutter/material.dart';

// Entry point of the app
void main() => runApp(const MaterialApp(
  home: CounterApp(),
  debugShowCheckedModeBanner: false, // Hide debug banner
));

// StatefulWidget -> Because counter value changes
class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

// State class where counter is managed
class _CounterAppState extends State<CounterApp> {
  int counter = 0; // Counter starting from 0

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Counter App")), // AppBar title
      body: Center(
        child: Text(
          "Counter: $counter", // Show counter value
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        // On button press, increase counter by 10
        onPressed: () => setState(() => counter += 10),
        child: const Icon(Icons.add), // Plus icon
        tooltip: "Add 10", // Tooltip on long press
      ),
    );
  }
}
