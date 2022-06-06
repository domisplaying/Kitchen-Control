import 'package:flutter/material.dart';
import 'package:kitchen_control/models/categories.dart';

class CategoryList with ChangeNotifier {
  List<Category> myCategories = [
    Category("Meat", DateTime.now().subtract(Duration(days: 3))),
    Category("Sauces", DateTime.now().subtract(Duration(days: 4))),
    Category("Dairy", DateTime.now().subtract(Duration(days: 5)))
  ];

  List<Category> getCategoryList() {
    return myCategories;
  }

  void addCategory(newCategory) {
    myCategories.insert(0, newCategory);
    notifyListeners();
  }

  void removeCategory(i) {
    myCategories.removeAt(i);
    notifyListeners();
  }

  Category getLatestCategory() {
    List<Category> temp = List.from(myCategories);
    temp.sort((a,b) {
      if (a.dateTimeAdded.isBefore(b.dateTimeAdded)) return 1;
      else return 0;
    });
    return temp[0];
}
}
