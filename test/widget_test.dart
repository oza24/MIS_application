import 'package:flutter_test/flutter_test.dart';
import 'package:campus_quest/main.dart';

void main() {
  testWidgets('App smoke test - Login Screen display', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CampusQuestApp());

    // Verify that the login screen title is present.
    expect(find.text('CampusQuest'), findsOneWidget);
    expect(find.text('Gamified College MIS'), findsOneWidget);
    
    // Verify that the Login button is present.
    expect(find.text('Login'), findsOneWidget);
  });
}
