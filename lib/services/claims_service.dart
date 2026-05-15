import '../models/claim.dart';
import '../models/notification.dart';

class ClaimsService {
  static final List<Claim> _mockClaims = [
    Claim(
      id: 'CLM001',
      userId: 'user_test',
      claimType: 'Hospital',
      amount: 5000,
      description: 'Emergency room visit and overnight stay',
      submittedDate: DateTime.now().subtract(const Duration(days: 30)),
      processedDate: DateTime.now().subtract(const Duration(days: 25)),
      status: ClaimStatus.approved,
      documentPaths: ['receipt_001.pdf', 'invoice_001.pdf'],
      providerName: 'City Medical Center',
    ),
    Claim(
      id: 'CLM002',
      userId: 'user_test',
      claimType: 'Pharmacy',
      amount: 250,
      description: 'Prescription medications',
      submittedDate: DateTime.now().subtract(const Duration(days: 15)),
      processedDate: DateTime.now().subtract(const Duration(days: 10)),
      status: ClaimStatus.paid,
      documentPaths: ['receipt_002.pdf'],
      providerName: 'CVS Pharmacy',
    ),
    Claim(
      id: 'CLM003',
      userId: 'user_test',
      claimType: 'Consultation',
      amount: 150,
      description: 'Doctor consultation',
      submittedDate: DateTime.now().subtract(const Duration(days: 5)),
      status: ClaimStatus.processing,
      documentPaths: ['invoice_003.pdf'],
      providerName: 'Dr. Smith Clinic',
    ),
    Claim(
      id: 'CLM004',
      userId: 'user_test',
      claimType: 'Dental',
      amount: 800,
      description: 'Root canal treatment',
      submittedDate: DateTime.now().subtract(const Duration(days: 20)),
      processedDate: DateTime.now().subtract(const Duration(days: 15)),
      status: ClaimStatus.rejected,
      documentPaths: ['receipt_004.pdf', 'xray_004.pdf'],
      rejectionReason: 'Pre-existing condition not covered under current plan',
      providerName: 'Bright Smile Dental',
    ),
  ];

  static final List<AppNotification> _mockNotifications = [
    AppNotification(
      id: 'NOT001',
      userId: 'user_test',
      title: 'Claim Approved',
      message: 'Your hospital claim (CLM001) has been approved for \$5000',
      type: NotificationType.claimApproved,
      createdAt: DateTime.now().subtract(const Duration(days: 25)),
      isRead: true,
      relatedClaimId: 'CLM001',
    ),
    AppNotification(
      id: 'NOT002',
      userId: 'user_test',
      title: 'Payment Processed',
      message: 'Your pharmacy claim (CLM002) payment has been processed',
      type: NotificationType.claimApproved,
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
      isRead: true,
      relatedClaimId: 'CLM002',
    ),
    AppNotification(
      id: 'NOT003',
      userId: 'user_test',
      title: 'Claim Under Review',
      message: 'Your consultation claim (CLM003) is being processed',
      type: NotificationType.claimProcessing,
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
      isRead: true,
      relatedClaimId: 'CLM003',
    ),
    AppNotification(
      id: 'NOT004',
      userId: 'user_test',
      title: 'Claim Rejected',
      message: 'Your dental claim (CLM004) has been rejected',
      type: NotificationType.claimRejected,
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
      isRead: false,
      relatedClaimId: 'CLM004',
    ),
  ];

  Future<List<Claim>> getClaimsByUserId(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _mockClaims.where((claim) => claim.userId == userId).toList();
  }

  Future<Claim?> getClaimById(String claimId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _mockClaims.firstWhere((claim) => claim.id == claimId);
    } catch (e) {
      return null;
    }
  }

  Future<Claim> submitClaim({
    required String userId,
    required String claimType,
    required double amount,
    required String description,
    required List<String> documentPaths,
    required String providerName,
  }) async {
    await Future.delayed(const Duration(seconds: 2));

    final newClaim = Claim(
      id: 'CLM${_mockClaims.length + 1}',
      userId: userId,
      claimType: claimType,
      amount: amount,
      description: description,
      submittedDate: DateTime.now(),
      status: ClaimStatus.pending,
      documentPaths: documentPaths,
      providerName: providerName,
    );

    _mockClaims.add(newClaim);
    return newClaim;
  }

  Future<List<AppNotification>> getNotificationsByUserId(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _mockNotifications.where((notif) => notif.userId == userId).toList();
  }

  Future<void> markNotificationAsRead(String notificationId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _mockNotifications.indexWhere(
      (notif) => notif.id == notificationId,
    );
    if (index != -1) {
      _mockNotifications[index] = _mockNotifications[index].copyWith(
        isRead: true,
      );
    }
  }

  Future<int> getUnreadNotificationsCount(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockNotifications
        .where((notif) => notif.userId == userId && !notif.isRead)
        .length;
  }
}
