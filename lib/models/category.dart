import 'package:cloud_firestore/cloud_firestore.dart';

class Category {
  String id;
  String category;
  List<String> items;

  Category({required this.id, required this.category, required this.items});

  Category.fromMap(Map <String, dynamic> snapshot, String id) :
      id = id,
      category = snapshot["category"] ?? '',
      items = snapshot["items"] ?? '';
}
