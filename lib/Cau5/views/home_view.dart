import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  Offset _position = Offset.zero;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pointer Event - Le Thien Hoa - 6251071030')),
      body: Listener(
        onPointerDown: (PointerDownEvent event) {
          setState(() { _position = event.position; });
        },
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.grey[200],
          child: Center(
            child: Text(
              'Tọa độ: (${_position.dx.toInt()}, ${_position.dy.toInt()})',
              style: const TextStyle(fontSize: 20),
            ),
          ),
        ),
      ),
    );
  }
}