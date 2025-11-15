library;

import 'package:flutter/material.dart';
import 'package:battery_wear_package/models/battery_model.dart';
import 'package:battery_wear_package/viewmodels/battery_viewmodel.dart';

class BatteryWidget extends StatefulWidget {
  final bool showPercentage;
  final bool showChargingStatus;
  final Color batteryColor;
  final Color lowBatteryColor;
  final double size;
  final void Function(int level, bool isCharging)? onTap;

  const BatteryWidget({
    super.key,
    this.showPercentage = true,
    this.showChargingStatus = true,
    this.batteryColor = Colors.green,
    this.lowBatteryColor = Colors.red,
    this.size = 150.0,
    this.onTap,
  });

  @override
  BatteryWidgetState createState() => BatteryWidgetState();
}

class BatteryWidgetState extends State<BatteryWidget> {
  final BatteryViewModel _viewModel = BatteryViewModel();
  BatteryModel _currentBattery = BatteryModel(
    level: 0,
    isCharging: false,
    status: BatteryStatus.unknown,
  );

  @override
  void initState() {
    super.initState();
    _viewModel.batteryStream.listen((battery) {
      if (mounted) {
        setState(() {
          _currentBattery = battery;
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
    
    switch (_currentBattery.status) {
      case BatteryStatus.charging:
        return 'Cargando';
      case BatteryStatus.discharging:
        return 'Descargando';
      case BatteryStatus.full:
        return 'Completa';
      case BatteryStatus.unknown:
        return 'Desconocido';
    }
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
        
      
        Container(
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
      ],
    );
  }

  void _handleTap() {
    if (widget.onTap != null) {
      widget.onTap!(_currentBattery.level, _currentBattery.isCharging);
    } else {
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Batería: ${_currentBattery.level}% - ${_getBatteryStatusText()}',
            textAlign: TextAlign.center,
          ),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.all(widget.size * 0.1),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      onLongPress: () {
    
        showDialog(
          context: context,
          builder: (context) => SimpleDialog(
            backgroundColor: Colors.black, 
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min, 
                  children: [
                    const Text(
                      'Batería', 
                      style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)
                    ),
                    const SizedBox(height: 10),
                    _buildBatteryIcon(), 
                    const SizedBox(height: 10),
                    Text(
                      'Nivel: ${_currentBattery.level}%',
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                    ),
                    Text(
                      'Estado: ${_getBatteryStatusText()}',
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    const SizedBox(height: 5),
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Cerrar', style: TextStyle(color: Colors.lightBlue)),
                    ),
                  ],
                ),
              ),
            ],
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
              SizedBox(height: widget.size * 0.05),
              Text(
                '${_currentBattery.level}%',
                style: TextStyle(
                  fontSize: widget.size * 0.15,
                  fontWeight: FontWeight.bold,
                  color: _getBatteryColor(),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}


class CompactBatteryIndicator extends StatelessWidget {
  final int level;
  final bool isCharging;
  final double size;

  const CompactBatteryIndicator({
    super.key,
    required this.level,
    required this.isCharging,
    this.size = 40.0,
  });

  @override
  Widget build(BuildContext context) {
    final color = level <= 15 ? Colors.red : Colors.green;
    
    return Container(
      width: size,
      height: size * 0.6,
      decoration: BoxDecoration(
        border: Border.all(color: color, width: 1.0),
        borderRadius: BorderRadius.circular(2.0),
      ),
      child: Stack(
        children: [
      
          Container(
            width: (size - 4) * (level / 100),
            height: double.infinity,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(1.0),
            ),
          ),
          
          if (isCharging)
            Center(
              child: Icon(
                Icons.bolt,
                color: Colors.white,
                size: size * 0.4,
              ),
            ),
        ],
      ),
    );
  }
}