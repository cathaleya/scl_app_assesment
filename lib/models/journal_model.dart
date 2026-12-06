class JournalModel {
  final String id;
  final String teacherId;
  final String studentId;
  final String studentName; // Denormalisasi agar tidak perlu join query terus
  final DateTime recordedAt;
  final String? audioUrl;
  final String transcript;
  final List<String> dimensionIds; // Profil Pelajar Pancasila IDs
  final bool isVerified;
  final double sentimentScore;

  JournalModel({
    required this.id,
    required this.teacherId,
    required this.studentId,
    required this.studentName,
    required this.recordedAt,
    this.audioUrl,
    required this.transcript,
    this.dimensionIds = const [],
    this.isVerified = false,
    this.sentimentScore = 0.0,
  });

  factory JournalModel.fromMap(Map<String, dynamic> map, String documentId) {
    return JournalModel(
      id: documentId,
      teacherId: map['teacher_id'] ?? '',
      studentId: map['student_id'] ?? '',
      studentName: map['student_name'] ?? 'Unknown',
      recordedAt: DateTime.tryParse(map['recorded_at'] ?? '') ?? DateTime.now(),
      audioUrl: map['audio_url'],
      transcript: map['transcript'] ?? '',
      dimensionIds: List<String>.from(map['dimension_ids'] ?? []),
      isVerified: map['is_verified'] ?? false,
      sentimentScore: (map['sentiment_score'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'teacher_id': teacherId,
      'student_id': studentId,
      'student_name': studentName,
      'recorded_at': recordedAt.toIso8601String(),
      'audio_url': audioUrl,
      'transcript': transcript,
      'dimension_ids': dimensionIds,
      'is_verified': isVerified,
      'sentiment_score': sentimentScore,
    };
  }
}
