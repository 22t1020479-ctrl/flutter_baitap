import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:my_flutter_app/main.dart';

void main() {
  testWidgets('GuideScreen displays grid of images', (WidgetTester tester) async {
    // Build app
    await tester.pumpWidget(const MyApp());

    // Kiểm tra title "Welcome," xuất hiện
    expect(find.text('Welcome,'), findsOneWidget);

    // Kiểm tra "Saved Places" xuất hiện
    expect(find.text('Saved Places'), findsOneWidget);

    // Kiểm tra ít nhất một image asset hiển thị
    expect(find.byType(Image), findsWidgets);
  });
}
