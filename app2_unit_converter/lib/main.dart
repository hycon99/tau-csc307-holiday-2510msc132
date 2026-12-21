import 'package:flutter/material.dart';

import 'screens/cgpa_screen.dart';
import 'screens/unit_converter_screen.dart';

void main() => runApp(const SmartCalcApp());

class SmartCalcApp extends StatelessWidget {
  const SmartCalcApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Unit & CGPA Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: Text('Smart Calculator'),
            bottom: TabBar(
              tabs: [
                Tab(icon: Icon(Icons.straighten), text: 'Unit Converter'),
                Tab(icon: Icon(Icons.school_outlined), text: 'CGPA'),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              UnitConverterScreen(),
              CgpaScreen(),
            ],
          ),
        ),
      ),
    );
  }
}
