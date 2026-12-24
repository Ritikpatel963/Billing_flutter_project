import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smartserv_pos/core/theme/app_theme.dart';
import 'package:smartserv_pos/core/widgets/master/app_data_table.dart';
import 'package:smartserv_pos/core/widgets/master/lookup_panel.dart';
import 'package:smartserv_pos/core/widgets/master/master_action_button.dart';
import 'package:smartserv_pos/core/widgets/master/master_scaffold.dart';
import 'package:smartserv_pos/core/widgets/master/record_navigator.dart';

Widget _buildScaffold({
  required Size size,
  required bool lookupOpen,
  ThemeData? theme,
  VoidCallback? onDismissLookup,
}) {
  return MaterialApp(
    theme: theme ?? AppTheme.light,
    home: Scaffold(
      body: MediaQuery(
        data: MediaQueryData(size: size),
        child: MasterScaffold(
          titleIcon: Icons.people_rounded,
          title: 'Test Master',
          subtitle: 'Subtitle',
          formBody: const Text('Form Content'),
          actions: [
            MasterActionButton(
              icon: Icons.add_circle_rounded,
              label: 'Add',
              shortcut: 'F5',
              variant: MasterActionVariant.add,
              onPressed: () {},
            ),
            const MasterActionButton(
              icon: Icons.save_rounded,
              label: 'Save',
              shortcut: 'F12',
              variant: MasterActionVariant.save,
              onPressed: null,
            ),
          ],
          navigator: RecordNavigator(
            onFirst: () {},
            onPrev: () {},
            onNext: () {},
            onLast: () {},
          ),
          exitButton: MasterActionButton(
            icon: Icons.exit_to_app_rounded,
            label: 'Exit',
            shortcut: 'ESC',
            variant: MasterActionVariant.exit,
            compactHorizontal: true,
            onPressed: () {},
          ),
          isLookupOpen: lookupOpen,
          onDismissLookup: onDismissLookup ?? () {},
          lookupPanel: LookupPanel(
            columns: const [
              AppDataColumn(label: 'NAME', flex: 2),
              AppDataColumn(label: 'ID', width: 64),
            ],
            rows: const [
              AppDataRow(id: '6', cells: ['SIMRAN', '6']),
              AppDataRow(id: '7', cells: ['UMESH', '7']),
            ],
            selectedId: '6',
            onSelect: (_) {},
            onClose: onDismissLookup ?? () {},
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('renders docked lookup at 1280x720 and 1920x1080 with no overflow',
      (tester) async {
    for (final size in const [Size(1280, 720), Size(1920, 1080)]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_buildScaffold(size: size, lookupOpen: true));
      await tester.pumpAndSettle();

      expect(find.text('Test Master'), findsOneWidget);
      expect(find.text('LOOK-UP'), findsOneWidget);
      expect(find.text('SIMRAN'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('renders slide-over lookup and dark theme cleanly at 800x720',
      (tester) async {
    var dismissed = false;
    const size = Size(800, 720);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      _buildScaffold(
        size: size,
        lookupOpen: true,
        theme: AppTheme.dark,
        onDismissLookup: () => dismissed = true,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Esc'));
    expect(dismissed, isTrue);
    expect(tester.takeException(), isNull);
  });
}
