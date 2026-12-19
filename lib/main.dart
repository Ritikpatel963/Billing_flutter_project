import 'package:flutter/widgets.dart';

import 'app/app.dart';

export 'app/app.dart' show BillingApp, MyApp;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BillingApp());
}
