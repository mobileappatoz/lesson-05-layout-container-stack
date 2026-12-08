import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lesson_05_layout_container_stack/main.dart';
import 'package:lesson_05_layout_container_stack/widgets/product_card.dart';

void main() {
  testWidgets('the cards render inside a SafeArea with a Stack badge',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(SafeArea), findsWidgets);
    expect(find.byType(ProductCard), findsNWidgets(2));
    expect(find.byType(Stack), findsWidgets);
    expect(find.byType(Positioned), findsOneWidget);
    expect(find.text('New'), findsOneWidget);
    expect(find.text('Arabic coffee'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
