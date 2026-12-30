import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screens/profile_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(MyApp(prefs: prefs));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, required this.prefs});
  final SharedPreferences prefs;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late bool dark = widget.prefs.getBool('dark') ?? false;

  void toggle() {
    setState(() => dark = !dark);
    widget.prefs.setBool('dark', dark);
  }

  ThemeData theme(Brightness b) =>
      ThemeData(colorSchemeSeed: Colors.indigo, brightness: b);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: theme(Brightness.light),
      darkTheme: theme(Brightness.dark),
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      home: ProfileScreen(dark: dark, onToggle: toggle),
    );
  }
}
