import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:favorite_services_app/presentation/widgets/loading_widget.dart';

void main() {
  testWidgets('LoadingWidget displays correctly', (WidgetTester tester) async {
    // Build the loading widget
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: LoadingWidget(),
        ),
      ),
    );

    // Verify that the loading widget displays
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('LoadingWidget displays with message', (WidgetTester tester) async {
    // Build the loading widget with message
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: LoadingWidget(message: 'Loading services...'),
        ),
      ),
    );

    // Verify that the loading widget displays with message
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Loading services...'), findsOneWidget);
  });
}
