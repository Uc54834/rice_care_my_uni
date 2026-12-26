import 'package:flutter_test/flutter_test.dart';
import 'package:rice_care/main.dart';

void main() {
  testWidgets('App reports missing Supabase configuration', (tester) async {
    await tester.pumpWidget(
      const RiceCareApp(configurationError: 'Missing test configuration'),
    );

    expect(find.text('Configuration Required'), findsOneWidget);
    expect(find.text('Missing test configuration'), findsOneWidget);
  });
}
