import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kitchen_control/models/category.dart';
import 'package:kitchen_control/models/item.dart';

class FirestoreService {
  Stream<List<Category>> getCategories() {
    return FirebaseFirestore.instance
        .collection("storage")
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map<Category>((doc) => Category.fromMap(doc.data(), doc.id))
        .toList());
  }
  addCategory(category, itemNames, itemQuantities) {
    return FirebaseFirestore.instance
        .collection("storage")
        .add({"category": category, "itemNames": itemNames, "itemQuantities": itemQuantities});
  }
  editCategory(id, category) {
    return FirebaseFirestore.instance
        .collection("storage")
        .doc(id)
        .set({"category": category});
  }
  removeCategory(id) {
    return FirebaseFirestore.instance
        .collection("storage")
        .doc(id)
        .delete();
  }
  removeCategoryItems(category) {
    List ids = getItems(category) as List;
    for(int i = 0; i < ids.length; i++) {
      FirebaseFirestore.instance
          .collection("items")
          .doc(ids[i])
          .delete();
    }
  }

  Stream<List<Item>> getItems(String category) {
    return FirebaseFirestore.instance
        .collection("items")
        .where("category", isEqualTo: category)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map<Item>((doc) => Item.fromMap(doc.data(), doc.id))
        .toList());
  }
  addItem(item, quantity, category) {
    return FirebaseFirestore.instance
        .collection("items")
        .add({"item": item, "quantity": quantity, "category": category});
  }
  editItem(id, item, quantity, category) {
    return FirebaseFirestore.instance
        .collection("items")
        .doc(id)
        .set({"item": item, "quantity" : quantity, "category": category});
  }
  removeItem(id) {
    return FirebaseFirestore.instance
        .collection("items")
        .doc(id)
        .delete();
  }
  getCategoriesItems(id) {
    return FirebaseFirestore.instance
        .collection("storage")
        .where("id", isEqualTo: id)
        .snapshots();
  }
  addToCategory(id, category, itemNames, itemQuantities) {
    return FirebaseFirestore.instance
        .collection("storage")
        .doc(id)
        .set({"category": category, "itemNames": itemNames, "itemQuantities": itemQuantities});
  }
}