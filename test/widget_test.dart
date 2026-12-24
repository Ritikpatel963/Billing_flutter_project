import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartserv_pos/data/repositories/home_menu_repository.dart';
import 'package:smartserv_pos/app/shell/navigation_provider.dart';
import 'package:smartserv_pos/main.dart';

void main() {
  testWidgets('SmartServApp launches on POS home screen', (tester) async {
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          homeMenuRepositoryProvider.overrideWithValue(
            const DummyHomeMenuRepository(latency: Duration.zero),
          ),
        ],
        child: const SmartServApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('POS System'), findsOneWidget);
    expect(find.text('Sale Bill'), findsOneWidget);
  });
}
