import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kitchen_control/models/category.dart';
import 'package:kitchen_control/models/household.dart';
import 'package:kitchen_control/services/auth_service.dart';

class FirestoreService {
  AuthService authService = AuthService();

  Stream<List<Category>> getCategories() {
    String? user = authService.getCurentUser()!.email;
    if (user == null) {

    }
    return FirebaseFirestore.instance
        .collection("storage")
        .where('email', isEqualTo: authService.getCurentUser()!.email)
        //.orderBy('dateAdded', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map<Category>((doc) => Category.fromMap(doc.data(), doc.id))
            .toList());
  }

  Stream<List<Category>> getCategories2(user) {
    return FirebaseFirestore.instance
        .collection("storage")
        .where('email', isEqualTo: user)
    //.orderBy('dateAdded', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map<Category>((doc) => Category.fromMap(doc.data(), doc.id))
        .toList());
  }

  Stream<List<Household>> getHouseholdMembers() {
    return FirebaseFirestore.instance
        .collection("households")
        .where("users", arrayContains: authService.getCurentUser()!.email)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map<Household>((doc) => Household.fromMap(doc.data(), doc.id))
        .toList());
  }


  addCategory(category, itemNames, itemQuantities, imageUrl) {
    return FirebaseFirestore.instance.collection("storage").add({
      "email": authService.getCurentUser()!.email,
      "category": category,
      "itemNames": itemNames,
      "itemQuantities": itemQuantities,
      "imageUrl": imageUrl,
      "dateAdded": DateTime.now()
    });
  }

  editCategory(id, category) {
    return FirebaseFirestore.instance
        .collection("storage")
        .doc(id)
        .update({"category": category});
  }

  removeCategory(id) {
    return FirebaseFirestore.instance.collection("storage").doc(id).delete();
  }

  addToCategory(id, category, itemNames, itemQuantities) {
    return FirebaseFirestore.instance.collection("storage").doc(id).set({
      "category": category,
      "itemNames": itemNames,
      "itemQuantities": itemQuantities
    });
  }

  updateItem(id, itemNames, itemQuantities, imageUrl) {
    return FirebaseFirestore.instance.collection("storage").doc(id).update({
      "itemNames": itemNames,
      "itemQuantities": itemQuantities,
      "imageUrl": imageUrl
    });
  }

  createHousehold(name, users, password) {
    return FirebaseFirestore.instance
        .collection("households")
        .add({"name": name, "users": users, "password": password});
  }

  Stream<List<Household>> getAllHousehold() {
    return FirebaseFirestore.instance
        .collection("households")
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map<Household>((doc) => Household.fromMap(doc.data(), doc.id))
        .toList());
  }

  Stream<List<Household>> getUserHousehold() {
    return FirebaseFirestore.instance
        .collection("households")
        .where('users', arrayContains: authService.getCurentUser()!.email)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map<Household>((doc) => Household.fromMap(doc.data(), doc.id))
            .toList());
  }

  removeUser(id, users) {
    return FirebaseFirestore.instance
        .collection("households")
        .doc(id)
        .update({"users": users});
  }

  checkHouseholdCredentials(name, password, allHouseholds) {
    for (int i = 0; i < allHouseholds.length; i++) {
      if (allHouseholds[i].name == name && allHouseholds[i].password == password) {
        return allHouseholds[i];
      }
    }
  }

  joinHousehold(id, users) {
    return FirebaseFirestore.instance
        .collection("households")
        .doc(id)
        .update({"users": users});
  }
}