import 'package:bakul_kandang_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('empty app shell builds', (tester) async {
    await tester.pumpWidget(const BakulKandangApp());

    expect(find.byType(Scaffold), findsOneWidget);
  });
}
