import 'dart:async';
import 'package:battery_plus/battery_plus.dart';
import '../models/battery_model.dart';

class BatteryViewModel {
  final StreamController<BatteryModel> _batteryController = 
      StreamController<BatteryModel>.broadcast();
  final Battery _battery = Battery();
  
  Stream<BatteryModel> get batteryStream => _batteryController.stream;
  
  BatteryModel _currentBattery = BatteryModel(
    level: 0,
    isCharging: false,
    status: BatteryStatus.unknown,
  );

  BatteryViewModel() {
    _initBatteryMonitoring();
  }

  void _initBatteryMonitoring() {
  
    _updateBatteryInfo();
    
    
    _battery.onBatteryStateChanged.listen((BatteryState state) {
      _updateBatteryInfo();
    });
    
    
    Timer.periodic(const Duration(seconds: 30), (timer) {
      _updateBatteryInfo();
    });
  }

  Future<void> _updateBatteryInfo() async {
    try {
      final batteryLevel = await _battery.batteryLevel;
      final batteryState = await _battery.batteryState;
      
      final bool isCharging = batteryState == BatteryState.charging;
      final BatteryStatus status = _convertBatteryState(batteryState);
      
      final realBattery = BatteryModel(
        level: batteryLevel,
        isCharging: isCharging,
        status: status,
      );
      
      _currentBattery = realBattery;
      _batteryController.add(realBattery);
      
    } catch (e) {
      
      _useFallbackData();
    }
  }

  BatteryStatus _convertBatteryState(BatteryState state) {
    switch (state) {
      case BatteryState.charging:
        return BatteryStatus.charging;
      case BatteryState.discharging:
        return BatteryStatus.discharging;
      case BatteryState.full:
        return BatteryStatus.full;
      default:
        return BatteryStatus.unknown;
    }
  }

  void _useFallbackData() {
  
    final fallbackBattery = BatteryModel(
      level: 85,
      isCharging: false,
      status: BatteryStatus.discharging,
    );
    
    _currentBattery = fallbackBattery;
    _batteryController.add(fallbackBattery);
  }

  Future<int> getBatteryLevel() async {
    try {
      return await _battery.batteryLevel;
    } catch (e) {
      return _currentBattery.level;
    }
  }

  Future<bool> isCharging() async {
    try {
      final state = await _battery.batteryState;
      return state == BatteryState.charging;
    } catch (e) {
      return _currentBattery.isCharging;
    }
  }

  void dispose() {
    _batteryController.close();
  }
}