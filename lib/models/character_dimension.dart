class CharacterDimension {
  final String id;
  final String name;
  final List<String> indicators;
  final String icon; // Icon name from Material Icons

  CharacterDimension({
    required this.id,
    required this.name,
    required this.indicators,
    required this.icon,
  });

  static List<CharacterDimension> get dimensions => [
    CharacterDimension(
      id: 'faith',
      name: 'Keimanan & Ketakwaan',
      icon: 'auto_awesome',
      indicators: [
        '1.1.1 Pembiasaan Doa Harian: Siswa membiasakan diri berdoa dengan khidmat secara mandiri sebelum dan sesudah melakukan aktivitas pembelajaran.',
        '1.1.2 Partisipasi Ibadah: Siswa secara aktif mengikuti kegiatan keagamaan atau ibadah bersama yang diselenggarakan sekolah.',
        '1.2.1 Kejujuran Akademis: Siswa menunjukkan perilaku tidak menyontek pekerjaan teman saat ujian/tugas mandiri.',
        '1.2.2 Tanggung Jawab & Maaf: Siswa berani mengakui kesalahan secara kesatria dan segera meminta maaf apabila melakukan tindakan yang merugikan teman.',
        '1.3.1 Penghormatan & Sopan Santun: Siswa mengucapkan salam dan menggunakan bahasa yang santun saat berbicara kepada guru, staf sekolah, maupun teman sebaya.',
        '1.3.2 Toleransi Beragama: Siswa menghargai teman yang sedang menjalankan ibadah dan tidak mengganggu atau mengejek perbedaan tata cara ibadah agama lain.',
        '1.4.1 Pemeliharaan Alam: Siswa menjaga merawat tanaman/hewan di sekitar sebagai wujud syukur atas ciptaan Tuhan.'
      ],
    ),
    CharacterDimension(
      id: 'citizenship',
      name: 'Kewargaan',
      icon: 'public',
      indicators: [
        '2.1.1 Ketaatan Regulasi Kelas: Siswa menaati tata tertib kelas dan kesepakatan bersama secara konsisten.',
        '2.1.2 Penghormatan Otoritas: Siswa mendengarkan dan menghargai arahan dari kepala sekolah, guru, atau ketua kelas yang bertugas.',
        '2.2.1 Kepedulian Lingkungan: Siswa menjaga kebersihan lingkungan sekolah, seperti membuang sampah pada tempatnya tanpa harus ditegur.',
        '2.2.2 Kontribusi Komunitas: Siswa aktif berpartisipasi dalam kegiatan gotong royong, piket kelas, atau aksi sosial di sekolah.',
        '2.3.1 Antre dan Berbagi Hak: Siswa menunjukkan budaya antre secara tertib saat di kantin/perpustakaan dan tidak menyerobot hak orang lain.',
        '2.3.2 Menghargai Keragaman: Siswa berteman dan bekerja sama dengan semua siswa tanpa membedakan latar belakang suku, ras, gender, atau kondisi fisik.',
        '2.4.1 Dialog Konstruktif: Siswa menggunakan kalimat diskusi yang damai untuk menyelesaikan perselisihan antarteman di sekolah.',
        '2.4.2 Penerimaan Suara Terbanyak: Siswa menerima dan melaksanakan keputusan bersama atau hasil pemungutan suara di kelas dengan berlapang dada.'
      ],
    ),
    CharacterDimension(
      id: 'critical_thinking',
      name: 'Penalaran Kritis',
      icon: 'psychology',
      indicators: [
        '3.1 Menganalisis argumen: Siswa mampu mengidentifikasi alasan atau bukti dari argumen.',
        '3.2.1 Mempertimbangkan kredibilitas sumber: Siswa dapat membedakan antara fakta (hal nyata) dan opini (pendapat orang) dalam teks sederhana.',
        '3.3.1 menyimpulkan berdasarkan data: Siswa mampu mengambil kesimpulan yang logis berdasarkan informasi atau data grafik/gambar yang tersedia.',
        '3.4.1 Mengidentifikasi asumsi: Siswa mampu menjelaskan alasan suatu peristiwa atau fenomena bisa terjadi.',
        '3.5.1 Menentukan tindakan: Siswa mampu mengusulkan solusi atau langkah-langkah alternatif untuk mengatasi suatu masalah.'
      ],
    ),
    CharacterDimension(
      id: 'creativity',
      name: 'Kreativitas',
      icon: 'brush',
      indicators: [
        '4.1.1 Menghasilkan banyak ide: Siswa mampu menyebutkan atau menuliskan gagasan/solusi yang berbeda terhadap masalah.',
        '4.2.1 Menggunakan berbagai pendekatan: Siswa mampu menggunakan beberapa cara dalam menyelesaikan masalah.',
        '4.3.1 Membuat kombinasi baru: Siswa mampu menciptakan karya/kalimat/penyelesaian masalah.',
        '4.4.1 Mengembangkan ide: Siswa mampu mengembangkan ide.'
      ],
    ),
    CharacterDimension(
      id: 'collaboration',
      name: 'Kolaborasi',
      icon: 'groups',
      indicators: [
        '5.1.1 Keterbukaan Menerima Perbedaan: Siswa mau menerima dan menghargai masukan, ide, atau karakteristik teman kelompok yang berbeda kemampuan atau latar belakang.',
        '5.1.2 Berbagi Sumber Daya: Siswa mampu berbagi untuk keberhasilan tugas kelompok.',
        '5.2.1 Pembagian & Pelaksanaan Peran: Siswa menerima peran yang disepakati dan menyelesaikan tugas individunya tepat waktu.',
        '5.2.2 Orientasi Keberhasilan Bersama: Siswa menunjukkan kepedulian terhadap kemajuan teman satu timnya dan menawarkan bantuan jika ada anggota yang kesulitan.',
        '5.3.1 Kontrol Emosi Kelompok: Siswa mampu mengendalikan rasa kecewa atau marah ketika ide individunya tidak terpilih oleh kelompok.',
        '5.3.2 Kompromi Non-Agresif: Siswa menggunakan kalimat diskusi yang tenang untuk mengatasi perbedaan pendapat saat kerja kelompok.',
        '5.4.1 Konsensus Kelompok: Siswa aktif berpartisipasi dalam musyawarah untuk menentukan keputusan akhir kelompok, bukan memaksakan kehendak sendiri.',
        '5.4.2 Akseptasi Hasil Diskusi: Siswa menjalankan kesepakatan kelompok dengan tanggung jawab penuh, meskipun keputusan tersebut berbeda dari ide awalnya.'
      ],
    ),
    CharacterDimension(
      id: 'independence',
      name: 'Kemandirian',
      icon: 'person_pin',
      indicators: [
        '6.1.1 Memulai tugas tanpa disuruh: Siswa mampu mengerjakan tugas sekolah atau merapikan peralatan belajarnya sendiri tanpa harus menunggu perintah dari guru atau orang tua.',
        '6.2.1 Yakin pada kemampuan diri: Siswa merasa yakin dengan hasil pekerjaannya sendiri saat ujian.',
        '6.3.1 Menyelesaikan tugas hingga selesai: Siswa fokus menyelesaikan tugasnya tepat waktu.',
        '6.4.1 Mengatur waktu belajar: Siswa mampu membagi waktu dalam belajar.',
        '6.5.1 Tidak bergantung pada bantuan fisik orang lain: Siswa berusaha mengerjakan tugas secara mandiri.'
      ],
    ),
    CharacterDimension(
      id: 'health',
      name: 'Kesehatan',
      icon: 'favorite',
      indicators: [
        '7.1.1 Membiasakan Pola Hidup Bersih: Siswa menunjukkan pola hidup bersih.',
        '7.1.2 Menjaga Kesehatan & Nutrisi Tubuh: Siswa memilih untuk mengonsumsi makanan/minuman yang sehat dan bergizi (seperti membawa bekal air putih/buah) daripada jajan sembarangan.',
        '7.2.1 Mengenali dan Mengelola Emosi Diri: Siswa mampu mengenali dan mengelola emosi.',
        '7.2.2 Membangun Resiliensi (Ketangguhan): Siswa pantang menyerah dalam menghadapi kegagalan atau kesulitan dalam tugas pelajaran.',
        '7.3.1 Menjaga Kebersihan Sanitasi Bersama: Siswa mampu membersihkan kelas bersama.'
      ],
    ),
    CharacterDimension(
      id: 'communication',
      name: 'Komunikasi',
      icon: 'record_voice_over',
      indicators: [
        '8.1.1 Artikulasi & Struktur Kognitif: Siswa mampu menyampaikan ide, jawaban, atau simpulan pelajaran dengan struktur kalimat yang jelas dan logis.',
        '8.1.2 Literasi Bahasa Tertulis: Siswa mampu menuangkan gagasan atau ringkasan materi ke dalam bentuk teks tertulis yang runtut sesuai kaidah dasar bahasa.',
        '8.2.1 Sinkronisasi Isyarat Tubuh: Siswa menunjukkan ekspresi wajah, kontak mata, dan gerakan tubuh yang mendukung pesan lisan.',
        '8.2.2 Kontrol Impuls Bebas Gangguan: Siswa mampu menahan diri untuk tidak menyela atau memotong pembicaraan saat guru atau temannya sedang berbicara.',
        '8.3.1 Menyimak Aktif & Empati Psikologis: Siswa memberikan respons balik yang relevan (seperti mengangguk atau bertanya) yang menandakan pemahaman emosi lawan bicara.',
        '8.3.2 Asertivitas Sehat: Siswa mampu menyatakan penolakan atau ketidaksetujuan secara jujur dan sopan tanpa menjadi agresif (marah) ataupun pasif (takut).',
        '8.4.1 Resolusi Konflik Verbal: Siswa menggunakan negosiasi kalimat untuk mengatasi perbedaan pendapat saat kerja kelompok tanpa memicu pertengkaran.',
        '8.4.2 Partisipasi & Kontribusi Kelompok: Siswa aktif mengajukan usulan, membagi tugas, dan merespons masukan dari teman satu timnya secara seimbang.'
      ],
    ),
  ];
}

enum AssessmentScale {
  MB('Mulai Berkembang'),
  SB('Sudah Berkembang'),
  BSH('Berkembang Sesuai Harapan'),
  SAB('Sangat Berkembang');

  final String description;
  const AssessmentScale(this.description);
}
