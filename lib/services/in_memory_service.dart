class _Keys {
  static String jwt = "jwt";
  static String username = "username";
  static String password = "password";
}

class InMemoryService {
  final Map<String, dynamic> _db = {};

  void put (String key,dynamic value) => _db[key] = value;
  dynamic get (String key) => _db[key];


  void putToken (String token) => _db[_Keys.jwt];
  void putUsername (String username) => _db[_Keys.username] = username;
  void putPassword (String password) => _db[_Keys.password] = password;

  String? getToken () => _db[_Keys.jwt];
  String? getUsername () => _db[_Keys.username];
  String? getPassword () => _db[_Keys.password];
}
