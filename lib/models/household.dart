class Household {
  String id;
  String name;
  String password;
  List users;

  Household({required this.id, required this.name, required this.password, required this.users});

  Household.fromMap(Map <String, dynamic> snapshot, String id) :
        id = id,
        name = snapshot["name"] ?? '',
        password = snapshot["password"] ?? '',
        users = snapshot["users"] ?? [];
}