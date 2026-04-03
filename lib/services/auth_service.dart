import '../constants/app_constants.dart';
import '../models/user.dart';
import 'mock_data_service.dart';

class AuthService {
  static AppUser? _currentUser;
  static bool _isLoggedIn = false;

  static bool get isLoggedIn => _isLoggedIn;
  static AppUser? get currentUser => _currentUser;

  static Future<AppUser?> login(String email, String password, UserRole role) async {
    await Future.delayed(const Duration(milliseconds: 800));

    // Simulate authentication
    switch (role) {
      case UserRole.student:
        _currentUser = MockDataService.getMockStudents().first;
        break;
      case UserRole.faculty:
        _currentUser = AppUser(
          id: 'f1',
          name: 'Dr. Rajesh Kumar',
          email: 'rajesh@campus.edu',
          role: UserRole.faculty,
          department: 'Computer Science',
          totalScore: 850,
          attendancePercent: 96,
        );
        break;
      case UserRole.admin:
        _currentUser = AppUser(
          id: 'a1',
          name: 'Admin User',
          email: 'admin@campus.edu',
          role: UserRole.admin,
          department: 'Administration',
        );
        break;
      case UserRole.staff:
        _currentUser = AppUser(
          id: 'st1',
          name: 'Ramesh Prasad',
          email: 'ramesh@campus.edu',
          role: UserRole.staff,
          department: 'Maintenance',
          totalScore: 720,
        );
        break;
    }

    _isLoggedIn = true;
    MockDataService.setCurrentUser(_currentUser!);
    return _currentUser;
  }

  static Future<AppUser?> register(String name, String email, String password, UserRole role) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return login(email, password, role);
  }

  static void logout() {
    _currentUser = null;
    _isLoggedIn = false;
  }
}
