import 'package:flutter/material.dart';
import '../../../core/services/database_service.dart';
import '../../home/screens/home_screen.dart';

class LoginScreen extends StatefulWidget {
  final VoidCallback showSignupPage;
  const LoginScreen({super.key, required this.showSignupPage});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
//final means: this variable can’t be reassigned to a new object.
// But the object itself can change internally.
  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }
//say navigating away from the login screen 100 times:
// Each time, a new usernameController and passwordController are created.
// If you don’t dispose(), the old ones still sit in memory, even though the widget is gone.

  Future<void> handleLogin() async {
    String username = usernameController.text.trim();
    String password = passwordController.text.trim();
    if (username.isEmpty || password.isEmpty) return;

    final user = await DatabaseService.instance.loginUser(username, password);

    //Returns either:
    // a User object (if login is successful), or
    // null (if no match found).
    // Stored in user.

    if (mounted && user != null) { //block only runs if the screen is still alive and login worked.
      Navigator.pushReplacement( //pushReplacement removes the login screen from the stack
        context,
        MaterialPageRoute(
          builder: (_) => HomeScreen(username: user.username),
        ),
      );
    } else if (mounted) { //failed login but widget still there (user has not moved away)

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invalid username or password.'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }


  //he build method is called every time Flutter needs to re-render this widget.
  // Returns a Widget that represents the screen.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Use a background color for the whole screen
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Center(
          // Ensures the form doesn't overflow when the keyboard appears
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center, //vertically centers the column within its parent
                children: [
                  // App Logo/Icon
                  const Icon(
                    Icons.lock_person_sharp,
                    size: 100,
                    color: Colors.deepPurple,
                  ),
                  const SizedBox(height: 50),

                  // Welcome Text
                  const Text(
                    "Welcome Back!",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "We've missed you",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 50),

                  // Username TextField
                  TextField(
                    controller: usernameController,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.person, color: Colors.grey[600]),
                      hintText: 'Username',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Password TextField
                  TextField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.lock, color: Colors.grey[600]),
                      hintText: 'Password',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),

                  // Login Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: handleLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Login',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Signup Navigation
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Not a member?",
                        style: TextStyle(color: Colors.grey[700]),
                      ),
                      TextButton(
                        onPressed: widget.showSignupPage,
                        child: const Text(
                          'Register now',
                          style: TextStyle(
                            color: Colors.deepPurple,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}