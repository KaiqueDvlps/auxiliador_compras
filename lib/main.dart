import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(AuxiliadorDeComprasApp());
}

class AuxiliadorDeComprasApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Auxiliador de Compras',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: HomeScreen(),
    );
  }
}
