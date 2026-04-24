import 'package:flutter_test/flutter_test.dart';

import 'package:world_cup_hub_26/main.dart';

void main() {
  testWidgets('App renders without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const WorldCupHubApp());
    // First frame shows the app shell; tournament data loads async so we
    // don't assert on its content here — just that the root mounts.
    expect(find.text('World Cup 26'), findsWidgets);
  });
}
