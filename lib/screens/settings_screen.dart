import 'package:flutter/material.dart';

import '../models/student_profile.dart';
import '../widgets/info_dropdown.dart';

class SettingsScreen extends StatefulWidget {
  final StudentProfile? profile;

  const SettingsScreen({super.key, this.profile});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late String? _faculty;
  late String? _major;
  late String? _year;
  bool _notificationsEnabled = true;

  @override
  void initState() {
    super.initState();
    _faculty = widget.profile?.faculty;
    _major = widget.profile?.major;
    _year = widget.profile?.academicYear;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _SectionTitle(text: 'البيانات الأكاديمية'),
          const SizedBox(height: 10),
          InfoDropdown(
            label: 'الكلية',
            hint: 'اختر الكلية',
            value: _faculty,
            items: const ['الهندسة', 'الطب', 'العلوم', 'الآداب', 'إدارة الأعمال'],
            onChanged: (value) => setState(() => _faculty = value),
          ),
          const SizedBox(height: 10),
          InfoDropdown(
            label: 'التخصص',
            hint: 'اختر التخصص',
            value: _major,
            items: const ['علوم الحاسوب', 'التمريض', 'الرياضيات', 'اللغة العربية', 'المحاسبة'],
            onChanged: (value) => setState(() => _major = value),
          ),
          const SizedBox(height: 10),
          InfoDropdown(
            label: 'السنة',
            hint: 'اختر السنة',
            value: _year,
            items: const ['الأولى', 'الثانية', 'الثالثة', 'الرابعة', 'الخامسة'],
            onChanged: (value) => setState(() => _year = value),
          ),
          const SizedBox(height: 20),
          const _SectionTitle(text: 'التفضيلات'),
          const SizedBox(height: 10),
          Card(
            child: SwitchListTile(
              value: _notificationsEnabled,
              onChanged: (value) => setState(() => _notificationsEnabled = value),
              secondary: const Icon(Icons.notifications_rounded, color: Color(0xFF2E92D1)),
              title: const Text('تفعيل الإشعارات'),
            ),
          ),
          const SizedBox(height: 8),
          const Card(
            child: ListTile(
              leading: Icon(Icons.language_rounded, color: Color(0xFF2E92D1)),
              title: Text('اللغة'),
              subtitle: Text('العربية (عنصر تجريبي)'),
            ),
          ),
          const SizedBox(height: 8),
          const Card(
            child: ListTile(
              leading: Icon(Icons.palette_outlined, color: Color(0xFF2E92D1)),
              title: Text('الثيم'),
              subtitle: Text('Sky Blue Soft Theme'),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFF184A66),
        fontWeight: FontWeight.w800,
        fontSize: 18,
      ),
    );
  }
}
