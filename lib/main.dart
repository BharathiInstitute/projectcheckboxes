import 'package:flutter/material.dart';
import 'checkbox1.dart';
import 'checkbox2.dart';
import 'checkbox3.dart';
import 'checkbox4.dart';
import 'checkbox5.dart';
import 'checkbox6.dart';
import 'checkbox7.dart';
import 'checkbox8.dart';
import 'checkbox9.dart';
import 'checkbox10.dart'; // LockCheckbox
import 'checkbox11.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      Scaffold(
        appBar: AppBar(title: Text('Checkbox 1')),
        body: Center(child: const AppleSwitch(initialValue: false)),
      ),
      Scaffold(
        appBar: AppBar(title: Text('Checkbox 2')),
        body: Center(child: CustomGameCheckbox(initialValue: false)),
      ),
      Scaffold(
        appBar: AppBar(title: Text('Checkbox 3')),
        body: Center(child: PlayPauseCheckbox(initialValue: true)),
      ),
      Scaffold(
        appBar: AppBar(title: Text('Checkbox 4')),
        body: Center(child: IOSCheckboxRow()),
      ),
      Scaffold(
        appBar: AppBar(title: Text('Checkbox 5')),
        body: Center(child: FlipToggleSwitch(initialValue: true)),
      ),
      Scaffold(
        appBar: AppBar(title: Text('Checkbox 6')),
        body: Center(child: FlipCheckbox(initialValue: false)),
      ),
      Scaffold(
        appBar: AppBar(title: Text('Checkbox 7')),
        body: Center(child: StarCheckbox(initialValue: false)),
      ),
      Scaffold(
        appBar: AppBar(title: Text('Checkbox 8')),
        body: Center(child: CustomRadioGroup()),
      ),
      Scaffold(
        appBar: AppBar(title: Text('Checkbox 9')),
        body: Center(child: MoonSunCheckbox(initialValue: true)),
      ),
      Scaffold(
        appBar: AppBar(title: Text('Checkbox 10')),
        body: Center(child: LockCheckbox(initialValue: true)),
      ),
  Checkbox11Page(),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Checkbox Navigation')),
      body: ListView.builder(
        itemCount: pages.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
            child: ElevatedButton(
              child: Text('checkbox${index + 1}'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => pages[index]),
                );
              },
            ),
          );
        },
      ),
    );
  }
}