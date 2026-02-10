import '../models/app_notification.dart';
import '../models/exam.dart';

class MockData {
  static List<Exam> upcomingExams() {
    final now = DateTime.now();
    return [
      Exam(
        subject: 'برمجة تطبيقات الموبايل',
        dateTime: now.add(const Duration(days: 3, hours: 2)),
        faculty: 'الهندسة',
        year: 'الثالثة',
        semester: 'الفصل الأول',
        notes: 'راجع Flutter widgets + stateful lifecycle.',
      ),
      Exam(
        subject: 'هندسة البرمجيات',
        dateTime: now.add(const Duration(days: 6, hours: 1)),
        faculty: 'الهندسة',
        year: 'الثالثة',
        semester: 'الفصل الأول',
        notes: 'التركيز على UML و Software Testing.',
      ),
      Exam(
        subject: 'تحليل البيانات',
        dateTime: now.add(const Duration(days: 9, hours: 3)),
        faculty: 'العلوم',
        year: 'الرابعة',
        semester: 'الفصل الثاني',
        notes: 'إحصاء وصياغة تقارير التحليل.',
      ),
      Exam(
        subject: 'الشبكات',
        dateTime: now.add(const Duration(days: 12, hours: 4)),
        faculty: 'الهندسة',
        year: 'الثالثة',
        semester: 'الفصل الثاني',
        notes: 'نماذج OSI, TCP/IP و subnetting.',
      ),
    ]..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  static List<AppNotification> notifications() {
    final now = DateTime.now();
    return [
      AppNotification(
        title: 'اقترب موعد امتحان برمجة تطبيقات الموبايل',
        body: 'تبقى 3 أيام على الامتحان. لا تنسَ مراجعة المشاريع القصيرة.',
        createdAt: now.subtract(const Duration(hours: 1)),
      ),
      AppNotification(
        title: 'تم تحديث موعد امتحان هندسة البرمجيات',
        body: 'تم نقل الموعد إلى الساعة 10:00 صباحاً.',
        createdAt: now.subtract(const Duration(hours: 5)),
        isRead: true,
      ),
      AppNotification(
        title: 'تذكير أسبوعي',
        body: 'تفقد قائمة الامتحانات وتأكد من ترتيب أولويات المذاكرة.',
        createdAt: now.subtract(const Duration(days: 1)),
        isRead: true,
      ),
    ];
  }
}
