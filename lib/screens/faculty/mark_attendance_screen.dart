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
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('Mark Attendance', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface)),
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: Theme.of(context).colorScheme.onSurface),
      ),
      body: Column(
        children: [
          // Selectors
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 15, offset: Offset(0, 5))],
            ),
            child: Row(
              children: [
                Expanded(
                  child: _buildDropdown(
                    value: _selectedSubject,
                    label: 'Subject',
                    items: ['Data Structures', 'Algorithms', 'DBMS', 'OS'],
                    onChanged: (val) => setState(() => _selectedSubject = val!),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: _buildDropdown(
                    value: _selectedClass,
                    label: 'Class',
                    items: ['CS-A', 'CS-B', 'IT-A'],
                    onChanged: (val) => setState(() => _selectedClass = val!),
                  ),
                ),
              ],
            ),
          ),

          // Stats bar
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatText('Present', '${_attendance.values.where((v) => v).length}', AppTheme.successGreen),
                _buildStatText('Absent', '${_attendance.values.where((v) => !v).length}', AppTheme.dangerRed),
                _buildStatText('Total', '${students.length}', Theme.of(context).colorScheme.onSurface),
              ],
            ),
          ),
          SizedBox(height: 8),

          // Student List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: students.length,
              itemBuilder: (context, index) {
                final student = students[index];
                final isPresent = _attendance[student.id] ?? true;
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 8)],
                    border: Border.all(
                      color: isPresent
                          ? AppTheme.successGreen.withValues(alpha: 0.3)
                          : AppTheme.dangerRed.withValues(alpha: 0.3),
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: (isPresent ? AppTheme.successGreen : AppTheme.dangerRed).withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Text(student.name[0],
                            style: TextStyle(
                              color: isPresent ? AppTheme.successGreen : AppTheme.dangerRed,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            )),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(student.name, style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold, fontSize: 16)),
                            Text(student.email, style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5), fontSize: 13)),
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
        icon: Icon(Icons.save, color: Colors.white),
        label: Text('Submit', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
      ),
    );
  }

  Widget _buildDropdown({required String value, required String label, required List<String> items, required Function(String?) onChanged}) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.black12)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.black12)),
        filled: true,
        fillColor: Theme.of(context).scaffoldBackgroundColor,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      dropdownColor: Theme.of(context).cardColor,
      style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.w600),
      items: items.map((s) => DropdownMenuItem(value: s, child: Text(s, style: TextStyle(fontSize: 13)))).toList(),
      onChanged: onChanged,
    );
  }

  Widget _buildStatText(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 18)),
        Text(label, style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6), fontSize: 12)),
      ],
    );
  }
}
