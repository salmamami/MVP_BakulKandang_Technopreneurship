import 'package:flutter/material.dart';

void main() {
  runApp(const BakulKandangApp());
}

class BakulKandangApp extends StatelessWidget {
  const BakulKandangApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Bakul Kandang',
      home: Scaffold(),
    );
  }
}
