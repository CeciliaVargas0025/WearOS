import 'package:flutter/material.dart';
import '../models/battery_model.dart';
import 'package:battery_wear_package/viewmodels/battery_viewmodel.dart';

class BatteryWearWidget extends StatefulWidget {
  final bool showPercentage;
  final bool showChargingStatus;
  final Color batteryColor;
  final Color lowBatteryColor;
  final double size;
  final Color textColor;

  const BatteryWearWidget({
    super.key,
    this.showPercentage = true,
    this.showChargingStatus = true,
    this.batteryColor = Colors.green,
    this.lowBatteryColor = Colors.red,
    this.size = 150.0,
    this.textColor = Colors.white,
  });

  @override
  BatteryWearWidgetState createState() => BatteryWearWidgetState();
}

class BatteryWearWidgetState extends State<BatteryWearWidget> {
  final BatteryViewModel _viewModel = BatteryViewModel();
  BatteryModel _currentBattery = BatteryModel(
    level: 0,
    isCharging: false,
    status: BatteryStatus.unknown,
  );
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _viewModel.batteryStream.listen((battery) {
      if (mounted) {
        setState(() {
          _currentBattery = battery;
          _isLoading = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  Color _getBatteryColor() {
    if (_currentBattery.level <= 15) {
      return widget.lowBatteryColor;
    }
    return widget.batteryColor;
  }

  
  String _getBatteryStatusText() {
    
    if (_currentBattery.isCharging) {
      return 'Cargando';
    }
    
    
    if (_currentBattery.level == 100) {
      return 'Completa';
    }

    
    
    return 'Descargando';
  }
  

  Widget _buildBatteryIcon() {
    final batteryColor = _getBatteryColor();
    
    return Stack(
      alignment: Alignment.center,
      children: [
    
        Container(
          width: widget.size * 0.6,
          height: widget.size * 0.3,
          decoration: BoxDecoration(
            border: Border.all(
              color: batteryColor,
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(4.0),
          ),
        ),
        
        AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          width: (widget.size * 0.6 - 8) * (_currentBattery.level / 100),
          height: widget.size * 0.3 - 8,
          decoration: BoxDecoration(
            color: batteryColor,
            borderRadius: BorderRadius.circular(2.0),
          ),
        ),
        
        Positioned(
          right: -widget.size * 0.08,
          child: Container(
            width: widget.size * 0.08,
            height: widget.size * 0.1,
            decoration: BoxDecoration(
              color: batteryColor,
              borderRadius: BorderRadius.circular(1.0),
            ),
          ),
        ),
      
        if (_currentBattery.isCharging && widget.showChargingStatus)
          Icon(
            Icons.bolt,
            color: Colors.white,
            size: widget.size * 0.2,
          ),
        
        if (_isLoading)
          Container(
            width: widget.size * 0.6,
            height: widget.size * 0.3,
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(4.0),
            ),
            child: const Icon(
              Icons.refresh,
              color: Colors.white,
              size: 20,
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Batería: ${_currentBattery.level}% - ${_getBatteryStatusText()}',
              textAlign: TextAlign.center,
            ),
            duration: const Duration(seconds: 2),
          ),
        );
      },
      child: Container(
        width: widget.size,
        height: widget.size,
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildBatteryIcon(),
            if (widget.showPercentage) ...[
              const SizedBox(height: 8),
              Text(
                _isLoading ? '...' : '${_currentBattery.level}%',
                style: TextStyle(
                  fontSize: widget.size * 0.15,
                  fontWeight: FontWeight.bold,
                  color: _isLoading ? Colors.grey : _getBatteryColor(),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}