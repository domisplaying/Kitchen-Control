import 'package:cloud_firestore/cloud_firestore.dart';

class Category {
  String id;
  String category;
  List itemNames;
  List itemQuantities;

  Category({required this.id, required this.category, required this.itemNames, required this.itemQuantities});

  Category.fromMap(Map <String, dynamic> snapshot, String id) :
      id = id,
      category = snapshot["category"] ?? '',
      itemNames = snapshot["itemNames"] ?? [],
      itemQuantities = snapshot["itemQuantities"] ?? [];
}
