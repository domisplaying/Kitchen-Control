import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kitchen_control/models/category.dart';

class FirestoreService {
  Stream<List<Category>> getCategories() {
    return FirebaseFirestore.instance
        .collection("storage")
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map<Category>((doc) => Category.fromMap(doc.data(), doc.id))
        .toList());
  }
  addCategory(category) {
    return FirebaseFirestore.instance
        .collection("storage")
        .add({"category": category});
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
}