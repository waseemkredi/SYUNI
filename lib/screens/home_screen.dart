import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/student_profile.dart';
import '../routes/app_routes.dart';
import '../widgets/exam_card.dart';

class HomeScreen extends StatelessWidget {
  final StudentProfile profile;

  const HomeScreen({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    final exams = MockData.upcomingExams();
    final nearestExam = exams.isNotEmpty ? exams.first : null;

    return Scaffold(
      backgroundColor: const Color(0xFFF3FAFF),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'لوحة الامتحانات',
          style: TextStyle(color: Color(0xFF184A66), fontWeight: FontWeight.bold),
        ),
      ),
      // Simple bottom navigation to the core student flows.
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: const Color(0xFF2E92D1),
        unselectedItemColor: const Color(0xFF88A1B5),
        onTap: (index) {
          if (index == 1) {
            Navigator.pushNamed(context, AppRoutes.examsList);
          } else if (index == 2) {
            Navigator.pushNamed(
              context,
              AppRoutes.settings,
              arguments: profile,
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.event_note_rounded), label: 'الامتحانات'),
          BottomNavigationBarItem(icon: Icon(Icons.settings_rounded), label: 'الإعدادات'),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
        children: [
          _GreetingCard(profile: profile),
          const SizedBox(height: 16),
          if (nearestExam != null) _NearestExamCard(subject: nearestExam.subject, daysLeft: nearestExam.dateTime.difference(DateTime.now()).inDays + 1) else const _EmptyState(),
          const SizedBox(height: 16),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'الامتحانات القادمة',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF163A53)),
                ),
              ),
              TextButton.icon(
                onPressed: () => Navigator.pushNamed(context, AppRoutes.notifications),
                icon: const Icon(Icons.notifications_none_rounded),
                label: const Text('الإشعارات'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...exams.take(3).map((exam) => ExamCard(
                exam: exam,
                onTap: () => Navigator.pushNamed(context, AppRoutes.examDetail, arguments: exam),
              )),
        ],
      ),
    );
  }
}

class _GreetingCard extends StatelessWidget {
  final StudentProfile profile;

  const _GreetingCard({required this.profile});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [Color(0xFFDEF4FF), Color(0xFFCFEFFF)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'مرحباً 👋',
            style: TextStyle(color: Color(0xFF164B69), fontWeight: FontWeight.w800, fontSize: 22),
          ),
          const SizedBox(height: 6),
          Text(
            '${profile.major} • ${profile.academicYear}',
            style: const TextStyle(color: Color(0xFF2E607D), fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _NearestExamCard extends StatelessWidget {
  final String subject;
  final int daysLeft;

  const _NearestExamCard({required this.subject, required this.daysLeft});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('أقرب امتحان', style: TextStyle(color: Color(0xFF55788F), fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  Text(subject, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: Color(0xFF15384D))),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: const LinearGradient(colors: [Color(0xFF74D6FF), Color(0xFF4EAFF0)]),
              ),
              child: Text('D-$daysLeft', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: const Column(
        children: [
          Icon(Icons.inbox_rounded, color: Color(0xFF9DB7C9), size: 34),
          SizedBox(height: 10),
          Text('لا توجد امتحانات حالياً', style: TextStyle(color: Color(0xFF618093), fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
