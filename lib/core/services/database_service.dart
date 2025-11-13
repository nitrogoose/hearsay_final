import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../models/phrase_model.dart';
import '../models/user_model.dart';
import 'package:flutter/foundation.dart';

class DatabaseService {
  // A singleton pattern ensures we only use one instance of this class.
  DatabaseService._privateConstructor();
  static final DatabaseService instance = DatabaseService._privateConstructor();
  //static as variable belongs to class
  //globally available singleton
  //The singleton DatabaseService acts like that manager — a single “gatekeeper” to the DB.

  // Box references for both Users and Phrases
  final Box<User> _usersBox = Hive.box<User>('users');
  final Box<Phrase> _phrasesBox = Hive.box<Phrase>('phrases');
  final _uuid = const Uuid(); // For generating unique IDs

  // --- USER METHODS ---

  /// Adds a new user to the box. Returns false if the username already exists.
  Future<bool> registerUser(User user) async {
    if (_usersBox.containsKey(user.username)) {
      return false; // Username already taken
    }
    await _usersBox.put(user.username, user);
    return true; // Success
  }

  /// Retrieves a user if the username and password match.
  Future<User?> loginUser(String username, String password) async {
    final user = _usersBox.get(username);
    if (user != null && user.password == password) {
      return user;
    }
    return null; // Failed login
  }

  // --- PHRASE CRUD METHODS ---

  /// READ: Gets a listenable list of all phrases for reactive UI updates.
  ValueListenable<Box<Phrase>> getPhrases() => _phrasesBox.listenable();

  /// CREATE: Adds a new phrase with a unique ID.
  Future<void> addPhrase(String text) async {
    final newId = _uuid.v4();
    final newPhrase = Phrase(id: newId, text: text);
    await _phrasesBox.put(newId, newPhrase);
  }

  /// UPDATE: Updates an existing phrase.
  Future<void> updatePhrase(Phrase phrase) async {
    await _phrasesBox.put(phrase.id, phrase);
  }

  /// DELETE: Removes a phrase from the box using its ID.
  Future<void> deletePhrase(String id) async {
    await _phrasesBox.delete(id);
  }
}