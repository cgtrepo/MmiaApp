import 'package:flutter/material.dart';
import 'carousel_screen.dart';

void main() {
  runApp(const MmiaApp());
}

class MmiaApp extends StatelessWidget {
  const MmiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MMIA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const CarouselScreen(),
    );
  }
}
