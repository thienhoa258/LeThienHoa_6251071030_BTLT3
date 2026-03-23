import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Long Press - Le Thien Hoa - 6251071030')),
      body: Center(
        child: GestureDetector(
          onLongPress: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Long press detected')),
            );
          },
          child: const Card(
            elevation: 5,
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: Text('Press and hold me', style: TextStyle(fontSize: 18)),
            ),
          ),
        ),
      ),
    );
  }
}