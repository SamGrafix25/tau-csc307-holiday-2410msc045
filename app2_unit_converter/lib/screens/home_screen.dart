import 'package:flutter/material.dart';

import 'converter_screen.dart';
import 'cgpa_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Smart Calculator'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Converter'),
              Tab(text: 'CGPA'),
            ],
          ),
        ),
        body: const TabBarView(children: [ConverterScreen(), CgpaScreen()]),
      ),
    );
  }
}
