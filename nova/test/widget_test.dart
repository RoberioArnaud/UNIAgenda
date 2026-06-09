import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:uniagenda/main.dart';
import 'package:uniagenda/services/index.dart';

void main() {
  testWidgets('UniAgenda smoke test', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await StorageService.instance.init();

    await tester.pumpWidget(const UniAgendaApp());

    expect(find.text('UniAgenda'), findsOneWidget);
  });
}
