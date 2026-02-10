import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/exam.dart';
import '../routes/app_routes.dart';
import '../widgets/exam_card.dart';
import '../widgets/info_dropdown.dart';

class ExamsListScreen extends StatefulWidget {
  const ExamsListScreen({super.key});

  @override
  State<ExamsListScreen> createState() => _ExamsListScreenState();
}

class _ExamsListScreenState extends State<ExamsListScreen> {
  final List<Exam> _allExams = MockData.upcomingExams();
  final TextEditingController _searchController = TextEditingController();

  String? _selectedFaculty;
  String? _selectedYear;
  String? _selectedSemester;

  List<String> get faculties => ['الكل', ...{..._allExams.map((e) => e.faculty)}];
  List<String> get years => ['الكل', ...{..._allExams.map((e) => e.year)}];
  List<String> get semesters => ['الكل', ...{..._allExams.map((e) => e.semester)}];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Exam> get _filteredExams {
    final query = _searchController.text.trim();

    return _allExams.where((exam) {
      final passesFaculty = _selectedFaculty == null || _selectedFaculty == 'الكل' || exam.faculty == _selectedFaculty;
      final passesYear = _selectedYear == null || _selectedYear == 'الكل' || exam.year == _selectedYear;
      final passesSemester = _selectedSemester == null || _selectedSemester == 'الكل' || exam.semester == _selectedSemester;
      final passesSearch = query.isEmpty || exam.subject.contains(query);

      return passesFaculty && passesYear && passesSemester && passesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final exams = _filteredExams;

    return Scaffold(
      appBar: AppBar(
        title: const Text('قائمة الامتحانات'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'ابحث عن مادة...',
              prefixIcon: const Icon(Icons.search_rounded),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Filters are kept explicit to make exam browsing simple.
          Row(
            children: [
              Expanded(
                child: InfoDropdown(
                  label: 'كلية',
                  hint: 'اختر',
                  value: _selectedFaculty,
                  items: faculties,
                  onChanged: (value) => setState(() => _selectedFaculty = value),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: InfoDropdown(
                  label: 'سنة',
                  hint: 'اختر',
                  value: _selectedYear,
                  items: years,
                  onChanged: (value) => setState(() => _selectedYear = value),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          InfoDropdown(
            label: 'فصل',
            hint: 'اختر',
            value: _selectedSemester,
            items: semesters,
            onChanged: (value) => setState(() => _selectedSemester = value),
          ),
          const SizedBox(height: 16),
          if (exams.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(18),
                child: Text('لا توجد نتائج مطابقة حالياً.'),
              ),
            )
          else
            ...exams.map(
              (exam) => ExamCard(
                exam: exam,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.examDetail,
                  arguments: exam,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
