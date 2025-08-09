// import 'package:flutter_test/flutter_test.dart';
// import 'package:samia_app/main.dart' as app;
// import 'package:samia_app/views/screens/setting.dart';
// import 'package:flutter/material.dart';
// import 'package:integration_test/integration_test.dart';

// void main() {
//   IntegrationTestWidgetsFlutterBinding.ensureInitialized();

//   group('End-to-End Settings Test', () {
//     testWidgets('Complete settings flow', (tester) async {
//       // Launch app
//       app.main();
//       await tester.pumpAndSettle();

//       // Navigate to settings (adjust finder to your app's navigation)
//       await tester.tap(find.byIcon(Icons.settings));
//       await tester.pumpAndSettle();

//       // Test dark mode
//       await tester.tap(find.byType(Switch));
//       await tester.pump();
//       expect(find.byType(Switch, skipOffstage: false), findsOneWidget);

//       // Test language change
//       await tester.tap(find.text('Language'));
//       await tester.pumpAndSettle();
//       await tester.tap(find.text('Swahili'));
//       await tester.pumpAndSettle();
//       expect(find.text('Swahili'), findsOneWidget);
//     });
//   });
// }




// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:integration_test/integration_test.dart';
// import 'package:samia_app/main.dart' as app;

// void main() {
//   IntegrationTestWidgetsFlutterBinding.ensureInitialized(); // Now this will work

//   group('End-to-End Settings Test', () {
//     testWidgets('Complete settings flow', (tester) async {
//       // Launch app
//       app.main();
//       await tester.pumpAndSettle();

//       // Navigate to settings
//       await tester.tap(find.byIcon(Icons.settings));
//       await tester.pumpAndSettle();

//       // Test dark mode
//       await tester.tap(find.byType(Switch));
//       await tester.pump();
//       expect(find.byType(Switch), findsOneWidget);

//       // Test language change
//       await tester.tap(find.text('Language'));
//       await tester.pumpAndSettle();
//       await tester.tap(find.text('Swahili'));
//       await tester.pumpAndSettle();
//       expect(find.text('Swahili'), findsOneWidget);
//     });
//   });
// }