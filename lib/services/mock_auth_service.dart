import 'package:eco_route_planner/models/user.dart';
import 'package:eco_route_planner/models/transport_mode.dart';

class MockAuthService {
  // Mock user database
  static final List<Map<String, dynamic>> _mockUsers = [
    {
      'email': 'test@eco.com',
      'password': 'test123',
      'fullName': 'Test User',
      'username': 'testuser',
      'city': 'London',
      'preferredMode': TransportMode.cycling,
    }
  ];

  static Future<User?> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    final user = _mockUsers.firstWhere(
      (u) => u['email'] == email && u['password'] == password,
      orElse: () => {},
    );

    if (user.isEmpty) {
      throw Exception('Invalid email or password');
    }

    return User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      fullName: user['fullName'],
      username: user['username'],
      email: user['email'],
      city: user['city'],
      preferredMode: user['preferredMode'],
    );
  }

  static Future<User> register({
    required String fullName,
    required String username,
    required String email,
    required String password,
    required String city,
    required TransportMode preferredMode,
  }) async {
    // Validate inputs
    if (fullName.isEmpty ||
        username.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        city.isEmpty) {
      throw Exception('All fields are required');
    }

    if (!_isValidEmail(email)) {
      throw Exception('Invalid email format');
    }

    if (password.length < 6) {
      throw Exception('Password must be at least 6 characters');
    }

    // Check if email already exists
    final existingUser = _mockUsers.firstWhere(
      (u) => u['email'] == email,
      orElse: () => {},
    );

    if (existingUser.isNotEmpty) {
      throw Exception('Email already registered');
    }

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Add to mock database
    _mockUsers.add({
      'email': email,
      'password': password,
      'fullName': fullName,
      'username': username,
      'city': city,
      'preferredMode': preferredMode,
    });

    return User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      fullName: fullName,
      username: username,
      email: email,
      city: city,
      preferredMode: preferredMode,
    );
  }

  static Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  static bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
}
