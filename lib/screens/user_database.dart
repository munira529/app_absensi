class UserDatabase {
  static List<Map<String, String>> users = [
    {"username": "admin", "password": "12345"},
  ];

  static bool register(String username, String password) {
    bool sudahAda = users.any((user) => user["username"] == username);

    if (sudahAda) return false;

    users.add({"username": username, "password": password});

    return true;
  }

  static bool login(String username, String password) {
    return users.any(
      (user) => user["username"] == username && user["password"] == password,
    );
  }
}
