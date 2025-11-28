class UserProfile {
  final String userId;
  final double driverSalaryPercent;
  final double ownerPercent;
  final double brokerPercent;
  final double factoringPercent;
  final DateTime updatedAt;

  UserProfile({
    required this.userId,
    this.driverSalaryPercent = 31.0,
    this.ownerPercent = 50.0,
    this.brokerPercent = 0.0,
    this.factoringPercent = 2.75,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'driverSalaryPercent': driverSalaryPercent,
      'ownerPercent': ownerPercent,
      'brokerPercent': brokerPercent,
      'factoringPercent': factoringPercent,
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      userId: map['userId'] ?? '',
      driverSalaryPercent: (map['driverSalaryPercent'] ?? 31.0).toDouble(),
      ownerPercent: (map['ownerPercent'] ?? 50.0).toDouble(),
      brokerPercent: (map['brokerPercent'] ?? 0.0).toDouble(),
      factoringPercent: (map['factoringPercent'] ?? 2.75).toDouble(),
      updatedAt: DateTime.parse(map['updatedAt']),
    );
  }

  UserProfile copyWith({
    String? userId,
    double? driverSalaryPercent,
    double? ownerPercent,
    double? brokerPercent,
    double? factoringPercent,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      userId: userId ?? this.userId,
      driverSalaryPercent: driverSalaryPercent ?? this.driverSalaryPercent,
      ownerPercent: ownerPercent ?? this.ownerPercent,
      brokerPercent: brokerPercent ?? this.brokerPercent,
      factoringPercent: factoringPercent ?? this.factoringPercent,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}