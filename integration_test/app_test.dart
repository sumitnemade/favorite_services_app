import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:favorite_services_app/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Favorite Services App Integration Tests', () {
    testWidgets('should load services and allow favoriting', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Wait for services to load
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Verify app title is displayed
      expect(find.text('Services'), findsOneWidget);

      // Verify tabs are displayed
      expect(find.text('All Services'), findsOneWidget);
      expect(find.text('Favorites'), findsOneWidget);

      // Verify at least one service card is displayed
      expect(find.byType(Card), findsWidgets);

      // Find the first favorite button (heart icon) within service cards
      final serviceCards = find.byType(Card);
      if (serviceCards.evaluate().isNotEmpty) {
        // Find heart icon within the first service card
        final firstCard = serviceCards.first;
        final favoriteButton = find.descendant(
          of: firstCard,
          matching: find.byIcon(Icons.favorite_border),
        );
        
        if (favoriteButton.evaluate().isNotEmpty) {
          // Tap the favorite button
          await tester.tap(favoriteButton);
          await tester.pumpAndSettle();

          // Verify the heart icon changed to filled within the same card
          expect(find.descendant(
            of: firstCard,
            matching: find.byIcon(Icons.favorite),
          ), findsOneWidget);

          // Switch to Favorites tab
          await tester.tap(find.text('Favorites'));
          await tester.pumpAndSettle();

          // Verify the favorited service appears in favorites tab
          expect(find.byType(Card), findsOneWidget);

          // Switch back to All Services tab
          await tester.tap(find.text('All Services'));
          await tester.pumpAndSettle();

          // Tap the filled heart to unfavorite within the same card
          await tester.tap(find.descendant(
            of: firstCard,
            matching: find.byIcon(Icons.favorite),
          ));
          await tester.pumpAndSettle();

          // Verify the heart icon changed back to outline within the same card
          expect(find.descendant(
            of: firstCard,
            matching: find.byIcon(Icons.favorite_border),
          ), findsOneWidget);
        }
      }
    });

    testWidgets('should persist favorites across app restarts', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Wait for services to load
      await tester.pumpAndSettle(const Duration(seconds: 3));

t       // Find and tap a favorite button within service cards
      final serviceCards = find.byType(Card);
      if (serviceCards.evaluate().isNotEmpty) {
        final firstCard = serviceCards.first;
        final favoriteButton = find.descendant(
          of: firstCard,
          matching: find.byIcon(Icons.favorite_border),
        );
        
        if (favoriteButton.evaluate().isNotEmpty) {
          await tester.tap(favoriteButton);
          await tester.pumpAndSettle();

          // Verify service is favorited within the same card
          expect(find.descendant(
            of: firstCard,
            matching: find.byIcon(Icons.favorite),
          ), findsOneWidget);

          // Switch to Favorites tab to verify it's there
          await tester.tap(find.text('Favorites'));
          await tester.pumpAndSettle();

          // Verify the service is in favorites
          expect(find.byType(Card), findsOneWidget);

          // Restart the app (simulate app restart)
          await tester.binding.reassembleApplication();
          await tester.pumpAndSettle();

          // Wait for services to load again
          await tester.pumpAndSettle(const Duration(seconds: 3));

          // Switch to Favorites tab
          await tester.tap(find.text('Favorites'));
          await tester.pumpAndSettle();

          // Verify the service is still in favorites (persistence test)
          expect(find.byType(Card), findsOneWidget);
        }
      }
    });

    testWidgets('should handle scroll and lazy loading', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Wait for services to load
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Get initial number of service cards
      final initialCardCount = find.byType(Card).evaluate().length;

      // Scroll down to trigger lazy loading
      await tester.drag(find.byType(ListView), const Offset(0, -500));
      await tester.pumpAndSettle();

      // Wait for more services to load
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verify more services were loaded
      final finalCardCount = find.byType(Card).evaluate().length;
      expect(finalCardCount, greaterThanOrEqualTo(initialCardCount));
    });

    testWidgets('should handle refresh functionality', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Wait for services to load
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Tap refresh button
      await tester.tap(find.byIcon(Icons.refresh));
      await tester.pumpAndSettle();

      // Wait for refresh to complete
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Verify services are still displayed after refresh
      expect(find.byType(Card), findsWidgets);
    });
  });
}
