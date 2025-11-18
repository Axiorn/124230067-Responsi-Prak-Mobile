import 'package:hive/hive.dart';
import 'package:responsi_ppam/data/models/user_model.dart';

class HiveService {
  static const String userBoxName = "users";

  static Future<void> addUser(UserModel user) async {
    var box = await Hive.openBox<UserModel>(userBoxName);
    await box.put(user.username, user);
  }

  static Future<UserModel?> getUser(String username) async {
    var box = await Hive.openBox<UserModel>(userBoxName);
    return box.get(username);
  }
}