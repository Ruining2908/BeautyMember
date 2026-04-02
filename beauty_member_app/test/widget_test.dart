import 'package:beauty_member_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('beauty member flow switches between home and redeem screens', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const BeautyMemberApp());

    expect(find.text('Luna Beauty Club'), findsOneWidget);
    expect(find.text('Member privileges'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.redeem_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Redeem Reward'), findsOneWidget);
    expect(find.text('Rose Renewal Elixir'), findsOneWidget);
    expect(find.text('Redeem Now'), findsOneWidget);
  });
}
