import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'signup_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key}); //constructor

  @override
  State<AuthScreen> createState() => _AuthScreenState();
  //Creates the state object for this widget. Flutter calls this once when the widget is inserted into the tree. _AuthScreenState (below) holds the mutable data and the build method.
}

class _AuthScreenState extends State<AuthScreen> {
  // This boolean controls which screen is visible. Initially, we show the login page.
  bool showLoginPage = true;

  // This method flips the boolean state to switch between the login and signup screens.
  void toggleScreens() {

    setState(() {  //state has changed and the widget needs to rebuild.
      showLoginPage = !showLoginPage;
    });
  }

  @override
  Widget build(BuildContext context) { //runs again whenever setState is called.
    // Based on the state, return either the Login or Signup screen.
    // We pass the 'toggleScreens' method down to them so they can call it.
    if (showLoginPage) {
      return LoginScreen(showSignupPage: toggleScreens);
    } else {
      return SignupScreen(showLoginPage: toggleScreens);
    }
  }
}