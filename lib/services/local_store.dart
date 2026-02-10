import '../models/student_profile.dart';

/// Placeholder local storage service.
///
/// Can be replaced with SharedPreferences/Hive later without changing UI code.
class LocalStore {
  static StudentProfile? _cachedProfile;

  static Future<void> saveProfile(StudentProfile profile) async {
    // Simulate I/O to provide a realistic async flow.
    await Future<void>.delayed(const Duration(milliseconds: 250));
    _cachedProfile = profile;
  }

  static Future<StudentProfile?> loadProfile() async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
    return _cachedProfile;
  }
}
