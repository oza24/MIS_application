import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../models/user.dart';
import '../models/badge.dart';
import '../models/subject.dart';
import '../models/notification_item.dart';
import '../models/event.dart';
import '../models/leaderboard_entry.dart';
import '../models/task_item.dart';

class MockDataService {
  static AppUser? _currentUser;

  static AppUser get currentUser => _currentUser ?? getMockStudents().first;

  static void setCurrentUser(AppUser user) {
    _currentUser = user;
  }

  // ─── STUDENTS ──────────────────────────────────
  static List<AppUser> getMockStudents() {
    return [
      AppUser(id: 's1', name: 'Arjun Sharma', email: 'arjun@campus.edu', role: UserRole.student, totalScore: 920, rank: 1, attendancePercent: 92, marksPercent: 88, activitiesPercent: 95, currentStreak: 45, department: 'Computer Science', className: 'CS-A'),
      AppUser(id: 's2', name: 'Priya Patel', email: 'priya@campus.edu', role: UserRole.student, totalScore: 885, rank: 2, attendancePercent: 88, marksPercent: 90, activitiesPercent: 82, currentStreak: 32, department: 'Computer Science', className: 'CS-A'),
      AppUser(id: 's3', name: 'Rahul Verma', email: 'rahul@campus.edu', role: UserRole.student, totalScore: 860, rank: 3, attendancePercent: 85, marksPercent: 86, activitiesPercent: 88, currentStreak: 21, department: 'Computer Science', className: 'CS-B'),
      AppUser(id: 's4', name: 'Sneha Gupta', email: 'sneha@campus.edu', role: UserRole.student, totalScore: 840, rank: 4, attendancePercent: 90, marksPercent: 82, activitiesPercent: 78, currentStreak: 15, department: 'IT', className: 'IT-A'),
      AppUser(id: 's5', name: 'Vikram Singh', email: 'vikram@campus.edu', role: UserRole.student, totalScore: 810, rank: 5, attendancePercent: 78, marksPercent: 84, activitiesPercent: 80, currentStreak: 12, department: 'Computer Science', className: 'CS-A'),
      AppUser(id: 's6', name: 'Ananya Reddy', email: 'ananya@campus.edu', role: UserRole.student, totalScore: 790, rank: 6, attendancePercent: 82, marksPercent: 76, activitiesPercent: 85, currentStreak: 8, department: 'IT', className: 'IT-A'),
      AppUser(id: 's7', name: 'Karthik Nair', email: 'karthik@campus.edu', role: UserRole.student, totalScore: 750, rank: 7, attendancePercent: 72, marksPercent: 80, activitiesPercent: 70, currentStreak: 5, department: 'ECE', className: 'ECE-A'),
      AppUser(id: 's8', name: 'Meera Joshi', email: 'meera@campus.edu', role: UserRole.student, totalScore: 720, rank: 8, attendancePercent: 68, marksPercent: 78, activitiesPercent: 72, currentStreak: 3, department: 'Computer Science', className: 'CS-B'),
      AppUser(id: 's9', name: 'Aditya Kumar', email: 'aditya@campus.edu', role: UserRole.student, totalScore: 700, rank: 9, attendancePercent: 65, marksPercent: 75, activitiesPercent: 68, currentStreak: 2, department: 'ECE', className: 'ECE-A'),
      AppUser(id: 's10', name: 'Divya Shah', email: 'divya@campus.edu', role: UserRole.student, totalScore: 680, rank: 10, attendancePercent: 60, marksPercent: 72, activitiesPercent: 65, currentStreak: 1, department: 'IT', className: 'IT-B'),
    ];
  }

  static List<AppUser> getMockFacultyUsers() {
    return [
      AppUser(id: 'f1', name: 'Dr. Rajesh Kumar', email: 'rajesh@campus.edu', role: UserRole.faculty, department: 'Computer Science', totalScore: 850, attendancePercent: 96),
      AppUser(id: 'f2', name: 'Prof. Sunita Rao', email: 'sunita@campus.edu', role: UserRole.faculty, department: 'IT', totalScore: 780, attendancePercent: 92),
      AppUser(id: 'f3', name: 'Dr. Amit Trivedi', email: 'amit@campus.edu', role: UserRole.faculty, department: 'ECE', totalScore: 810, attendancePercent: 94),
      AppUser(id: 'f4', name: 'Ms. Pooja Sharma', email: 'pooja@campus.edu', role: UserRole.faculty, department: 'Mathematics', totalScore: 720, attendancePercent: 90),
    ];
  }

  static List<AppUser> getMockStaffUsers() {
    return [
      AppUser(id: 'st1', name: 'Ramesh Prasad', email: 'ramesh@campus.edu', role: UserRole.staff, department: 'Maintenance', totalScore: 720),
      AppUser(id: 'st2', name: 'Suman Lata', email: 'suman@campus.edu', role: UserRole.staff, department: 'Library', totalScore: 680),
      AppUser(id: 'st3', name: 'Kishore Kumar', email: 'kishore@campus.edu', role: UserRole.staff, department: 'IT Support', totalScore: 750),
      AppUser(id: 'st4', name: 'Geeta Devi', email: 'geeta@campus.edu', role: UserRole.staff, department: 'Administration', totalScore: 640),
    ];
  }

  static List<AppUser> getAllMappedUsers() {
    return [
      ...getMockStudents(),
      ...getMockFacultyUsers(),
      ...getMockStaffUsers(),
    ];
  }

  // ─── SUBJECTS ──────────────────────────────────
  static List<Subject> getMockSubjects() {
    return [
      Subject(name: 'Data Structures', attendance: 68, marks: 72, totalClasses: 50, attendedClasses: 34),
      Subject(name: 'DBMS', attendance: 82, marks: 85, totalClasses: 45, attendedClasses: 37),
      Subject(name: 'Operating Systems', attendance: 91, marks: 78, totalClasses: 40, attendedClasses: 36),
      Subject(name: 'Computer Networks', attendance: 74, marks: 80, totalClasses: 48, attendedClasses: 36),
      Subject(name: 'Web Development', attendance: 88, marks: 92, totalClasses: 42, attendedClasses: 37),
      Subject(name: 'Mathematics III', attendance: 55, marks: 65, totalClasses: 50, attendedClasses: 28),
    ];
  }

  static List<Subject> getLowAttendanceSubjects() {
    return getMockSubjects().where((s) => s.isLowAttendance).toList();
  }

  // ─── BADGES ────────────────────────────────────
  static List<AppBadge> getMockBadges() {
    return [
      // Attendance badges
      AppBadge(id: 'b1', name: 'Present Star', category: 'Attendance', level: 'Bronze', description: 'Maintained 75% attendance', criteria: '75% attendance in all subjects', isUnlocked: true, icon: Icons.check_circle, progress: 1.0),
      AppBadge(id: 'b2', name: 'Regular Learner', category: 'Attendance', level: 'Silver', description: 'Maintained 85% attendance', criteria: '85% attendance in all subjects', isUnlocked: true, icon: Icons.verified, progress: 1.0),
      AppBadge(id: 'b3', name: 'Attendance Champion', category: 'Attendance', level: 'Gold', description: 'Maintained 95% attendance', criteria: '95% attendance in all subjects', isUnlocked: false, icon: Icons.emoji_events, progress: 0.7),
      AppBadge(id: 'b4', name: 'Perfect Presence', category: 'Attendance', level: 'Diamond', description: '100% attendance for a month', criteria: 'No absences in 30 days', isUnlocked: false, icon: Icons.diamond, progress: 0.4),
      // Marks badges
      AppBadge(id: 'b5', name: 'Scholar', category: 'Marks', level: 'Bronze', description: 'Scored 70%+ in all subjects', criteria: '70% marks in all subjects', isUnlocked: true, icon: Icons.school, progress: 1.0),
      AppBadge(id: 'b6', name: 'Academic Star', category: 'Marks', level: 'Silver', description: 'Scored 80%+ in all subjects', criteria: '80% marks in all subjects', isUnlocked: true, icon: Icons.star, progress: 1.0),
      AppBadge(id: 'b7', name: 'Topper', category: 'Marks', level: 'Gold', description: 'Scored 90%+ in all subjects', criteria: '90% marks in all subjects', isUnlocked: false, icon: Icons.workspace_premium, progress: 0.6),
      AppBadge(id: 'b8', name: 'Genius', category: 'Marks', level: 'Platinum', description: 'Class topper for 2 semesters', criteria: 'Top rank in last 2 semesters', isUnlocked: false, icon: Icons.psychology, progress: 0.3),
      // Activities badges
      AppBadge(id: 'b9', name: 'Participant', category: 'Activities', level: 'Bronze', description: 'Participated in 3 events', criteria: 'Join 3 events', isUnlocked: true, icon: Icons.groups, progress: 1.0),
      AppBadge(id: 'b10', name: 'Active Member', category: 'Activities', level: 'Silver', description: 'Participated in 5 events', criteria: 'Join 5 events', isUnlocked: false, icon: Icons.bolt, progress: 0.8),
      AppBadge(id: 'b11', name: 'Event Hero', category: 'Activities', level: 'Gold', description: 'Won 2 hackathons', criteria: 'Win 2 hackathon events', isUnlocked: false, icon: Icons.emoji_events, progress: 0.5),
      // Consistency badges
      AppBadge(id: 'b12', name: 'Streak Starter', category: 'Consistency', level: 'Bronze', description: 'Maintained 7-day streak', criteria: '7 consecutive active days', isUnlocked: true, icon: Icons.local_fire_department, progress: 1.0),
      AppBadge(id: 'b13', name: 'Consistent Learner', category: 'Consistency', level: 'Silver', description: 'Maintained 15-day streak', criteria: '15 consecutive active days', isUnlocked: true, icon: Icons.trending_up, progress: 1.0),
      AppBadge(id: 'b14', name: 'Unstoppable', category: 'Consistency', level: 'Gold', description: 'Maintained 30-day streak', criteria: '30 consecutive active days', isUnlocked: false, icon: Icons.rocket_launch, progress: 0.75),
    ];
  }

  static List<AppBadge> getUnlockedBadges() {
    return getMockBadges().where((b) => b.isUnlocked).toList();
  }

  // ─── EVENTS ────────────────────────────────────
  static List<Event> getMockEvents() {
    return [
      Event(id: 'e1', title: 'AI Hackathon 2026', description: 'Build an AI-powered solution in 24 hours. Teams of 2-4.', date: '12 April', level: 'Gold', isFeatured: true, category: 'Hackathon', participants: 128, isJoined: true),
      Event(id: 'e2', title: 'Web Dev Bootcamp', description: 'Intensive 3-day bootcamp on modern web technologies.', date: '20 April', level: 'Silver', category: 'Workshop', participants: 85, isJoined: false),
      Event(id: 'e3', title: 'Code Sprint', description: 'Competitive programming contest. Solve problems in 3 hours.', date: '5 May', level: 'Gold', isFeatured: true, category: 'Competition', participants: 200),
      Event(id: 'e4', title: 'ML Workshop', description: 'Hands-on workshop on machine learning fundamentals.', date: '15 May', level: 'Bronze', category: 'Workshop', participants: 60),
      Event(id: 'e5', title: 'Tech Talk Series', description: 'Industry experts share insights on latest tech trends.', date: '25 May', level: 'Bronze', category: 'Seminar', participants: 150),
      Event(id: 'e6', title: 'Cybersecurity CTF', description: 'Capture the flag competition for security enthusiasts.', date: '8 June', level: 'Diamond', isFeatured: true, category: 'Hackathon', participants: 75),
    ];
  }

  // ─── LEADERBOARD ───────────────────────────────
  static List<LeaderboardEntry> getMockLeaderboard() {
    final students = getMockStudents();
    return students.map((s) => LeaderboardEntry(
      id: s.id,
      name: s.name,
      rank: s.rank,
      score: s.totalScore,
      badgeLevel: s.streakLevel,
      className: s.className,
      attendancePercent: s.attendancePercent,
      marksPercent: s.marksPercent,
      activitiesPercent: s.activitiesPercent,
    )).toList();
  }

  static List<ClassLeaderboardEntry> getMockClassLeaderboard() {
    return [
      ClassLeaderboardEntry(className: 'CS-A', rank: 1, avgPerformance: 88.5, totalBadgePoints: 4200, studentCount: 60),
      ClassLeaderboardEntry(className: 'IT-A', rank: 2, avgPerformance: 85.2, totalBadgePoints: 3800, studentCount: 55),
      ClassLeaderboardEntry(className: 'CS-B', rank: 3, avgPerformance: 82.7, totalBadgePoints: 3500, studentCount: 58),
      ClassLeaderboardEntry(className: 'ECE-A', rank: 4, avgPerformance: 80.1, totalBadgePoints: 3200, studentCount: 50),
      ClassLeaderboardEntry(className: 'IT-B', rank: 5, avgPerformance: 78.8, totalBadgePoints: 2900, studentCount: 52),
    ];
  }

  // ─── NOTIFICATIONS ─────────────────────────────
  static List<NotificationItem> getMockNotifications() {
    final now = DateTime.now();
    return [
      NotificationItem(id: 'n1', title: 'Badge Unlocked! 🏅', message: 'You earned the "Consistent Learner" badge!', type: NotificationType.badgeUnlocked, timestamp: now.subtract(const Duration(minutes: 30))),
      NotificationItem(id: 'n2', title: 'Rank Update 📊', message: 'You moved up to Rank #5!', type: NotificationType.rankUpdate, timestamp: now.subtract(const Duration(hours: 2))),
      NotificationItem(id: 'n3', title: '⚠️ Low Attendance Alert', message: 'You have only 68% attendance in Data Structures. Attend next 3 classes to reach 75%.', type: NotificationType.attendanceAlert, timestamp: now.subtract(const Duration(hours: 5))),
      NotificationItem(id: 'n4', title: 'AI Hackathon Reminder 🎯', message: 'AI Hackathon 2026 starts on 12 April. Get your team ready!', type: NotificationType.eventReminder, timestamp: now.subtract(const Duration(hours: 8))),
      NotificationItem(id: 'n5', title: '🔥 Streak Milestone!', message: 'Amazing! You\'ve hit a 45-day streak! Gold level achieved!', type: NotificationType.streakMilestone, timestamp: now.subtract(const Duration(days: 1))),
      NotificationItem(id: 'n6', title: '⚠️ Low Attendance Alert', message: 'You have only 55% attendance in Mathematics III. This is critical!', type: NotificationType.attendanceAlert, timestamp: now.subtract(const Duration(days: 1))),
      NotificationItem(id: 'n7', title: 'New Event Available 🎉', message: 'Code Sprint competition is now open for registration!', type: NotificationType.eventReminder, timestamp: now.subtract(const Duration(days: 2))),
    ];
  }

  // ─── TASKS (Staff) ─────────────────────────────
  static List<TaskItem> getMockTasks() {
    final now = DateTime.now();
    return [
      TaskItem(id: 't1', title: 'Lab Equipment Maintenance', description: 'Monthly maintenance of computer lab equipment', status: TaskStatus.inProgress, dueDate: now.add(const Duration(days: 2)), priority: 'High', assignedTo: 'Lab'),
      TaskItem(id: 't2', title: 'Library Book Audit', description: 'Annual audit of library book inventory', status: TaskStatus.pending, dueDate: now.add(const Duration(days: 5)), priority: 'Medium', assignedTo: 'Library'),
      TaskItem(id: 't3', title: 'Campus Cleaning', description: 'Deep cleaning of all academic blocks', status: TaskStatus.completed, dueDate: now.subtract(const Duration(days: 1)), priority: 'High', assignedTo: 'Maintenance'),
      TaskItem(id: 't4', title: 'Network Setup', description: 'Setup WiFi in new academic block', status: TaskStatus.inProgress, dueDate: now.add(const Duration(days: 3)), priority: 'High', assignedTo: 'IT'),
      TaskItem(id: 't5', title: 'Office Supply Order', description: 'Order stationery and supplies for next month', status: TaskStatus.pending, dueDate: now.add(const Duration(days: 7)), priority: 'Low', assignedTo: 'Admin'),
      TaskItem(id: 't6', title: 'Security Camera Check', description: 'Monthly inspection of all CCTV cameras', status: TaskStatus.overdue, dueDate: now.subtract(const Duration(days: 2)), priority: 'High', assignedTo: 'Security'),
    ];
  }

  // ─── ATTENDANCE TREND DATA ─────────────────────
  static List<double> getAttendanceTrend() {
    return [72, 75, 70, 78, 80, 76, 82, 85, 83, 88, 85, 87];
  }

  static List<double> getMarksTrend() {
    return [65, 70, 68, 72, 75, 78, 74, 80, 82, 85, 83, 88];
  }

  static List<String> getTrendLabels() {
    return ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
  }

  // ─── FACULTY DATA ──────────────────────────────
  static List<AppBadge> getFacultyBadges() {
    return [
      AppBadge(id: 'fb1', name: 'Punctual', category: 'Attendance', level: 'Bronze', description: '90%+ lecture attendance', criteria: '90% lectures conducted', isUnlocked: true, icon: Icons.access_time, progress: 1.0),
      AppBadge(id: 'fb2', name: 'Dedicated', category: 'Attendance', level: 'Silver', description: '95%+ lecture attendance', criteria: '95% lectures conducted', isUnlocked: true, icon: Icons.verified, progress: 1.0),
      AppBadge(id: 'fb3', name: 'Perfect Record', category: 'Attendance', level: 'Gold', description: '100% lecture attendance', criteria: '100% lectures conducted', isUnlocked: false, icon: Icons.emoji_events, progress: 0.85),
      AppBadge(id: 'fb4', name: 'Top Performer', category: 'Performance', level: 'Diamond', description: 'Students avg 85%+', criteria: 'Students avg score above 85%', isUnlocked: false, icon: Icons.diamond, progress: 0.6),
      AppBadge(id: 'fb5', name: 'Beloved Teacher', category: 'Feedback', level: 'Platinum', description: '4.5+ student rating', criteria: 'Rating above 4.5/5', isUnlocked: false, icon: Icons.favorite, progress: 0.5),
    ];
  }

  // ─── STAFF BADGES ──────────────────────────────
  static List<AppBadge> getStaffBadges() {
    return [
      AppBadge(id: 'sb1', name: 'Task Doer', category: 'Tasks', level: 'Bronze', description: 'Completed 10 tasks', criteria: 'Complete 10 tasks', isUnlocked: true, icon: Icons.task_alt, progress: 1.0),
      AppBadge(id: 'sb2', name: 'On-Time', category: 'Punctuality', level: 'Silver', description: 'All tasks on time', criteria: 'No overdue tasks in a month', isUnlocked: true, icon: Icons.timer, progress: 1.0),
      AppBadge(id: 'sb3', name: 'Efficient', category: 'Efficiency', level: 'Gold', description: '95%+ efficiency score', criteria: '95% efficiency rating', isUnlocked: false, icon: Icons.speed, progress: 0.7),
      AppBadge(id: 'sb4', name: 'Zero Pending', category: 'Tasks', level: 'Diamond', description: 'No pending tasks', criteria: 'Clear all pending tasks', isUnlocked: false, icon: Icons.check_circle, progress: 0.5),
      AppBadge(id: 'sb5', name: 'Best Staff', category: 'Overall', level: 'Platinum', description: 'Staff of the month', criteria: 'Top staff ranking', isUnlocked: false, icon: Icons.workspace_premium, progress: 0.3),
    ];
  }
}
