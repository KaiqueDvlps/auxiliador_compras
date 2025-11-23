import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/shopping_item.dart';
import '../widgets/item_tile.dart';
import 'add_item_screen.dart';
import 'history_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ShoppingItem> items = [];

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  void _loadItems() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('shopping_list');

    if (jsonString != null) {
      final List decoded = json.decode(jsonString);
      setState(() {
        items = decoded
            .map((item) => ShoppingItem(
                  name: item['name'],
                  price: (item['price'] as num?)?.toDouble(),
                ))
            .toList();
      });
    }
  }

  void _saveItems() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = json.encode(
      items
          .map((item) => {
                'name': item.name,
                'price': item.price,
              })
          .toList(),
    );
    await prefs.setString('shopping_list', jsonString);
  }

  void _addItem(ShoppingItem item) {
    setState(() => items.add(item));
    _saveItems();
  }

  void _removeItem(int index) {
    setState(() => items.removeAt(index));
    _saveItems();
  }

  double get total => items.fold(0, (sum, item) => sum + (item.price ?? 0));

  void _goToAddItem() async {
    final newItem = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddItemScreen()),
    );

    if (newItem != null) _addItem(newItem);
  }

  // -------------------------------
  // UI MELHORADA
  // -------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.green.shade600,
        title: Text(
          'Lista de Compras',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 2,
        actions: [
          IconButton(
            icon: Icon(Icons.history, color: Colors.white),
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => HistoryScreen()));
            },
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: items.isEmpty
                ? Center(
                    child: Text(
                      'Nenhum item adicionado ainda',
                      style:
                          TextStyle(fontSize: 18, color: Colors.grey.shade600),
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.all(12),
                    itemCount: items.length,
                    itemBuilder: (_, index) {
                      return ItemTile(
                        item: items[index],
                        onDelete: () => _removeItem(index),
                      );
                    },
                  ),
          ),

          // TOTAL MODERNO
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.green.shade600,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              boxShadow: [
                BoxShadow(
                    blurRadius: 10,
                    color: Colors.black26,
                    offset: Offset(0, -3))
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total:',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
                Text('R\$ ${total.toStringAsFixed(2)}',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _goToAddItem,
        backgroundColor: Colors.green.shade700,
        icon: Icon(Icons.add),
        label: Text('Adicionar'),
      ),
    );
  }
}
