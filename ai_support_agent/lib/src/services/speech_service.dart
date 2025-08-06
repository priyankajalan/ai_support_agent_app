import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../models/ai_response.dart';

class SpeechService {
  final stt.SpeechToText _speech = stt.SpeechToText();
  bool isListening = false;
  String recognizedText = '';

  Future<bool> initialize() async {
    return await _speech.initialize();
  }

  void startListening(Function(String) onTextRecognized) {
    if (!isListening) {
      isListening = true;
      _speech.listen(
        onResult: (val) {
          recognizedText = val.recognizedWords;
          onTextRecognized(recognizedText);
        },
      );
    }
  }

  Future<AIResponse?> stopListeningAndFetchResponse() async {
    if (isListening) {
      isListening = false;
      await _speech.stop();

      if (recognizedText.trim().isEmpty) {
        return null;
      }

      return await _sendToAPI(recognizedText);
    }
    return null;
  }

  Future<AIResponse?> _sendToAPI(String message) async {
    try {
      print("message sending");
      final response = await http.post(
        Uri.parse('http://10.0.2.2:8000/ask'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'message': message}),
      );

      print("response statusCode ${response.statusCode}");
      if (response.statusCode == 200) {
        final outer = jsonDecode(response.body);
        final parsedJson = jsonDecode(outer['answer']);
        return AIResponse.fromJson(parsedJson);
      } else {
        print('API error: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Exception in _sendToAPI: $e');
      return null;
    }
  }
}
