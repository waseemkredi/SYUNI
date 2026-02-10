import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../widgets/gradient_button.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final diff = exam.dateTime.difference(DateTime.now()).inDays + 1;
    final date = '${exam.dateTime.day}/${exam.dateTime.month}/${exam.dateTime.year}';
    final time =
        '${exam.dateTime.hour.toString().padLeft(2, '0')}:${exam.dateTime.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(title: const Text('تفاصيل الامتحان')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            exam.subject,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Color(0xFF15384D),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                colors: [Color(0xFF74D6FF), Color(0xFF4EAFF0)],
              ),
            ),
            child: Text(
              'D-$diff',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.calendar_month_rounded),
                      const SizedBox(width: 8),
                      Text('التاريخ: $date'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.access_time_rounded),
                      const SizedBox(width: 8),
                      Text('الوقت: $time'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'ملاحظات',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(exam.notes.isEmpty ? 'لا توجد ملاحظات حتى الآن.' : exam.notes),
          ),
          const SizedBox(height: 22),
          GradientButton(
            text: 'أضف تذكير',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تمت إضافة تذكير (وهمي) بنجاح.')),
              );
            },
          ),
        ],
      ),
    );
  }
}
