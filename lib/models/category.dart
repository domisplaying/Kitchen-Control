import 'package:cloud_firestore/cloud_firestore.dart';

class Category {
  String email;
  String id;
  String category;
  List itemNames;
  List itemQuantities;
  List imageUrl;
  DateTime dateAdded;

  Category({required this.email, required this.id, required this.category, required this.itemNames,
    required this.itemQuantities, required this.imageUrl, required this.dateAdded});

  Category.fromMap(Map <String, dynamic> snapshot, String id) :
      id = id,
      email = snapshot['email'] ?? '',
      category = snapshot["category"] ?? '',
      itemNames = snapshot["itemNames"] ?? [],
      itemQuantities = snapshot["itemQuantities"] ?? [],
      imageUrl = snapshot['imageUrl'] ?? [],
      dateAdded = (snapshot['dateAdded'] ?? Timestamp.now() as Timestamp).toDate();
}
