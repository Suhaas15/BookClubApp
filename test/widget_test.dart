import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:book_club/main.dart';

void main() {
  group('Book Club App Tests', () {
    testWidgets('App launches successfully', (WidgetTester tester) async {
      // Build the app
      await tester.pumpWidget(const BookClubApp());

      // Wait for any pending timers to complete
      await tester.pumpAndSettle();

      // Verify the app launches
      expect(find.byType(MaterialApp), findsOneWidget);
      expect(find.text('Book Club Home'), findsOneWidget);
    });

    testWidgets('List view renders with books section', (WidgetTester tester) async {
      // Build the app
      await tester.pumpWidget(const BookClubApp());

      // Wait for initial loading to complete and settle all animations
      await tester.pumpAndSettle();

      // Verify list view is shown (not loading)
      expect(find.byType(CircularProgressIndicator), findsNothing);

      // Verify books section is displayed
      expect(find.text('Books'), findsOneWidget);
      
      // Verify sort chips are present
      expect(find.text('Sort by'), findsOneWidget);
      expect(find.text('Author'), findsOneWidget);
      expect(find.text('Title'), findsOneWidget);
    });

    testWidgets('Sort functionality works', (WidgetTester tester) async {
      // Build the app
      await tester.pumpWidget(const BookClubApp());

      // Wait for initial loading
      await tester.pumpAndSettle();

      // Find the ChoiceChip for Title
      final titleChip = find.widgetWithText(ChoiceChip, 'Title');
      expect(titleChip, findsOneWidget);

      // Tap the Title chip
      await tester.tap(titleChip);
      await tester.pumpAndSettle();

      // Verify books section is still visible
      expect(find.text('Books'), findsOneWidget);
    });
  });
}
