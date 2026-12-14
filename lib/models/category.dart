class Category {
  String email;
  String id;
  String category;
  List itemNames;
  List itemQuantities;
  List imageUrl;
  DateTime dateAdded;

  Category({
    required this.email,
    required this.id,
    required this.category,
    required this.itemNames,
    required this.itemQuantities,
    required this.imageUrl,
    required this.dateAdded,
  });

  Category.fromMap(Map<String, dynamic> snapshot, String id)
      : id = id,
        email = snapshot['email'] ?? '',
        category = snapshot['category'] ?? '',
        itemNames = List.from(snapshot['itemNames'] ?? []),
        itemQuantities = List.from(snapshot['itemQuantities'] ?? []),
        imageUrl = List.from(snapshot['imageUrl'] ?? []),
        dateAdded = snapshot['dateAdded'] is DateTime
            ? snapshot['dateAdded']
            : DateTime.now();
}
