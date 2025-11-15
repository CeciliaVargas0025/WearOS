import 'package:battery_wear_package/battery_widget.dart';
import 'package:battery_wear_package/views/battery_wear_widget.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const BatteryWearExampleApp());
}

class BatteryWearExampleApp extends StatelessWidget {
  const BatteryWearExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      debugShowCheckedModeBanner: false,
      

      title: 'Wear OS Battery Package Example',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
      ),
      home: Scaffold(
        backgroundColor: Colors.black,
        body: SingleChildScrollView( 
          physics: const BouncingScrollPhysics(),
          child: Center(
            child: Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height,
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Estado de la Batería',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  
                  BatteryWidget(
                    size: 100,
                    showPercentage: true,
                    showChargingStatus: true,
                    batteryColor: Colors.green,
                    lowBatteryColor: Colors.red,
                  ),
                  
                  const SizedBox(height: 10),
                  
                  const Text(
                    'Toca para más info',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}