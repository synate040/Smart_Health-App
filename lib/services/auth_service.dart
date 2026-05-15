import '../models/user.dart';

class AuthService {
  static const Map<String, String> _mockUsers = {
    'test@example.com': 'password123',
    'john@example.com': 'john123',
  };

  Future<User?> login(String email, String password) async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 2));

    if (_mockUsers[email] == password) {
      return User(
        id: 'user_${email.split('@')[0]}',
        email: email,
        fullName: email == 'test@example.com' ? 'John Doe' : 'John Smith',
        phone: '+1-555-0123',
        policyNumber: 'POL-2024-001',
        memberSince: 'January 2023',
      );
    }
    return null;
  }

  Future<User?> register(
    String email,
    String password,
    String fullName,
    String phone,
  ) async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 2));

    // Check if user already exists
    if (_mockUsers.containsKey(email)) {
      return null;
    }

    return User(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      email: email,
      fullName: fullName,
      phone: phone,
      policyNumber:
          'POL-${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}',
      memberSince: 'Today',
    );
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
