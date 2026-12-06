import '../models/student_model.dart';
import '../models/journal_model.dart';
import '../models/user_model.dart';

class DummyDataService {
  // Mock Logged In User
  static UserModel currentUser = UserModel(
    id: 'guru_001',
    fullName: 'Ibu Sri Wahyuni, S.Pd.',
    email: 'sri.wahyuni@sekolah.id',
    role: UserRole.teacher,
    photoUrl: 'https://i.pravatar.cc/300?img=5',
  );

  // Mock Students
  static List<StudentModel> students = [
    StudentModel(
      id: 's_001',
      fullName: 'Ahmad Budi Santoso',
      email: 'budi@siswa.id',
      nis: '2024001',
      className: '4A',
      academicYear: 2024,
      photoUrl: 'https://i.pravatar.cc/300?img=11',
    ),
    StudentModel(
      id: 's_002',
      fullName: 'Siti Aminah',
      email: 'siti@siswa.id',
      nis: '2024002',
      className: '4A',
      academicYear: 2024,
      photoUrl: 'https://i.pravatar.cc/300?img=20',
    ),
    StudentModel(
      id: 's_003',
      fullName: 'Eko Prasetyo',
      email: 'eko@siswa.id',
      nis: '2024003',
      className: '4A',
      academicYear: 2024,
      photoUrl: 'https://i.pravatar.cc/300?img=33',
    ),
    StudentModel(
      id: 's_004',
      fullName: 'Dewi Sartika',
      email: 'dewi@siswa.id',
      nis: '2024004',
      className: '4A',
      academicYear: 2024,
      photoUrl: 'https://i.pravatar.cc/300?img=41',
    ),
  ];

  // Mock Journals (Observations)
  static List<JournalModel> journals = [
    JournalModel(
      id: 'j_101',
      teacherId: 'guru_001',
      studentId: 's_001',
      studentName: 'Ahmad Budi Santoso',
      recordedAt: DateTime.now().subtract(const Duration(hours: 2)),
      transcript: "Budi berinisiatif memimpin doa sebelum makan siang tanpa diminta guru.",
      dimensionIds: ['beriman_bertakwa'], // Code for Dimension
      sentimentScore: 0.9,
      isVerified: true,
    ),
    JournalModel(
      id: 'j_102',
      teacherId: 'guru_001',
      studentId: 's_002',
      studentName: 'Siti Aminah',
      recordedAt: DateTime.now().subtract(const Duration(days: 1)),
      transcript: "Siti berbagi bekal makanannya dengan temannya yang lupa membawa uang saku.",
      dimensionIds: ['gotong_royong', 'berakhlak_mulia'],
      sentimentScore: 0.95,
      isVerified: true,
    ),
    JournalModel(
      id: 'j_103',
      teacherId: 'guru_001',
      studentId: 's_003',
      studentName: 'Eko Prasetyo',
      recordedAt: DateTime.now().subtract(const Duration(days: 2)),
      transcript: "Eko terlihat membuang sampah sembarangan di halaman sekolah setelah jam istirahat.",
      dimensionIds: ['berakhlak_mulia'], // Negative context indicator needed in logic
      sentimentScore: -0.5,
      isVerified: false, 
    ),
  ];
}
