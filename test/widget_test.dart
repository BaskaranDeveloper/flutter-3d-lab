import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_3d_lab/app/app.dart';

void main() {
  testWidgets('App renders Flutter 3D Lab', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: App()));

    expect(find.text('Flutter 3D Lab'), findsWidgets);
    expect(find.text('Environment: development'), findsOneWidget);
  });
}
