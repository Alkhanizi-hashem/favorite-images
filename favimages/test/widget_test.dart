import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:favimages/main.dart';

void main() {
  testWidgets('shows the empty gallery', (WidgetTester tester) async {
    await tester.pumpWidget(const FavoriteImagesApp());

    expect(find.text('Favorite Images'), findsOneWidget);
    expect(find.text('No images selected'), findsOneWidget);
    expect(find.byTooltip('Add image'), findsOneWidget);
  });

  testWidgets('offers camera and gallery sources', (WidgetTester tester) async {
    await tester.pumpWidget(const FavoriteImagesApp());

    await tester.tap(find.byIcon(Icons.add_photo_alternate_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Take a photo'), findsOneWidget);
    expect(find.text('Choose from gallery'), findsOneWidget);
  });
}
