import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TtsScreen extends StatefulWidget {
  const TtsScreen({super.key});

  @override
  State<TtsScreen> createState() => _TtsScreenState();
}

class _TtsScreenState extends State<TtsScreen> {
  final FlutterTts flutterTts = FlutterTts();
  //final means you can’t reassign flutterTts to a different object, but you can call its methods.
  //flutterTts.setLanguage("en-US");   //  allowed
  // flutterTts.speak("Hello World");   //  allowed
  //final FlutterTts flutterTts = FlutterTts();
  //
  // flutterTts = FlutterTts(); //  ERROR: cannot reassign a final variable

  final TextEditingController textController = TextEditingController();

  Future<void> _speak() async {
    if (textController.text.isNotEmpty) {
      await flutterTts.speak(textController.text);
    }
  }

  //when the State object is permanently removed from the widget tree (user navigated away and the widget is destroyed).
  // It’s the place to clean up resources.
  @override
  void dispose() {
    flutterTts.stop();
    textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Text-to-Speech'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Text Input Field
            TextField(
              controller: textController,
              maxLines: 8,
              decoration: InputDecoration(
                hintText: 'Enter text to speak...',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Speak Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _speak,
                icon: const Icon(Icons.volume_up, color: Colors.white),
                label: const Text(
                  'Speak',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      backgroundColor: Colors.grey[200],
    );
  }
}