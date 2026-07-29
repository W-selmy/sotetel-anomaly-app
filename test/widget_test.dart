import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smart_anomaly_manager/app/app.dart';
import 'package:smart_anomaly_manager/core/database/app_database.dart';
import 'package:smart_anomaly_manager/core/database/database_provider.dart';

void main() {
  testWidgets('empty installation asks for the first administrator', (
    tester,
  ) async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const SmartAnomalyManagerApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Créer le premier administrateur'), findsOneWidget);
  });
}
