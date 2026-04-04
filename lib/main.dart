import 'package:flutter/material.dart';
import 'constants/app_theme.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/student/student_shell.dart';
import 'screens/student/notifications_screen.dart';
import 'screens/student/activities_screen.dart';
import 'screens/faculty/faculty_dashboard.dart';
import 'screens/faculty/mark_attendance_screen.dart';
import 'screens/faculty/upload_marks_screen.dart';
import 'screens/faculty/faculty_badges_screen.dart';
import 'screens/admin/admin_dashboard.dart';
import 'screens/admin/manage_users_screen.dart';
import 'screens/admin/system_analytics_screen.dart';
import 'screens/staff/staff_dashboard.dart';
import 'screens/staff/task_management_screen.dart';
import 'screens/staff/staff_badges_screen.dart';

void main() {
  runApp(const CampusQuestApp());
}

class CampusQuestApp extends StatelessWidget {
  const CampusQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CampusQuest',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      // Optional: Add darkTheme support
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light, // Default to light
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),

        // Student
        '/student': (context) => const StudentShell(),
        '/student/notifications': (context) => const NotificationsScreen(),
        '/student/activities': (context) => const ActivitiesScreen(),

        // Faculty
        '/faculty': (context) => const FacultyDashboard(),
        '/faculty/attendance': (context) => const MarkAttendanceScreen(),
        '/faculty/marks': (context) => const UploadMarksScreen(),
        '/faculty/badges': (context) => const FacultyBadgesScreen(),

        // Admin
        '/admin': (context) => const AdminDashboard(),
        '/admin/users': (context) => const ManageUsersScreen(),
        '/admin/analytics': (context) => const SystemAnalyticsScreen(),

        // Staff
        '/staff': (context) => const StaffDashboard(),
        '/staff/tasks': (context) => const TaskManagementScreen(),
        '/staff/badges': (context) => const StaffBadgesScreen(),
      },
    );
  }
}
