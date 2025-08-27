class UserStore {
  static final List<Map<String, String>> _users = [];

  static void registerUser(String email, String password) {
    _users.add({'email': email.trim(), 'password': password});
  }

  static bool authenticate(String email, String password) {
    return _users.any(
      (user) => user['email'] == email.trim() && user['password'] == password,
    );
  }
}
