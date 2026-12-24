import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smartserv_pos/core/theme/app_theme.dart';
import 'package:smartserv_pos/data/repositories/table_repository.dart';
import 'package:smartserv_pos/features/tables/providers/table_provider.dart';
import 'package:smartserv_pos/features/tables/table_screen.dart';

Widget _buildTableTestApp({
  required Size size,
  ThemeData? theme,
  TableRepository? repository,
}) {
  return ProviderScope(
    overrides: [
      tableRepositoryProvider.overrideWithValue(
        repository ?? DummyTableRepository(latency: Duration.zero),
      ),
    ],
    child: MaterialApp(
      theme: theme ?? AppTheme.light,
      home: Scaffold(
        body: MediaQuery(
          data: MediaQueryData(size: size),
          child: const TableScreen(),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('loads Table Master with REST floor and lookup at 1280x720',
      (tester) async {
    const size = Size(1280, 720);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(_buildTableTestApp(size: size));
    await tester.pumpAndSettle();

    expect(find.text('Table Master'), findsOneWidget);
    expect(find.text('Manage Your Tables Easily'), findsOneWidget);
    expect(find.text('Floor :'), findsOneWidget);
    expect(find.text('REST'), findsWidgets);
    expect(find.text('Display On Screen :'), findsOneWidget);
    expect(find.text('Home Delivery Table ?'), findsOneWidget);
    expect(find.text('LOOK-UP'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Floor ? lookup switches panel and updates floor in Add mode',
      (tester) async {
    const size = Size(1280, 720);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(_buildTableTestApp(size: size));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('?').first);
    await tester.pumpAndSettle();

    expect(find.text('FLOOR LOOK-UP'), findsOneWidget);
    await tester.tap(find.text('AC HALL'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('16'), findsWidgets);
    expect(find.text('AC HALL'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Delete opens ConfirmDialog and removes table cleanly',
      (tester) async {
    const size = Size(1280, 720);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(_buildTableTestApp(size: size));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    expect(find.text('Delete Table'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pumpAndSettle();

    expect(find.text('Delete Table'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('dark theme and error state render cleanly', (tester) async {
    const size = Size(1280, 720);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      _buildTableTestApp(
        size: size,
        theme: AppTheme.dark,
        repository: DummyTableRepository(
          latency: Duration.zero,
          shouldFail: true,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Unable to load table records.'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
