Battery Wear Package
Un paquete Flutter para Wear OS que muestra el nivel de batería con un widget optimizado para smartwatches, implementado con el patrón MVVM.

El widget incluye:

Indicador visual de nivel de batería con animaciones suaves

Porcentaje de batería opcional

Estado de carga (cargando/descargando/completa)

Colores dinámicos (verde para niveles normales, rojo para batería baja)

Interacciones táctiles con feedback visual

Diseño responsive optimizado para pantallas pequeñas

Para probar:

Clonar el repositorio:
git clone  https://github.com/CeciliaVargas0025/WearOS.git
cd WearOS

Instala las dependencias:

flutter pub get


Probar diferentes estados de batería:

flutter run -d chrome

Para simular diferentes estados, se puede:

Conectar/desconectar la laptop del cargador

Usar el dispositivo con diferentes niveles de batería

El widget se actualizará automáticamente cada 30 segundos

Probar interacciones:
Tocar el widget: Muestra un SnackBar con información

Mantener presionado: Muestra un diálogo con más información

Instalación 
Para agregar este paquete a tu proyecto, inclúyelo en tu archivo pubspec.yaml usando la URL de Git:

dependencies:
  flutter:
    sdk: flutter
  
  battery_wear_package:
    git:
      url: https://github.com/CeciliaVargas0025/WearOS.git
      # Puedes usar 'ref: main' para bloquearlo a una rama específica
      # ref: main

Luego, ejecuta el comando para instalar el paquete:

flutter pub get

Cómo Usar

Importa el paquete en el archivo Dart y agrega el BatteryWidget a el árbol de widgets.


import 'package:battery_wear_package/battery_widget.dart'; 
import 'package:flutter/material.dart';

class MinhaTelaWatchFace extends StatelessWidget {
  const MinhaTelaWatchFace({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Estado de la Batería',
              style: TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 10),
            
            // Exemplo de uso do widget
            BatteryWidget(
              size: 100, //
              showPercentage: true, //
              batteryColor: Colors.blue, //
              lowBatteryColor: Colors.red, //
              onTap: (level, isCharging) {
                // Ação de toque personalizada (opcional)
                print("Toque! Nível: $level, Carregando: $isCharging");
              },
            ),
          ],
        ),
      ),
    );
  }
}