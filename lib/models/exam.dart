class Exam {
  final String subject;
  final DateTime dateTime;
  final String faculty;
  final String year;
  final String semester;
  final String notes;

  const Exam({
    required this.subject,
    required this.dateTime,
    required this.faculty,
    required this.year,
    required this.semester,
    this.notes = '',
  });
}
