import 'package:flutter/material.dart';
import '../../constants/app_theme.dart';

class UploadMarksScreen extends StatefulWidget {
  const UploadMarksScreen({super.key});

  @override
  State<UploadMarksScreen> createState() => _UploadMarksScreenState();
}

class _UploadMarksScreenState extends State<UploadMarksScreen> {
  String _selectedSubject = 'Data Structures';
  String _selectedExam = 'Mid-Semester';
  final List<Map<String, dynamic>> _students = [
    {'name': 'Arjun Sharma', 'marks': TextEditingController(text: '88')},
    {'name': 'Priya Patel', 'marks': TextEditingController(text: '92')},
    {'name': 'Rahul Verma', 'marks': TextEditingController(text: '75')},
    {'name': 'Sneha Gupta', 'marks': TextEditingController(text: '81')},
    {'name': 'Vikram Singh', 'marks': TextEditingController(text: '69')},
    {'name': 'Ananya Reddy', 'marks': TextEditingController(text: '85')},
    {'name': 'Karthik Nair', 'marks': TextEditingController(text: '78')},
    {'name': 'Meera Joshi', 'marks': TextEditingController(text: '72')},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(title: const Text('Upload Marks')),
      body: Column(
        children: [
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
                    value: _selectedExam,
                    decoration: const InputDecoration(labelText: 'Exam', labelStyle: TextStyle(color: Colors.white54)),
                    dropdownColor: AppTheme.surfaceCard,
                    style: const TextStyle(color: Colors.white),
                    items: ['Mid-Semester', 'End-Semester', 'Quiz 1', 'Quiz 2']
                        .map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(fontSize: 13))))
                        .toList(),
                    onChanged: (val) => setState(() => _selectedExam = val!),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _students.length,
              itemBuilder: (context, index) {
                final student = _students[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceCard,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.3),
                        child: Text(student['name'][0],
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(student['name'],
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                      ),
                      SizedBox(
                        width: 80,
                        child: TextField(
                          controller: student['marks'],
                          style: const TextStyle(color: Colors.white, fontSize: 16),
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          decoration: InputDecoration(
                            suffixText: '/100',
                            suffixStyle: const TextStyle(color: Colors.white38, fontSize: 12),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                          ),
                        ),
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
              content: Text('Marks uploaded for $_selectedSubject - $_selectedExam'),
              backgroundColor: AppTheme.successGreen,
            ),
          );
        },
        backgroundColor: AppTheme.primaryColor,
        icon: const Icon(Icons.cloud_upload),
        label: const Text('Submit Marks', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}
