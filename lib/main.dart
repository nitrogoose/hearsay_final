import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hearsay_final/core/models/user_model.dart';
import 'package:hearsay_final/features/auth/screens/auth_screen.dart';
import 'package:hearsay_final/core/models/phrase_model.dart';

//But Hive doesn’t store its database in these public folders.
// Instead, it saves files in the internal app storage sandbox, which is not visible in the normal file explorer you’re using.

Future<void> main() async {
  await Hive.initFlutter();
  //Sets up the storage directory where Hive boxes (databases) will be stored.

  // Register both adapters
  Hive.registerAdapter(UserAdapter());
  Hive.registerAdapter(PhraseAdapter());

  // Open both boxes
  await Hive.openBox<User>('users');
  await Hive.openBox<Phrase>('phrases');

  runApp(const MyApp());
}

//A StatelessWidget root (MyApp) → just sets up the theme, routes, etc.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    //The build method describes what UI the widget should display.
    return MaterialApp(
      // This line removes the debug banner
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity, // spacing padding related to platforms ios android
      ),
      home: const AuthScreen(),
    );
  }
}