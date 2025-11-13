import 'package:flutter/material.dart';
import 'package:hearsay_final/core/models/phrase_model.dart';
import 'package:hearsay_final/core/services/database_service.dart';

class AddEditPhraseScreen extends StatefulWidget {
  final Phrase? phrase; // If phrase is not null, we are editing

  const AddEditPhraseScreen({super.key, this.phrase});

  @override
  State<AddEditPhraseScreen> createState() => _AddEditPhraseScreenState();
}

class _AddEditPhraseScreenState extends State<AddEditPhraseScreen> {
  final TextEditingController _textController = TextEditingController();
  //we dont reassign the controller
  bool get _isEditing => widget.phrase != null; //returns true if phrase was passed into widget

  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      _textController.text = widget.phrase!.text; //not null
    }
  }

  Future<void> _savePhrase() async {
    if (_textController.text.isEmpty) return;

    if (_isEditing) {
      final updatedPhrase = Phrase(id: widget.phrase!.id, text: _textController.text);
      await DatabaseService.instance.updatePhrase(updatedPhrase); //make sure we dont add but update with same id
    } else {
      await DatabaseService.instance.addPhrase(_textController.text);
    }

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Phrase' : 'Add Phrase'),
        backgroundColor: Colors.deepPurple,
        // The 'actions' list with the save button has been removed from here.
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        // A Column is used to stack the button above the text field.
        child: Column(
          children: [
            // This is the new, prominent Save button.
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _savePhrase,
                icon: const Icon(Icons.save, color: Colors.white),
                label: const Text(
                  'Save Phrase',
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
            const SizedBox(height: 20),

            // This is the text input field.
            TextField(
              controller: _textController,
              maxLines: 8,
              autofocus: true,
              decoration: InputDecoration(
                hintText: 'Enter your phrase here...',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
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