import 'package:flutter/material.dart';

class SimpsonsScreen extends StatefulWidget {
   
  const SimpsonsScreen({super.key});

  @override
  State<SimpsonsScreen> createState() => _SimpsonsScreenState();
}

class _SimpsonsScreenState extends State<SimpsonsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
         child: Text('SimpsonsScreen'),
      ),
    );
  }
}