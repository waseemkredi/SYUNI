import 'package:flutter/material.dart';

import 'models/exam.dart';
import 'models/student_profile.dart';
import 'routes/app_routes.dart';
import 'screens/exam_detail_screen.dart';
import 'screens/exams_list_screen.dart';
import 'screens/home_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/settings_screen.dart';
import 'services/local_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final cachedProfile = await LocalStore.loadProfile();
  runApp(StudentExamsApp(cachedProfile: cachedProfile));
}

class StudentExamsApp extends StatelessWidget {
  final StudentProfile? cachedProfile;

  const StudentExamsApp({super.key, required this.cachedProfile});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SYUNI',
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3FAFF),
      ),
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child!,
      ),
      // Named routes keep navigation predictable and scalable as screens grow.
      initialRoute: cachedProfile == null ? AppRoutes.onboarding : AppRoutes.home,
      // Route factory centralizes argument handling for each screen.
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case AppRoutes.onboarding:
            return MaterialPageRoute(builder: (_) => const OnboardingScreen());
          case AppRoutes.home:
            final profile =
                settings.arguments as StudentProfile? ??
                cachedProfile ??
                const StudentProfile(
                  faculty: 'الهندسة',
                  major: 'علوم الحاسوب',
                  academicYear: 'الثالثة',
                  semester: 'الفصل الأول',
                );
            return MaterialPageRoute(
              builder: (_) => HomeScreen(profile: profile),
            );
          case AppRoutes.examsList:
            return MaterialPageRoute(builder: (_) => const ExamsListScreen());
          case AppRoutes.examDetail:
            final exam = settings.arguments as Exam;
            return MaterialPageRoute(
              builder: (_) => ExamDetailScreen(exam: exam),
            );
          case AppRoutes.notifications:
            return MaterialPageRoute(
              builder: (_) => const NotificationsScreen(),
            );
          case AppRoutes.settings:
            final profile = settings.arguments as StudentProfile?;
            return MaterialPageRoute(
              builder: (_) => SettingsScreen(profile: profile),
            );
          default:
            return MaterialPageRoute(builder: (_) => const OnboardingScreen());
        }
      },
    );
  }
}
