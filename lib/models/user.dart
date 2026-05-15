class User {
  final String id;
  final String email;
  final String fullName;
  final String phone;
  final String policyNumber;
  final String memberSince;
  final String? profileImageUrl;

  User({
    required this.id,
    required this.email,
    required this.fullName,
    required this.phone,
    required this.policyNumber,
    required this.memberSince,
    this.profileImageUrl,
  });

  User copyWith({
    String? id,
    String? email,
    String? fullName,
    String? phone,
    String? policyNumber,
    String? memberSince,
    String? profileImageUrl,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      policyNumber: policyNumber ?? this.policyNumber,
      memberSince: memberSince ?? this.memberSince,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
    );
  }
}
