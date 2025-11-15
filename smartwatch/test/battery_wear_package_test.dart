import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:battery_wear_package/battery_wear_package.dart';

void main() {
  group('BatteryWearWidget Tests', () {
    test('BatteryWearWidget initializes with correct default values', () {
      final widget = BatteryWidget();
      expect(widget.showPercentage, true);
      expect(widget.showChargingStatus, true);
      expect(widget.batteryColor, Colors.green);
      expect(widget.size, 150.0);
    });

    test('BatteryWearWidget initializes with custom values', () {
      final widget = BatteryWidget(
        showPercentage: false,
        showChargingStatus: false,
        batteryColor: Colors.blue,
        size: 100.0,
      );
      expect(widget.showPercentage, false);
      expect(widget.showChargingStatus, false);
      expect(widget.batteryColor, Colors.blue);
      expect(widget.size, 100.0);
    });

    test('BatteryModel copyWith works correctly', () {
      final original = BatteryModel(
        level: 50,
        isCharging: false,
        status: BatteryStatus.discharging,
      );
      
      final copied = original.copyWith(
        level: 75,
        isCharging: true,
      );
      
      expect(copied.level, 75);
      expect(copied.isCharging, true);
      expect(copied.status, BatteryStatus.discharging);
    });
  });

  group('BatteryViewModel Tests', () {
    test('BatteryViewModel emits battery updates', () async {
      final viewModel = BatteryViewModel();
      var receivedUpdates = 0;
      
      final subscription = viewModel.batteryStream.listen((battery) {
        receivedUpdates++;
        expect(battery.level, isNotNull);
        expect(battery.isCharging, isNotNull);
        expect(battery.status, isNotNull);
      });
      
      
      await Future.delayed(const Duration(milliseconds: 100));
      
      expect(receivedUpdates, greaterThan(0));
      
      subscription.cancel();
      viewModel.dispose();
    });
  });
}