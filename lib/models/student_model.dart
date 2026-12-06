import 'user_model.dart';

class StudentModel extends UserModel {
  final String nis;
  final String className; // e.g., "1A", "4B" (Bisa dinormalisasi jadi ClassID nanti)
  final int academicYear;

  StudentModel({
    required super.id,
    required super.fullName,
    required super.email,
    super.role = UserRole.student,
    super.photoUrl,
    required this.nis,
    required this.className,
    required this.academicYear,
  });

  factory StudentModel.fromMap(Map<String, dynamic> map, String documentId) {
    return StudentModel(
      id: documentId,
      fullName: map['full_name'] ?? '',
      email: map['email'] ?? '',
      photoUrl: map['photo_url'],
      nis: map['nis'] ?? '',
      className: map['class_name'] ?? '',
      academicYear: map['academic_year'] ?? DateTime.now().year,
    );
  }

  @override
  Map<String, dynamic> toMap() {
    final map = super.toMap();
    map.addAll({
      'nis': nis,
      'class_name': className,
      'academic_year': academicYear,
    });
    return map;
  }
}
