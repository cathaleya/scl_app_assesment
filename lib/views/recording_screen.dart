import 'package:flutter/material.dart';
import '../services/speech_service.dart';
import '../services/dummy_data_service.dart';
import '../models/student_model.dart';
import 'package:avatar_glow/avatar_glow.dart'; // Optional: for animation if added to pubspec

class RecordingScreen extends StatefulWidget {
  const RecordingScreen({super.key});

  @override
  State<RecordingScreen> createState() => _RecordingScreenState();
}

class _RecordingScreenState extends State<RecordingScreen> {
  final SpeechService _speechService = SpeechService();
  bool _isListening = false;
  String _text = "Tekan mikrofon untuk mulai merekam...";
  StudentModel? _selectedStudent;

  @override
  void initState() {
    super.initState();
    // Default select first student for demo
    _selectedStudent = DummyDataService.students.first;
    _speechService.initSpeech();
  }

  void _listen() async {
    if (!_isListening) {
      bool available = await _speechService.initSpeech();
      if (available) {
        setState(() => _isListening = true);
        _speechService.startListening(
          onResult: (val) => setState(() {
            _text = val;
            
            // Artificial Logic: Auto-Correction for Demo
            if (_text.toLowerCase().contains("budi")) {
              _selectedStudent = DummyDataService.students.firstWhere((s) => s.fullName.contains("Budi"));
            } else if (_text.toLowerCase().contains("siti")) {
              _selectedStudent = DummyDataService.students.firstWhere((s) => s.fullName.contains("Siti"));
            }
          }),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Microphone permission denied / not available")),
        );
      }
    } else {
      setState(() => _isListening = false);
      _speechService.stopListening();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jurnal Suara'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Student Selector
            DropdownButtonFormField<StudentModel>(
              value: _selectedStudent,
              decoration: const InputDecoration(
                labelText: 'Pilih Siswa (atau sebut nama)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              items: DummyDataService.students.map((StudentModel student) {
                return DropdownMenuItem<StudentModel>(
                  value: student,
                  child: Text(student.fullName),
                );
              }).toList(),
              onChanged: (val) => setState(() => _selectedStudent = val),
            ),
            const SizedBox(height: 30),
            
            // Text Preview Box
            Container(
              padding: const EdgeInsets.all(16),
              height: 200,
              decoration: BoxDecoration(
                color: _isListening ? Colors.blue.withOpacity(0.05) : Colors.grey.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _isListening ? Colors.blue : Colors.grey.shade300,
                  width: 2,
                ),
              ),
              child: SingleChildScrollView(
                child: Text(
                  _text,
                  style: TextStyle(
                    fontSize: 20.0,
                    color: _isListening ? Colors.black87 : Colors.grey,
                    fontWeight: _isListening ? FontWeight.w500 : FontWeight.normal,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            if (_isListening)
              const Text(
                "Mendengarkan...",
                style: TextStyle(color: Colors.red, fontStyle: FontStyle.italic),
              ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: GestureDetector(
        onTapDown: (_) => _listen(), // Toggle logic inside _listen handles state
        child: Container(
          height: 70,
          width: 70,
          decoration: BoxDecoration(
            color: _isListening ? Colors.red : Theme.of(context).primaryColor,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: (_isListening ? Colors.red : Theme.of(context).primaryColor).withOpacity(0.4),
                blurRadius: 10,
                spreadRadius: 2,
              )
            ],
          ),
          child: Icon(_isListening ? Icons.stop : Icons.mic, size: 35, color: Colors.white),
        ),
      ),
    );
  }
}
