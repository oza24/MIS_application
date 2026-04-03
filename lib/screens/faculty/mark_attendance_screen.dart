import 'package:flutter/material.dart';
import '../../constants/app_theme.dart';
import '../../services/mock_data_service.dart';

class MarkAttendanceScreen extends StatefulWidget {
  const MarkAttendanceScreen({super.key});

  @override
  State<MarkAttendanceScreen> createState() => _MarkAttendanceScreenState();
}

class _MarkAttendanceScreenState extends State<MarkAttendanceScreen> {
  final students = MockDataService.getMockStudents();
  final Map<String, bool> _attendance = {};
  String _selectedSubject = 'Data Structures';
  String _selectedClass = 'CS-A';

  @override
  void initState() {
    super.initState();
    for (var s in students) {
      _attendance[s.id] = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(title: const Text('Mark Attendance')),
      body: Column(
        children: [
          // Selectors
          Container(
            padding: const EdgeInsets.all(16),
            color: AppTheme.surfaceCard,
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedSubject,
                    decoration: const InputDecoration(labelText: 'Subject', labelStyle: TextStyle(color: Colors.white54)),
                    dropdownColor: AppTheme.surfaceCard,
                    style: const TextStyle(color: Colors.white),
                    items: ['Data Structures', 'Algorithms', 'DBMS', 'OS']
                        .map((s) => DropdownMenuItem(value: s, child: Text(s, style: const TextStyle(fontSize: 13))))
                        .toList(),
                    onChanged: (val) => setState(() => _selectedSubject = val!),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedClass,
                    decoration: const InputDecoration(labelText: 'Class', labelStyle: TextStyle(color: Colors.white54)),
                    dropdownColor: AppTheme.surfaceCard,
                    style: const TextStyle(color: Colors.white),
                    items: ['CS-A', 'CS-B', 'IT-A']
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (val) => setState(() => _selectedClass = val!),
                  ),
                ),
              ],
            ),
          ),

          // Stats bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            color: AppTheme.surfaceLight.withValues(alpha: 0.3),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Present: ${_attendance.values.where((v) => v).length}',
                    style: const TextStyle(color: AppTheme.successGreen, fontWeight: FontWeight.bold)),
                Text('Absent: ${_attendance.values.where((v) => !v).length}',
                    style: const TextStyle(color: AppTheme.dangerRed, fontWeight: FontWeight.bold)),
                Text('Total: ${students.length}',
                    style: const TextStyle(color: Colors.white54)),
              ],
            ),
          ),

          // Student List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: students.length,
              itemBuilder: (context, index) {
                final student = students[index];
                final isPresent = _attendance[student.id] ?? true;
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceCard,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isPresent
                          ? AppTheme.successGreen.withValues(alpha: 0.3)
                          : AppTheme.dangerRed.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: (isPresent ? AppTheme.successGreen : AppTheme.dangerRed).withValues(alpha: 0.2),
                        child: Text(student.name[0],
                            style: TextStyle(
                              color: isPresent ? AppTheme.successGreen : AppTheme.dangerRed,
                              fontWeight: FontWeight.bold,
                            )),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(student.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                            Text(student.email, style: const TextStyle(color: Colors.white38, fontSize: 12)),
                          ],
                        ),
                      ),
                      Switch(
                        value: isPresent,
                        activeColor: AppTheme.successGreen,
                        inactiveThumbColor: AppTheme.dangerRed,
                        onChanged: (val) => setState(() => _attendance[student.id] = val),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Attendance saved for $_selectedSubject - $_selectedClass'),
              backgroundColor: AppTheme.successGreen,
            ),
          );
        },
        backgroundColor: AppTheme.successGreen,
        icon: const Icon(Icons.save),
        label: const Text('Submit', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}
