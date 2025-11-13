import 'package:flutter/material.dart';
import '../../auth/screens/auth_screen.dart';
import '../../phrases/screens/phrases_screen.dart'; // Import the new phrases screen
import '../../tts/screens/tts_screen.dart';

class HomeScreen extends StatelessWidget { //That username never changes inside HomeScreen. no dynamic change in UI
  final String username;
  const HomeScreen({super.key, required this.username}); //username necessary

  @override //Overrides the build method → this describes how the UI of HomeScreen looks.
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement( //pushrep means users cant go back to logged in screen
                context,
                MaterialPageRoute(builder: (_) => const AuthScreen()), //logout, build the auth screen
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Message
            Text(
              'Welcome, $username!',
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),

            // Option 1: Text-to-Speech
            _buildOptionCard(
              context: context,
              icon: Icons.volume_up,
              title: 'Text-to-Speech',
              subtitle: 'Convert written text into voice.',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TtsScreen()),
                );
              },
            ),
            const SizedBox(height: 20),

            // Option 2: My Phrases (Updated)
            _buildOptionCard(
              context: context,
              icon: Icons.article, // Changed icon
              title: 'My Phrases', // Changed title
              subtitle: 'Manage your commonly used phrases.', // Changed subtitle
              onTap: () {
                // Changed navigation action
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PhrasesScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget to build the tappable option cards
  Widget _buildOptionCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell( //makes the whole card tappable and shows a ripple effect when tapped.
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              Icon(icon, size: 40, color: Colors.deepPurple),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}