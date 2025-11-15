import 'package:flutter_test/flutter_test.dart';


import 'package:example/main.dart';

import 'package:battery_wear_package/battery_wear_package.dart';

void main() {
  testWidgets('Example app loads and shows battery widget', (WidgetTester tester) async {
    
    
    await tester.pumpWidget(const BatteryWearExampleApp());

    
    expect(find.text('Estado de la Batería'), findsOneWidget);
    expect(find.text('Toca para más info'), findsOneWidget);

  
    expect(find.byType(BatteryWidget), findsOneWidget);
  });
}