import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:permission_handler/permission_handler.dart';

class SpeechService {
  late stt.SpeechToText _speech;
  bool _isAvailable = false;
  
  // Singleton pattern
  static final SpeechService _instance = SpeechService._internal();
  factory SpeechService() => _instance;
  SpeechService._internal() {
    _speech = stt.SpeechToText();
  }

  Future<bool> initSpeech() async {
    var status = await Permission.microphone.request();
    if (status != PermissionStatus.granted) {
      return false;
    }

    _isAvailable = await _speech.initialize(
      onStatus: (status) => print('Speech Status: \$status'),
      onError: (errorNotification) => print('Speech Error: \$errorNotification'),
    );
    return _isAvailable;
  }

  Future<void> startListening({required Function(String) onResult}) async {
    if (!_isAvailable) {
      await initSpeech(); // Auto retry init if not ready
    }

    if (_isAvailable) {
      _speech.listen(
        onResult: (val) => onResult(val.recognizedWords),
        localeId: 'id_ID', // Prioritize Indonesian
        listenFor: const Duration(seconds: 30),
        pauseFor: const Duration(seconds: 5),
        cancelOnError: true,
      );
    }
  }

  Future<void> stopListening() async {
    await _speech.stop();
  }

  bool get isListening => _speech.isListening;
  bool get isAvailable => _isAvailable;
}
