import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:swipe_stack/models/models.dart';
import 'package:swipe_stack/widgets/vertical_swipe_carousel.dart';
import 'package:swipe_stack/widgets/bills_section_demo.dart';

void main() {
  testWidgets('Carousel shows 2 items correctly', (WidgetTester tester) async {
    final section = Section.fromSmallData();
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: VerticalSwipeCarousel(items: section.children))));
    await tester.pumpAndSettle();
    expect(section.children.length, 2);
    // Both card titles should be present
    expect(find.text(section.children[0].title), findsOneWidget);
    expect(find.text(section.children[1].title), findsOneWidget);
  });

  testWidgets('Carousel shows multiple items with vertical scroll', (WidgetTester tester) async {
    final section = Section.fromLargeData();
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: SizedBox(height: 600, child: VerticalSwipeCarousel(items: section.children)))));
    await tester.pumpAndSettle();
    expect(section.children.length > 2, isTrue);
    // Scroll a bit to ensure no exceptions while animating
    await tester.drag(find.byType(VerticalSwipeCarousel), const Offset(0, -300));
    await tester.pumpAndSettle();
  });

  testWidgets('Stacked carousel (BillsSectionDemo) builds without errors', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: SizedBox(height: 600, child: Center(child: BillsSectionDemo())))));
    await tester.pumpAndSettle();
  });
}
