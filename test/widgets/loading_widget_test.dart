import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:favorite_services_app/presentation/widgets/loading_widget.dart';

void main() {
  group('LoadingWidget Tests', () {
    testWidgets('should display circular progress indicator', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: LoadingWidget(),
          ),
        ),
      );

      // Verify circular progress indicator is displayed
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('should display message when provided', (WidgetTester tester) async {
      const testMessage = 'Loading services...';

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: LoadingWidget(message: testMessage),
          ),
        ),
      );

      // Verify message is displayed
      expect(find.text(testMessage), findsOneWidget);
    });

    testWidgets('should not display message when not provided', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: LoadingWidget(),
          ),
        ),
      );

      // Verify no text is displayed
      expect(find.byType(Text), findsNothing);
    });

    testWidgets('should center the loading widget', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: LoadingWidget(),
          ),
        ),
      );

      // Verify Center widget is present
      expect(find.byType(Center), findsOneWidget);
    });
  });
}
