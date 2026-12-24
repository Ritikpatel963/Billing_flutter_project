import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartserv_pos/app/shell/navigation_provider.dart';
import 'package:smartserv_pos/app/shell/pos_shell.dart';
import 'package:smartserv_pos/core/theme/app_sizes.dart';
import 'package:smartserv_pos/core/theme/app_theme.dart';
import 'package:smartserv_pos/core/widgets/navigation/action_card.dart';
import 'package:smartserv_pos/data/repositories/home_menu_repository.dart';
import 'package:smartserv_pos/features/home/home_screen.dart';

Widget _buildTestApp({
  required Size size,
  ThemeData? theme,
  TextScaler textScaler = TextScaler.noScaling,
  HomeMenuRepository repository =
      const DummyHomeMenuRepository(latency: Duration.zero),
}) {
  return ProviderScope(
    overrides: [
      homeMenuRepositoryProvider.overrideWithValue(repository),
    ],
    child: MaterialApp(
      theme: theme ?? AppTheme.light,
      home: MediaQuery(
        data: MediaQueryData(size: size, textScaler: textScaler),
        child: const PosShell(
          isHomeRoute: true,
          child: HomeScreen(),
        ),
      ),
    ),
  );
}

void _setViewport(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}

void main() {
  testWidgets('desktop 1920x1080 renders exact 96x96 cards and handles tap',
      (tester) async {
    const size = Size(1920, 1080);
    _setViewport(tester, size);

    await tester.pumpWidget(_buildTestApp(size: size));
    await tester.pumpAndSettle();

    expect(find.text('POS System'), findsOneWidget);
    expect(find.text('Smart Billing Solution'), findsOneWidget);
    expect(find.text('Financial Accounting'), findsOneWidget);
    expect(find.text('Database Repair'), findsOneWidget);
    expect(find.text('Salesman Record'), findsOneWidget);

    final cards = find.byType(ActionCard);
    expect(cards, findsNWidgets(16));

    for (var i = 0; i < 16; i++) {
      final cardSize = tester.getSize(cards.at(i));
      expect(cardSize.width, AppSizes.actionCardWidth);
      expect(cardSize.height, AppSizes.actionCardHeight);
    }

    await tester.tap(find.text('Sale Bill'));
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byType(SnackBar),
        matching: find.text('Sale Bill'),
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('desktop 1280x720 shows all cards in one row with no scrollbar',
      (tester) async {
    const size = Size(1280, 720);
    _setViewport(tester, size);

    await tester.pumpWidget(_buildTestApp(size: size));
    await tester.pumpAndSettle();

    final cards = find.byType(ActionCard);
    expect(cards, findsNWidgets(16));
    expect(find.byType(Scrollbar), findsNothing);

    final firstTop = tester.getTopLeft(cards.at(0)).dy;
    for (var i = 1; i < 16; i++) {
      expect(tester.getTopLeft(cards.at(i)).dy, equals(firstTop));
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('tablet 800x720 wraps cleanly with no scrollbar or overflow',
      (tester) async {
    const size = Size(800, 720);
    _setViewport(tester, size);

    await tester.pumpWidget(_buildTestApp(size: size));
    await tester.pumpAndSettle();

    expect(find.byType(ActionCard), findsNWidgets(16));
    expect(find.byType(Scrollbar), findsNothing);
    expect(find.text('Help'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('mobile 390x844 uses 3 equal square columns and drawer',
      (tester) async {
    const size = Size(390, 844);
    _setViewport(tester, size);

    await tester.pumpWidget(_buildTestApp(size: size));
    await tester.pumpAndSettle();

    final firstCard = tester.getSize(find.byType(ActionCard).at(0));
    expect(firstCard.width, closeTo(firstCard.height, 0.5));

    final firstRowTop = tester.getTopLeft(find.byType(ActionCard).at(0)).dy;
    final thirdRowTop = tester.getTopLeft(find.byType(ActionCard).at(2)).dy;
    final fourthRowTop = tester.getTopLeft(find.byType(ActionCard).at(3)).dy;
    expect(firstRowTop, equals(thirdRowTop));
    expect(fourthRowTop, greaterThan(firstRowTop));

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    expect(find.text('Financial Accounting'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('narrow mobile 320x700 switches to 2 columns without overflow',
      (tester) async {
    const size = Size(320, 700);
    _setViewport(tester, size);

    await tester.pumpWidget(_buildTestApp(size: size));
    await tester.pumpAndSettle();

    final firstRowTop = tester.getTopLeft(find.byType(ActionCard).at(0)).dy;
    final secondRowTop = tester.getTopLeft(find.byType(ActionCard).at(1)).dy;
    final thirdRowTop = tester.getTopLeft(find.byType(ActionCard).at(2)).dy;
    expect(firstRowTop, equals(secondRowTop));
    expect(thirdRowTop, greaterThan(firstRowTop));
    expect(tester.takeException(), isNull);
  });

  testWidgets('large system text scale does not overflow on desktop or mobile',
      (tester) async {
    const desktopSize = Size(1280, 720);
    _setViewport(tester, desktopSize);

    await tester.pumpWidget(
      _buildTestApp(
        size: desktopSize,
        textScaler: const TextScaler.linear(2.0),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    const mobileSize = Size(360, 740);
    _setViewport(tester, mobileSize);

    await tester.pumpWidget(
      _buildTestApp(
        size: mobileSize,
        textScaler: const TextScaler.linear(2.0),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('dark theme renders cleanly', (tester) async {
    const size = Size(1280, 720);
    _setViewport(tester, size);

    await tester.pumpWidget(
      _buildTestApp(size: size, theme: AppTheme.dark),
    );
    await tester.pumpAndSettle();
    expect(find.byType(ActionCard), findsNWidgets(16));
    expect(tester.takeException(), isNull);
  });

  testWidgets('error state renders retry actions cleanly', (tester) async {
    const size = Size(1280, 720);
    _setViewport(tester, size);

    await tester.pumpWidget(
      _buildTestApp(
        size: size,
        repository: const DummyHomeMenuRepository(
          latency: Duration.zero,
          shouldFail: true,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Unable to load menu'), findsOneWidget);
    expect(find.text('Unable to load POS actions.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('opening POS dropdown shows grouped items and selection snackbar',
      (tester) async {
    const size = Size(1280, 720);
    _setViewport(tester, size);

    await tester.pumpWidget(_buildTestApp(size: size));
    await tester.pumpAndSettle();

    await tester.tap(find.text('POS'));
    await tester.pumpAndSettle();

    expect(find.text('25 items'), findsOneWidget);
    expect(find.text('Proforma Invoice'), findsOneWidget);
    expect(find.text('Cashier Collection Report'), findsOneWidget);
    expect(find.text('GST Reports'), findsOneWidget);

    await tester.tap(find.text('Proforma Invoice'));
    await tester.pumpAndSettle();

    expect(
      find.descendant(
        of: find.byType(SnackBar),
        matching: find.text('POS → Proforma Invoice'),
      ),
      findsOneWidget,
    );
    expect(find.text('25 items'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('switching top menus updates open dropdown cleanly',
      (tester) async {
    const size = Size(1280, 720);
    _setViewport(tester, size);

    await tester.pumpWidget(_buildTestApp(size: size));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Master'));
    await tester.pumpAndSettle();
    expect(find.text('20 items'), findsOneWidget);
    expect(find.text('Table Master'), findsOneWidget);

    await tester.tap(find.text('Help'));
    await tester.pumpAndSettle();
    expect(find.text('4 items'), findsOneWidget);
    expect(find.text('About SmartServ'), findsOneWidget);
    expect(find.text('On Screen Keyboard'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('nested submenus drill down cleanly in POS and Inventory',
      (tester) async {
    const size = Size(1280, 720);
    _setViewport(tester, size);

    await tester.pumpWidget(_buildTestApp(size: size));
    await tester.pumpAndSettle();

    // POS -> GST Reports -> GST Return 1
    await tester.tap(find.text('POS'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('GST Reports'));
    await tester.pumpAndSettle();

    expect(find.text('7 items'), findsOneWidget);
    expect(find.text('GST Return 1'), findsOneWidget);
    expect(find.text('GST Report 40Col'), findsOneWidget);

    await tester.tap(find.text('GST Return 1'));
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byType(SnackBar),
        matching: find.text('POS → GST Reports → GST Return 1'),
      ),
      findsOneWidget,
    );

    // POS -> Misc Report -> Back
    await tester.tap(find.text('POS'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Misc Report'));
    await tester.pumpAndSettle();
    expect(find.text('16 items'), findsOneWidget);
    expect(find.text('Consumption Z Report'), findsOneWidget);
    expect(find.text('DLF FTP'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    expect(find.text('25 items'), findsOneWidget);

    // Inventory -> Stock Reports -> Barcode Stock
    await tester.tap(find.text('Inventory'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Stock Reports'));
    await tester.pumpAndSettle();
    expect(find.text('13 items'), findsOneWidget);
    expect(find.text('Barcode Stock'), findsOneWidget);
    expect(find.text('Requisition Report'), findsOneWidget);

    await tester.tap(find.text('Barcode Stock'));
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byType(SnackBar),
        matching: find.text('Inventory → Stock Reports → Barcode Stock'),
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}
