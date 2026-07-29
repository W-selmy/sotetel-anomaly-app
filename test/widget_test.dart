import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_anomaly_manager/app/app.dart';

void main() {
  testWidgets('application shell starts on the dashboard', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: SmartAnomalyManagerApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Smart Anomaly Manager'), findsOneWidget);
    expect(find.text('Dashboard'), findsWidgets);
  });
}
