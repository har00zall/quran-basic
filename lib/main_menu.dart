
import 'package:flutter/material.dart';

class MainMenu extends StatefulWidget {
  const MainMenu({super.key});

  @override
  State<MainMenu> createState() => _MainMenuState();
}

class _MainMenuState extends State<MainMenu> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(235, 4, 67, 67),
        title: const Center(
          child: Text(
            "Quran",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
