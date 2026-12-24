import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smartserv_pos/core/theme/app_theme.dart';
import 'package:smartserv_pos/data/repositories/salesman_repository.dart';
import 'package:smartserv_pos/features/salesman/providers/salesman_provider.dart';
import 'package:smartserv_pos/features/salesman/salesman_screen.dart';

Widget _buildSalesmanTestApp({
  required Size size,
  ThemeData? theme,
  SalesmanRepository? repository,
}) {
  return ProviderScope(
    overrides: [
      salesmanRepositoryProvider.overrideWithValue(
        repository ?? DummySalesmanRepository(latency: Duration.zero),
      ),
    ],
    child: MaterialApp(
      theme: theme ?? AppTheme.light,
      home: Scaffold(
        body: MediaQuery(
          data: MediaQueryData(size: size),
          child: const SalesmanScreen(),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('loads SIMRAN and UMESH, never shows password in lookup',
      (tester) async {
    const size = Size(1280, 720);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(_buildSalesmanTestApp(size: size));
    await tester.pumpAndSettle();

    expect(find.text('Salesman Master'), findsOneWidget);
    expect(find.text('Manage Your Salesman Details Easily'), findsOneWidget);
    expect(find.text('LOOK-UP'), findsOneWidget);
    expect(find.text('SIMRAN'), findsWidgets);
    expect(find.text('UMESH'), findsOneWidget);
    expect(find.text('26/05/2013'), findsOneWidget);
    expect(find.text('simran_demo_pass'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Add requires Name and Save persists new salesman',
      (tester) async {
    const size = Size(1280, 720);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(_buildSalesmanTestApp(size: size));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    // Save with empty Name shows validation error.
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Name is required'), findsOneWidget);

    // Enter Name and Save.
    final nameField = find.byType(TextField).at(1);
    await tester.enterText(nameField, 'ROHAN');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('ROHAN'), findsWidgets);
    expect(find.text('Name is required'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Delete opens ConfirmDialog and removes record when confirmed',
      (tester) async {
    const size = Size(1280, 720);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(_buildSalesmanTestApp(size: size));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    expect(find.text('Delete Salesman'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pumpAndSettle();

    expect(find.text('SIMRAN'), findsNothing);
    expect(find.text('UMESH'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('error state renders retry button cleanly', (tester) async {
    const size = Size(1280, 720);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      _buildSalesmanTestApp(
        size: size,
        repository: DummySalesmanRepository(
          latency: Duration.zero,
          shouldFail: true,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Unable to load salesman records.'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
