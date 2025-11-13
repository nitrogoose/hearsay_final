import 'package:hive/hive.dart';

// This line connects to a file that will be automatically generated.
part 'user_model.g.dart';

// The '@HiveType' annotation marks this class for code generation.

//tells Hive this class should be stored in a box.

@HiveType(typeId: 0)  //typeid 0 for user, 1 for phrases
class User {
  // The '@HiveField' annotation marks a field for storage.
  // The number must be unique for each field within the class.
  @HiveField(0)
  final String username;

  @HiveField(1)
  final String password;

  User({required this.username, required this.password});
}