import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart'; // Import the TTS package
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hearsay_final/core/models/phrase_model.dart';
import 'package:hearsay_final/core/services/database_service.dart';
import 'package:hearsay_final/features/phrases/screens/add_edit_phrase_screen.dart';

// Converted to a StatefulWidget to manage the TTS engine
class PhrasesScreen extends StatefulWidget {
  const PhrasesScreen({super.key});

  @override
  State<PhrasesScreen> createState() => _PhrasesScreenState();
}

class _PhrasesScreenState extends State<PhrasesScreen> {
  // Create an instance of the TTS engine
  final FlutterTts flutterTts = FlutterTts();

  // Method to speak the given text
  Future<void> _speak(String text) async {
    await flutterTts.speak(text);
  }

  @override
  void dispose() {
    // Stop any ongoing speech when the screen is closed
    flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Phrases'),
        backgroundColor: Colors.deepPurple,
      ),
      body: ValueListenableBuilder(
        valueListenable: DatabaseService.instance.getPhrases(),
        builder: (context, Box<Phrase> box, _) {
          final phrases = box.values.toList().cast<Phrase>();
          if (phrases.isEmpty) {
            return const Center(
              child: Text(
                'No phrases yet.\nTap the + button to add one!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: phrases.length,
            itemBuilder: (context, index) {
              final phrase = phrases[index];
              return Card(
                elevation: 3,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  title: Text(phrase.text, style: const TextStyle(fontSize: 16)),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // NEW: Speak Button
                      IconButton(
                        icon: const Icon(Icons.volume_up, color: Colors.green),
                        onPressed: () {
                          _speak(phrase.text);
                        },
                      ),
                      // Edit Button
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blueGrey),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AddEditPhraseScreen(phrase: phrase),
                            ),
                          );
                        },
                      ),
                      // Delete Button
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () {
                          DatabaseService.instance.deletePhrase(phrase.id);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEditPhraseScreen()),
          );
        },
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add),
      ),
    );
  }
}