class TripModel {
  final String? id;
  final String userId;
  final String loadNumber;
  final String brokerName;
  final String pickup;
  final String dropoff;
  final double totalRate;
  final double fuelExpense;
  final double otherExpenses;
  final DateTime date;
  final DateTime createdAt;
  final bool isCompleted;

  TripModel({
    this.id,
    required this.userId,
    required this.loadNumber,
    required this.brokerName,
    required this.pickup,
    required this.dropoff,
    required this.totalRate,
    required this.fuelExpense,
    required this.otherExpenses,
    required this.date,
    required this.createdAt,
    this.isCompleted = false,
  });

  double get totalExpenses => fuelExpense + otherExpenses;
  double get revenueAfterExpenses => totalRate - totalExpenses;

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'loadNumber': loadNumber,
      'brokerName': brokerName,
      'pickup': pickup,
      'dropoff': dropoff,
      'totalRate': totalRate,
      'fuelExpense': fuelExpense,
      'otherExpenses': otherExpenses,
      'date': date.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'isCompleted': isCompleted,
    };
  }

  factory TripModel.fromMap(Map<String, dynamic> map, String id) {
    return TripModel(
      id: id,
      userId: map['userId'] ?? '',
      loadNumber: map['loadNumber'] ?? '',
      brokerName: map['brokerName'] ?? '',
      pickup: map['pickup'] ?? '',
      dropoff: map['dropoff'] ?? '',
      totalRate: (map['totalRate'] ?? 0).toDouble(),
      fuelExpense: (map['fuelExpense'] ?? 0).toDouble(),
      otherExpenses: (map['otherExpenses'] ?? 0).toDouble(),
      date: DateTime.parse(map['date']),
      createdAt: DateTime.parse(map['createdAt']),
      isCompleted: map['isCompleted'] ?? false,
    );
  }

  TripModel copyWith({
    String? id,
    String? userId,
    String? loadNumber,
    String? brokerName,
    String? pickup,
    String? dropoff,
    double? totalRate,
    double? fuelExpense,
    double? otherExpenses,
    DateTime? date,
    DateTime? createdAt,
    bool? isCompleted,
  }) {
    return TripModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      loadNumber: loadNumber ?? this.loadNumber,
      brokerName: brokerName ?? this.brokerName,
      pickup: pickup ?? this.pickup,
      dropoff: dropoff ?? this.dropoff,
      totalRate: totalRate ?? this.totalRate,
      fuelExpense: fuelExpense ?? this.fuelExpense,
      otherExpenses: otherExpenses ?? this.otherExpenses,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
