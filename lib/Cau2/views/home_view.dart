import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  Color _boxColor = Colors.blue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Double Tap - Le Thien Hoa - 6251071030')),
      body: Center(
        child: GestureDetector(
          onDoubleTap: () {
            setState(() {
              _boxColor = _boxColor == Colors.blue ? Colors.red : Colors.blue;
            });
          },
          child: Container(width: 150, height: 150, color: _boxColor),
        ),
      ),
    );
  }
}