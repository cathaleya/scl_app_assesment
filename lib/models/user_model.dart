enum UserRole { teacher, student, parent }

class UserModel {
  final String id;
  final String fullName;
  final String email; // atau NIS/NIP
  final UserRole role;
  final String? photoUrl;

  UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.role,
    this.photoUrl,
  });

  // Factory untuk membuat object dari Map (Firestore/JSON)
  factory UserModel.fromMap(Map<String, dynamic> map, String documentId) {
    return UserModel(
      id: documentId,
      fullName: map['full_name'] ?? '',
      email: map['email'] ?? '',
      role: _parseRole(map['role']),
      photoUrl: map['photo_url'],
    );
  }

  // Method untuk mengubah object ke Map (untuk disimpan ke DB)
  Map<String, dynamic> toMap() {
    return {
      'full_name': fullName,
      'email': email,
      'role': role.name, // 'teacher', 'student'
      'photo_url': photoUrl,
    };
  }

  static UserRole _parseRole(String? roleStr) {
    switch (roleStr) {
      case 'student': return UserRole.student;
      case 'parent': return UserRole.parent;
      default: return UserRole.teacher;
    }
  }
}
