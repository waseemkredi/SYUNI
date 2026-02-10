class StudentProfile {
  final String faculty;
  final String major;
  final String academicYear;
  final String semester;

  const StudentProfile({
    required this.faculty,
    required this.major,
    required this.academicYear,
    required this.semester,
  });

  Map<String, String> toMap() => {
        'faculty': faculty,
        'major': major,
        'academicYear': academicYear,
        'semester': semester,
      };

  factory StudentProfile.fromMap(Map<String, String> map) {
    return StudentProfile(
      faculty: map['faculty'] ?? '',
      major: map['major'] ?? '',
      academicYear: map['academicYear'] ?? '',
      semester: map['semester'] ?? '',
    );
  }
}
