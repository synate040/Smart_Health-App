enum ClaimStatus { pending, processing, approved, rejected, paid }

class Claim {
  final String id;
  final String userId;
  final String claimType;
  final double amount;
  final String description;
  final DateTime submittedDate;
  final DateTime? processedDate;
  final ClaimStatus status;
  final List<String> documentPaths;
  final String? rejectionReason;
  final String? providerName;

  Claim({
    required this.id,
    required this.userId,
    required this.claimType,
    required this.amount,
    required this.description,
    required this.submittedDate,
    this.processedDate,
    required this.status,
    required this.documentPaths,
    this.rejectionReason,
    this.providerName,
  });

  Claim copyWith({
    String? id,
    String? userId,
    String? claimType,
    double? amount,
    String? description,
    DateTime? submittedDate,
    DateTime? processedDate,
    ClaimStatus? status,
    List<String>? documentPaths,
    String? rejectionReason,
    String? providerName,
  }) {
    return Claim(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      claimType: claimType ?? this.claimType,
      amount: amount ?? this.amount,
      description: description ?? this.description,
      submittedDate: submittedDate ?? this.submittedDate,
      processedDate: processedDate ?? this.processedDate,
      status: status ?? this.status,
      documentPaths: documentPaths ?? this.documentPaths,
      rejectionReason: rejectionReason ?? this.rejectionReason,
      providerName: providerName ?? this.providerName,
    );
  }

  String getStatusLabel() {
    switch (status) {
      case ClaimStatus.pending:
        return 'Pending';
      case ClaimStatus.processing:
        return 'Processing';
      case ClaimStatus.approved:
        return 'Approved';
      case ClaimStatus.rejected:
        return 'Rejected';
      case ClaimStatus.paid:
        return 'Paid';
    }
  }
}
