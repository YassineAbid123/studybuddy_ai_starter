import 'package:flutter_test/flutter_test.dart';
import 'package:study_buddy_ai_starter/core/di/injection.dart';
import 'package:study_buddy_ai_starter/app.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    await initDependencies(useFirebase: false);
  });

  testWidgets('login page shows the two required fields', (tester) async {
    await tester.pumpWidget(StudyBuddyApp());
    await tester.pumpAndSettle();

    expect(find.text('StudyBuddy'), findsOneWidget);
    expect(find.text('E-mail'), findsOneWidget);
    expect(find.text('Mot de passe'), findsOneWidget);
  });

  testWidgets('empty login shows validation errors', (tester) async {
    await tester.pumpWidget(StudyBuddyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Se connecter'));
    await tester.pump();

    expect(find.text('L\'e-mail est obligatoire.'), findsOneWidget);
    expect(find.text('Le mot de passe est obligatoire.'), findsOneWidget);
  });
}
