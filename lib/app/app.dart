import 'package:flutter/material.dart';

import 'router/app_router.dart';
import 'theme/app_theme.dart';

class BillingApp extends StatelessWidget {
  const BillingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'SmartServ POS',
      theme: AppTheme.light,
      routerConfig: appRouter,
    );
  }
}

/// Kept as a compatibility name for the starter widget test and existing callers.
class MyApp extends BillingApp {
  const MyApp({super.key});
}
