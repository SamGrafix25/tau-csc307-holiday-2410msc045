import 'package:flutter/material.dart';

import 'cgpa_screen.dart';
import 'converter_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text('Smart Calculator'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.swap_horiz), text: 'Converter'),
              Tab(icon: Icon(Icons.school), text: 'CGPA'),
            ],
          ),
        ),
        body: const TabBarView(children: [ConverterScreen(), CgpaScreen()]),
      ),
    );
  }
}
