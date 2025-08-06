import 'package:flutter/material.dart';
import 'services/speech_service.dart';
import 'models/ai_response.dart';
import 'widgets/mic_button.dart';
import 'widgets/response_display.dart';

class SpeechScreen extends StatefulWidget {
  @override
  SpeechScreenState createState() => SpeechScreenState();
}

class SpeechScreenState extends State<SpeechScreen> {
  final SpeechService _speechService = SpeechService();

  bool _isListening = false;
  String _userText = 'Press and hold the button to speak';
  AIResponse? _aiResponse;

  @override
  void initState() {
    super.initState();
    _initSpeech();
  }

  void _initSpeech() async {
    bool available = await _speechService.initialize();
    if (!available) {
      setState(() {
        _userText = 'Speech recognition is not available on this device.';
      });
    }
  }

  void _startListening() {
    _speechService.startListening((text) {
      setState(() {
        _userText = text;
      });
    });

    setState(() {
      _isListening = true;
    });
  }

  void _stopListening() async {
    setState(() {
      _isListening = false;
    });

    final response = await _speechService.stopListeningAndFetchResponse();
    if (response != null) {
      setState(() {
        _aiResponse = response;
      });
    } else {
      setState(() {
        _aiResponse = null;
        _userText = 'Could not process input. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('VoiceLine Support Agent'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text('Speak your issue below:', style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text(_userText, style: TextStyle(fontSize: 16)),
            Divider(height: 30),
            Text('Agent Response:', style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Expanded(
              child: _aiResponse != null
                  ? ResponseDisplay(response: _aiResponse!)
                  : Center(child: Text('No response yet.')),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: MicButton(
        isListening: _isListening,
        onPressedDown: _startListening,
        onReleased: _stopListening,
      ),
    );
  }
}
