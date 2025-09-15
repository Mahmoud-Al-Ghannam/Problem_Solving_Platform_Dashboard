// import 'package:hive_flutter/hive_flutter.dart' show Box, Hive;
//
// class _Keys {
//   static String jwt = "jwt";
//   static String username = "username";
//   static String password = "password";
// }
//
// class LocalStorageService {
//   Future<void> put(String key, dynamic value) async {
//     var box = await Hive.openBox("default");
//     await box.put(key, value);
//     // Hive.close();
//   }
//
//   Future<dynamic> get(String key) async {
//     var box = await Hive.openBox("default");
//     var value = box.get(key);
//     // Hive.close();
//     return value;
//   }
//
//   Future<void> saveJWT(String jwt) async {
//     await put(_Keys.jwt, jwt);
//   }
//
//   Future<String?> restoreJWT() async {
//     return await get(_Keys.jwt);
//   }
//
//   Future<void> saveUsername(String username) async {
//     await put(_Keys.username, username);
//   }
//
//   Future<String?> restoreUsername() async {
//     return await get(_Keys.username);
//   }
//
//   Future<void> savePassword(String password) async {
//     await put(_Keys.password, password);
//   }
//
//   Future<String?> restorePassword() async {
//     return await get(_Keys.password);
//   }
// }
