import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:favorite_services_app/domain/entities/service_entity.dart';
import 'package:favorite_services_app/presentation/widgets/service_card.dart';

void main() {
  group('ServiceCard Widget Tests', () {
    late ServiceEntity mockService;

    setUp(() {
      mockService = const ServiceEntity(
        id: 1,
        name: 'Test Service',
        description: 'This is a test service description',
        category: 'Test Category',
        price: 99.99,
        imageUrl: 'https://example.com/image.jpg',
        rating: 4.5,
        reviewCount: 100,
        isAvailable: true,
      );
    });

    testWidgets('should display service information correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ServiceCard(
              service: mockService,
              isFavorite: false,
              onToggleFavorite: () {},
            ),
          ),
        ),
      );

      // Verify service name is displayed
      expect(find.text('Test Service'), findsOneWidget);

      // Verify category is displayed
      expect(find.text('Test Category'), findsOneWidget);

      // Verify description is displayed
      expect(find.text('This is a test service description'), findsOneWidget);

      // Verify price is displayed
      expect(find.text('\$99.99'), findsOneWidget);

      // Verify rating is displayed
      expect(find.text('4.5'), findsOneWidget);

      // Verify review count is displayed
      expect(find.text('(100)'), findsOneWidget);

      // Verify favorite button is displayed
      expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    });

    testWidgets('should show filled heart when service is favorite', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ServiceCard(
              service: mockService,
              isFavorite: true,
              onToggleFavorite: () {},
            ),
          ),
        ),
      );

      // Verify filled heart icon is displayed
      expect(find.byIcon(Icons.favorite), findsOneWidget);
      expect(find.byIcon(Icons.favorite_border), findsNothing);
    });

    testWidgets('should call onToggleFavorite when heart button is tapped', (WidgetTester tester) async {
      bool favoriteToggled = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ServiceCard(
              service: mockService,
              isFavorite: false,
              onToggleFavorite: () {
                favoriteToggled = true;
              },
            ),
          ),
        ),
      );

      // Tap the favorite button
      await tester.tap(find.byIcon(Icons.favorite_border));
      await tester.pump();

      // Verify callback was called
      expect(favoriteToggled, isTrue);
    });

    testWidgets('should show not available badge when service is not available', (WidgetTester tester) async {
      final unavailableService = mockService.copyWith(isAvailable: false);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ServiceCard(
              service: unavailableService,
              isFavorite: false,
              onToggleFavorite: () {},
            ),
          ),
        ),
      );

      // Verify not available badge is displayed
      expect(find.text('Not Available'), findsOneWidget);
    });

    testWidgets('should show snackbar when service card is tapped', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ServiceCard(
              service: mockService,
              isFavorite: false,
              onToggleFavorite: () {},
            ),
          ),
        ),
      );

      // Tap the service card
      await tester.tap(find.byType(InkWell).first);
      await tester.pump();

      // Verify snackbar is displayed
      expect(find.text('Tapped on Test Service'), findsOneWidget);
    });
  });
}
