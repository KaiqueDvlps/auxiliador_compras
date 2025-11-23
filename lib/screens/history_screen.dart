import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text('Histórico de Compras'),
        backgroundColor: Colors.green.shade600,
      ),
      body: Center(
        child: Text(
          'Histórico ainda não implementado.',
          style: TextStyle(
            fontSize: 18,
            color: Colors.grey.shade600,
            fontStyle: FontStyle.italic,
          ),
        ),
      ),
    );
  }
}
