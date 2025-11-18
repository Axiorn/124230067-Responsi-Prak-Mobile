import 'package:hive/hive.dart';

part 'user_model.g.dart';

@HiveType(typeId: 0)
class UserModel {
  @HiveField(0)
  String username;

  @HiveField(1)
  String password;

  @HiveField(2)
  String nim;

  @HiveField(3)
  String fullName;

  @HiveField(4)
  String photoPath;

  UserModel({
    required this.username,
    required this.password,
    required this.nim,
    required this.fullName,
    required this.photoPath,
  });
}