import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kitchen_control/models/category.dart';
import 'package:kitchen_control/models/item.dart';
import 'package:kitchen_control/services/auth_service.dart';

class FirestoreService {
  AuthService authService = AuthService();

  Stream<List<Category>> getCategories() {
    return FirebaseFirestore.instance
        .collection("storage")
        .where('email', isEqualTo: authService.getCurentUser()!.email)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map<Category>((doc) => Category.fromMap(doc.data(), doc.id))
        .toList());
  }
  addCategory(category, itemNames, itemQuantities) {
    return FirebaseFirestore.instance
        .collection("storage")
        .add({"email": authService.getCurentUser()!.email, "category": category, "itemNames": itemNames, "itemQuantities": itemQuantities});
  }
  editCategory(id, category) {
    return FirebaseFirestore.instance
        .collection("storage")
        .doc(id)
        .update({"category": category});
  }
  removeCategory(id) {
    return FirebaseFirestore.instance
        .collection("storage")
        .doc(id)
        .delete();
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

  addToCategory(id, category, itemNames, itemQuantities) {
    return FirebaseFirestore.instance
        .collection("storage")
        .doc(id)
        .set({"category": category, "itemNames": itemNames, "itemQuantities": itemQuantities});
  }

  updateItem(id, itemNames, itemQuantities) {
    return FirebaseFirestore.instance
        .collection("storage")
        .doc(id)
        .update({"itemNames": itemNames, "itemQuantities": itemQuantities});
  }
}