import 'package:cloud_firestore/cloud_firestore.dart';

class Item {
  String id;
  String item;
  int quantity;
  String category;

  Item({required this.id, required this.item, required this.quantity, required this.category});

  Item.fromMap(Map <String, dynamic> snapshot, String id) :
      id = id,
      item = snapshot['item'] ?? '',
      quantity = snapshot['quantity'] ?? '',
      category = snapshot['category'] ?? '';
}