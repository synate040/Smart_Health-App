import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/claim.dart';
import '../models/notification.dart';
import '../services/auth_service.dart';
import '../services/claims_service.dart';

class AppState extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final ClaimsService _claimsService = ClaimsService();

  User? _currentUser;
  List<Claim> _userClaims = [];
  List<AppNotification> _notifications = [];
  bool _isLoading = false;
  String? _errorMessage;
  bool _isAuthenticated = false;

  // Getters
  User? get currentUser => _currentUser;
  List<Claim> get userClaims => _userClaims;
  List<AppNotification> get notifications => _notifications;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _isAuthenticated;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final user = await _authService.login(email, password);
      if (user != null) {
        _currentUser = user;
        _isAuthenticated = true;
        await _loadUserClaims();
        await _loadNotifications();
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Invalid email or password';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Login failed: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register(
    String email,
    String password,
    String fullName,
    String phone,
  ) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final user = await _authService.register(
        email,
        password,
        fullName,
        phone,
      );
      if (user != null) {
        _currentUser = user;
        _isAuthenticated = true;
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Email already registered';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Registration failed: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    await _authService.logout();
    _currentUser = null;
    _isAuthenticated = false;
    _userClaims = [];
    _notifications = [];
    _errorMessage = null;
    _isLoading = false;
    notifyListeners();
  }

  Future<void> _loadUserClaims() async {
    if (_currentUser == null) return;
    try {
      _userClaims = await _claimsService.getClaimsByUserId(_currentUser!.id);
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to load claims: $e';
    }
  }

  Future<void> _loadNotifications() async {
    if (_currentUser == null) return;
    try {
      _notifications = await _claimsService.getNotificationsByUserId(
        _currentUser!.id,
      );
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to load notifications: $e';
    }
  }

  Future<bool> submitClaim({
    required String claimType,
    required double amount,
    required String description,
    required List<String> documentPaths,
    required String providerName,
  }) async {
    if (_currentUser == null) {
      _errorMessage = 'User not authenticated';
      return false;
    }

    _isLoading = true;
    notifyListeners();

    try {
      final claim = await _claimsService.submitClaim(
        userId: _currentUser!.id,
        claimType: claimType,
        amount: amount,
        description: description,
        documentPaths: documentPaths,
        providerName: providerName,
      );

      _userClaims.add(claim);
      _isLoading = false;
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to submit claim: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> markNotificationAsRead(String notificationId) async {
    try {
      await _claimsService.markNotificationAsRead(notificationId);
      final index = _notifications.indexWhere(
        (notif) => notif.id == notificationId,
      );
      if (index != -1) {
        _notifications[index] = _notifications[index].copyWith(isRead: true);
        notifyListeners();
      }
    } catch (e) {
      _errorMessage = 'Failed to update notification: $e';
    }
  }

  Future<int> getUnreadNotificationsCount() async {
    if (_currentUser == null) return 0;
    try {
      return await _claimsService.getUnreadNotificationsCount(_currentUser!.id);
    } catch (e) {
      return 0;
    }
  }

  void clearErrorMessage() {
    _errorMessage = null;
    notifyListeners();
  }
}
