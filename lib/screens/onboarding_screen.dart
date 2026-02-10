import 'package:flutter/material.dart';

import '../models/student_profile.dart';
import '../services/local_store.dart';
import '../widgets/gradient_button.dart';
import '../widgets/info_dropdown.dart';
import '../routes/app_routes.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _slideAnimation;
  late final Animation<double> _fadeAnimation;

  String? _faculty;
  String? _major;
  String? _academicYear;
  String? _semester;

  bool _saving = false;

  final faculties = const ['الهندسة', 'الطب', 'العلوم', 'الآداب', 'إدارة الأعمال'];
  final majors = const ['علوم الحاسوب', 'التمريض', 'الرياضيات', 'اللغة العربية', 'المحاسبة'];
  final years = const ['الأولى', 'الثانية', 'الثالثة', 'الرابعة', 'الخامسة'];
  final semesters = const ['الفصل الأول', 'الفصل الثاني', 'الصيفي'];

  bool get _canStart =>
      _faculty != null &&
      _major != null &&
      _academicYear != null &&
      _semester != null &&
      !_saving;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _handleStart() async {
    if (!_canStart) return;

    setState(() => _saving = true);

    final profile = StudentProfile(
      faculty: _faculty!,
      major: _major!,
      academicYear: _academicYear!,
      semester: _semester!,
    );

    await LocalStore.saveProfile(profile);

    if (!mounted) return;

    setState(() => _saving = false);

    Navigator.of(context).pushReplacementNamed(
      AppRoutes.home,
      arguments: profile,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF8FDFF), Color(0xFFE8F7FF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
                children: [
                  const SizedBox(height: 16),
                  Center(
                    child: Container(
                      width: 86,
                      height: 86,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF94E6FF), Color(0xFF70C6FF)],
                          begin: Alignment.topRight,
                          end: Alignment.bottomLeft,
                        ),
                      ),
                      child: const Icon(
                        Icons.school_rounded,
                        color: Colors.white,
                        size: 42,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'مرحباً بك في رفيق الجامعة',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF123D57),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'اختر بياناتك الدراسية لنُجهّز لك لوحة امتحانات مخصصة.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14.5, color: Color(0xFF5D7E95)),
                  ),
                  const SizedBox(height: 30),
                  InfoDropdown(
                    label: 'الكلية',
                    hint: 'اختر الكلية',
                    value: _faculty,
                    items: faculties,
                    onChanged: (value) => setState(() => _faculty = value),
                  ),
                  const SizedBox(height: 14),
                  InfoDropdown(
                    label: 'التخصص',
                    hint: 'اختر التخصص',
                    value: _major,
                    items: majors,
                    onChanged: (value) => setState(() => _major = value),
                  ),
                  const SizedBox(height: 14),
                  InfoDropdown(
                    label: 'السنة الأكاديمية',
                    hint: 'اختر السنة',
                    value: _academicYear,
                    items: years,
                    onChanged: (value) => setState(() => _academicYear = value),
                  ),
                  const SizedBox(height: 14),
                  InfoDropdown(
                    label: 'الفصل الدراسي',
                    hint: 'اختر الفصل',
                    value: _semester,
                    items: semesters,
                    onChanged: (value) => setState(() => _semester = value),
                  ),
                  const SizedBox(height: 24),
                  GradientButton(
                    text: _saving ? 'جاري التحضير...' : 'ابدأ',
                    onPressed: _canStart ? _handleStart : null,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'يمكنك تعديل هذه البيانات لاحقاً من الإعدادات.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF6F8EA2),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
