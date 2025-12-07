import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Test form',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const MyHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _controller = TextEditingController();

  String _displayedText = '';
  int _updateCounter = 0;
  
  // saving the last value
  String _lastSavedText = '';

  // showring error
  String? _errorMessage;

  static const textFieldKey = Key('input_text_field');
  static const saveButtonKey = Key('save_and_update_button');
  static const displayedTextKey = Key('displayed_text');
  static const counterTextKey = Key('update_counter_text');

  void _updateText() {
    String currentText = _controller.text.trim();

    setState(() {
      _errorMessage = null; // clear error

      // check is input empty
      if (currentText.isEmpty) {
        _errorMessage = 'Field shouldn\'t be empty';
        return;
      }

      // check if value has changed
      if (currentText == _lastSavedText) {
        _errorMessage = 'The value hasn\'t changed';
        return;
      }

      // update
      _displayedText = currentText;
      _lastSavedText = currentText;
      _updateCounter++;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Test form'),
        centerTitle: true,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Enter some text',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),

                TextField(
                  key: textFieldKey,
                  controller: _controller,
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    hintText: 'Enter something',
                    errorText: _errorMessage,        // ← было забыто!
                    errorMaxLines: 2,
                    contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
                  ),
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 40),

                const Text(
                  'Last saved value',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),

                Text(
                  key: displayedTextKey,
                  _displayedText.isEmpty ? '(nothing was saved for now)' : _displayedText,
                  style: const TextStyle(fontSize: 28, color: Colors.deepPurple, fontWeight: FontWeight.w600),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),

                Text(
                  key: counterTextKey,
                  'Number of successful updates: $_updateCounter',
                  style: const TextStyle(fontSize: 22, color: Colors.green, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 50),

                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    key: saveButtonKey,
                    onPressed: _updateText,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: const Text(
                      'Save and update',
                      style: TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}