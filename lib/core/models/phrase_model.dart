import 'package:hive/hive.dart';
part 'phrase_model.g.dart'; // Will be generated

@HiveType(typeId: 1) // NOTE: typeId is 1, because User is 0
class Phrase {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String text;

  Phrase({required this.id, required this.text});
}