class BatteryModel {
  final int level;
  final bool isCharging;
  final BatteryStatus status;

  BatteryModel({
    required this.level,
    required this.isCharging,
    required this.status,
  });

  BatteryModel copyWith({
    int? level,
    bool? isCharging,
    BatteryStatus? status,
  }) {
    return BatteryModel(
      level: level ?? this.level,
      isCharging: isCharging ?? this.isCharging,
      status: status ?? this.status,
    );
  }
}

enum BatteryStatus {
  unknown,
  discharging,
  charging,
  full,
}