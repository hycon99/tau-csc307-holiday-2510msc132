import 'package:flutter/material.dart';

import 'screens/notes_screen.dart';
import 'services/notes_storage.dart';
import 'state/notes_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load saved notes before the first frame so they are there on launch.
  final controller = NotesController(NotesStorage());
  await controller.load();

  runApp(NotesApp(controller: controller));
}

class NotesApp extends StatelessWidget {
  const NotesApp({super.key, required this.controller});

  final NotesController controller;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Offline Notes & Tasks',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
          brightness: Brightness.dark,
        ),
      ),
      home: NotesScreen(controller: controller),
    );
  }
}
