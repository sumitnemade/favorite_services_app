import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:favorite_services_app/presentation/widgets/error_widget.dart';

void main() {
  group('CustomErrorWidget Tests', () {
    testWidgets('should display error message', (WidgetTester tester) async {
      const errorMessage = 'Something went wrong';

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CustomErrorWidget(message: errorMessage),
          ),
        ),
      );

      // Verify error message is displayed
      expect(find.text('Oops! Something went wrong'), findsOneWidget);
      expect(find.text(errorMessage), findsOneWidget);
    });

    testWidgets('should display retry button when onRetry is provided', (WidgetTester tester) async {
      bool retryPressed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomErrorWidget(
              message: 'Test error',
              onRetry: () {
                retryPressed = true;
              },
            ),
          ),
        ),
      );

      // Verify retry button is displayed
      expect(find.text('Try Again'), findsOneWidget);
      expect(find.byIcon(Icons.refresh), findsOneWidget);

      // Tap retry button
      await tester.tap(find.text('Try Again'));
      await tester.pump();

      // Verify callback was called
      expect(retryPressed, isTrue);
    });

    testWidgets('should not display retry button when onRetry is not provided', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CustomErrorWidget(message: 'Test error'),
          ),
        ),
      );

      // Verify retry button is not displayed
      expect(find.text('Try Again'), findsNothing);
      expect(find.byIcon(Icons.refresh), findsNothing);
    });

    testWidgets('should display error icon', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CustomErrorWidget(message: 'Test error'),
          ),
        ),
      );

      // Verify error icon is displayed
      expect(find.byIcon(Icons.error_outline), findsOneWidget);
    });

    testWidgets('should center the error widget', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CustomErrorWidget(message: 'Test error'),
          ),
        ),
      );

      // Verify Center widget is present
      expect(find.byType(Center), findsWidgets);
    });
  });
}
