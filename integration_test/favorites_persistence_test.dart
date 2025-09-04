import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:favorite_services_app/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Favorites Persistence Integration Tests', () {
    testWidgets('should maintain favorites when switching between tabs', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Wait for services to load
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Favorite multiple services within service cards
      final serviceCards = find.byType(Card);
      if (serviceCards.evaluate().length >= 2) {
        // Favorite first service
        final firstCard = serviceCards.first;
        final firstFavoriteButton = find.descendant(
          of: firstCard,
          matching: find.byIcon(Icons.favorite_border),
        );
        if (firstFavoriteButton.evaluate().isNotEmpty) {
          await tester.tap(firstFavoriteButton);
          await tester.pumpAndSettle();
        }

        // Favorite second service
        final secondCard = serviceCards.at(1);
        final secondFavoriteButton = find.descendant(
          of: secondCard,
          matching: find.byIcon(Icons.favorite_border),
        );
        if (secondFavoriteButton.evaluate().isNotEmpty) {
          await tester.tap(secondFavoriteButton);
          await tester.pumpAndSettle();
        }

        // Switch to Favorites tab
        await tester.tap(find.text('Favorites'));
        await tester.pumpAndSettle();

        // Verify both services are in favorites
        expect(find.byType(Card), findsNWidgets(2));

        // Switch back to All Services
        await tester.tap(find.text('All Services'));
        await tester.pumpAndSettle();

        // Verify both services still show as favorited within their cards
        expect(find.descendant(
          of: firstCard,
          matching: find.byIcon(Icons.favorite),
        ), findsOneWidget);
        expect(find.descendant(
          of: secondCard,
          matching: find.byIcon(Icons.favorite),
        ), findsOneWidget);

        // Switch to Favorites again
        await tester.tap(find.text('Favorites'));
        await tester.pumpAndSettle();

        // Verify both services are still there
        expect(find.byType(Card), findsNWidgets(2));
      }
    });

    testWidgets('should handle unfavoriting from favorites tab', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Wait for services to load
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Favorite a service within service cards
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

          // Switch to Favorites tab
          await tester.tap(find.text('Favorites'));
          await tester.pumpAndSettle();

          // Verify service is in favorites
          expect(find.byType(Card), findsOneWidget);

          // Unfavorite from favorites tab
          final favoritesCard = find.byType(Card).first;
          await tester.tap(find.descendant(
            of: favoritesCard,
            matching: find.byIcon(Icons.favorite),
          ));
          await tester.pumpAndSettle();

          // Verify favorites tab is now empty
          expect(find.text('No services found'), findsOneWidget);

          // Switch back to All Services
          await tester.tap(find.text('All Services'));
          await tester.pumpAndSettle();

          // Verify service is no longer favorited within the same card
          expect(find.descendant(
            of: firstCard,
            matching: find.byIcon(Icons.favorite_border),
          ), findsOneWidget);
        }
      }
    });
  });
}
