import 'dart:async';

class DemoUser {
  final String email;
  DemoUser({required this.email});
}

class AuthService {
  static DemoUser? _currentUser = DemoUser(email: 'demo@kitchencontrol.app');
  static final Map<String, String> _accounts = {
    'demo@kitchencontrol.app': 'demo123',
  };
  static final StreamController<DemoUser?> _authController =
      StreamController<DemoUser?>.broadcast();

  Future<DemoUser> register(email, password) async {
    final e = email.toString().trim();
    if (_accounts.containsKey(e)) {
      throw Exception('] Email is already registered.');
    }
    _accounts[e] = password.toString();
    _currentUser = DemoUser(email: e);
    _authController.add(_currentUser);
    return _currentUser!;
  }

  Future<DemoUser> login(email, password) async {
    final e = email.toString().trim();
    if (_accounts[e] != password.toString()) {
      throw Exception('] Invalid email or password. Try demo@kitchencontrol.app / demo123');
    }
    _currentUser = DemoUser(email: e);
    _authController.add(_currentUser);
    return _currentUser!;
  }

  Stream<DemoUser?> getAuthUser() async* {
    yield _currentUser;
    yield* _authController.stream;
  }

  Future<void> logOut() async {
    _currentUser = null;
    _authController.add(null);
  }

  DemoUser? getCurrentUser() {
    return _currentUser;
  }

  Future<void> forgotPassword(email) async {
    return;
  }
}
