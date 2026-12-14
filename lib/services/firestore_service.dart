import 'dart:async';
import 'package:kitchen_control/models/category.dart';
import 'package:kitchen_control/models/household.dart';
import 'package:kitchen_control/services/auth_service.dart';

class FirestoreService {
  final AuthService authService = AuthService();

  static final List<Household> _households = [
    Household(
      id: 'hh-demo-1',
      name: 'Frias Family Fridge',
      password: 'kitchen123',
      users: ['demo@kitchencontrol.app'],
    ),
  ];

  static final List<Category> _categories = [
    Category(
      id: 'cat-dairy',
      email: 'demo@kitchencontrol.app',
      category: 'Dairy & Eggs',
      itemNames: ['Fresh Milk (1L)', 'Free-Range Eggs', 'Cheddar Cheese'],
      itemQuantities: [2, 12, 1],
      imageUrl: [
        'images/kitchen_control_logo.PNG',
        'images/painting_logo.PNG',
        'images/kitchen_control_logo.PNG',
      ],
      dateAdded: DateTime.now(),
    ),
    Category(
      id: 'cat-produce',
      email: 'demo@kitchencontrol.app',
      category: 'Fresh Produce',
      itemNames: ['Baby Spinach', 'Cherry Tomatoes', 'Gala Apples'],
      itemQuantities: [1, 2, 6],
      imageUrl: [
        'images/painting_logo.PNG',
        'images/kitchen_control_logo.PNG',
        'images/painting_logo.PNG',
      ],
      dateAdded: DateTime.now(),
    ),
    Category(
      id: 'cat-beverages',
      email: 'demo@kitchencontrol.app',
      category: 'Beverages',
      itemNames: ['Cold Brew Coffee', 'Sparkling Water'],
      itemQuantities: [3, 4],
      imageUrl: [
        'images/kitchen_control_logo.PNG',
        'images/painting_logo.PNG',
      ],
      dateAdded: DateTime.now(),
    ),
  ];

  static final StreamController<void> _changes =
      StreamController<void>.broadcast();

  void _notify() => _changes.add(null);

  Stream<List<Category>> getCategories(user) async* {
    yield _categories.where((c) => c.email == user).toList();
    await for (final _ in _changes.stream) {
      yield _categories.where((c) => c.email == user).toList();
    }
  }

  Stream<List<Household>> getHouseholdMembers() async* {
    List<Household> filter() {
      final email = authService.getCurrentUser()?.email;
      if (email == null) return [];
      return _households.where((h) => h.users.contains(email)).toList();
    }

    yield filter();
    await for (final _ in _changes.stream) {
      yield filter();
    }
  }

  Future<void> addCategory(category, itemNames, itemQuantities, imageUrl) async {
    final email = authService.getCurrentUser()?.email ?? 'demo@kitchencontrol.app';
    _categories.add(Category(
      id: 'cat-${DateTime.now().millisecondsSinceEpoch}',
      email: email,
      category: category.toString(),
      itemNames: List.from(itemNames ?? []),
      itemQuantities: List.from(itemQuantities ?? []),
      imageUrl: List.from(imageUrl ?? []),
      dateAdded: DateTime.now(),
    ));
    _notify();
  }

  Future<void> editCategory(id, category) async {
    for (final c in _categories) {
      if (c.id == id) {
        c.category = category.toString();
      }
    }
    _notify();
  }

  Future<void> removeCategory(id) async {
    _categories.removeWhere((c) => c.id == id);
    _notify();
  }

  Future<void> addToCategory(id, category, itemNames, itemQuantities) async {
    for (final c in _categories) {
      if (c.id == id) {
        c.category = category.toString();
        c.itemNames = List.from(itemNames);
        c.itemQuantities = List.from(itemQuantities);
      }
    }
    _notify();
  }

  Future<void> updateItem(id, itemNames, itemQuantities, imageUrl) async {
    for (final c in _categories) {
      if (c.id == id) {
        c.itemNames = List.from(itemNames);
        c.itemQuantities = List.from(itemQuantities);
        c.imageUrl = List.from(imageUrl);
      }
    }
    _notify();
  }

  Future<void> createHousehold(name, users, password) async {
    _households.add(Household(
      id: 'hh-${DateTime.now().millisecondsSinceEpoch}',
      name: name.toString(),
      password: password.toString(),
      users: List.from(users ?? []),
    ));
    _notify();
  }

  Stream<List<Household>> getAllHousehold() async* {
    yield List<Household>.from(_households);
    await for (final _ in _changes.stream) {
      yield List<Household>.from(_households);
    }
  }

  dynamic checkHouseholdCredentials(name, password, allHouseholds) {
    for (final h in allHouseholds) {
      if (h.name == name && h.password == password) {
        return h;
      }
    }
    return null;
  }

  Future<void> joinHousehold(id, users) async {
    for (final h in _households) {
      if (h.id == id) {
        h.users = List.from(users);
      }
    }
    _notify();
  }

  Stream<List<Household>> getUserHousehold() => getHouseholdMembers();

  Future<void> editHousehold(id, name, password) async {
    for (final h in _households) {
      if (h.id == id) {
        h.name = name.toString();
        h.password = password.toString();
      }
    }
    _notify();
  }

  Future<void> removeUser(id, users) async {
    for (final h in _households) {
      if (h.id == id) {
        h.users = List.from(users);
      }
    }
    _notify();
  }
}
