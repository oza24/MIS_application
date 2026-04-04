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
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('Upload Marks', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface)),
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: Theme.of(context).colorScheme.onSurface),
      ),
      body: Column(
        children: [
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
                    value: _selectedExam,
                    label: 'Exam',
                    items: ['Mid-Semester', 'End-Semester', 'Quiz 1', 'Quiz 2'],
                    onChanged: (val) => setState(() => _selectedExam = val!),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _students.length,
              itemBuilder: (context, index) {
                final student = _students[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 8)],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Text(student['name'][0],
                            style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 16)),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Text(student['name'],
                            style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold, fontSize: 16)),
                      ),
                      SizedBox(
                        width: 90,
                        child: TextField(
                          controller: student['marks'],
                          style: TextStyle(color: AppTheme.primaryColor, fontSize: 16, fontWeight: FontWeight.bold),
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          decoration: InputDecoration(
                            suffixText: '/100',
                            suffixStyle: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4), fontSize: 12),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                            fillColor: Theme.of(context).scaffoldBackgroundColor,
                            filled: true,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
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
        icon: Icon(Icons.cloud_upload, color: Colors.white),
        label: Text('Submit Marks', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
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
}
