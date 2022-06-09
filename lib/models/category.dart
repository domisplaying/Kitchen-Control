import 'package:cloud_firestore/cloud_firestore.dart';

class Category {
  String id;
  String category;

  Category({required this.id, required this.category});

  Category.fromMap(Map <String, dynamic> snapshot, String id) :
      id = id,
      category = snapshot["category"] ?? '';
}
