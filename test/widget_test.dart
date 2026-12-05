import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bakul_kandang_app/features/voucher/voucher_screen.dart';

void main() {
  testWidgets('Voucher screen builds', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: VoucherScreen(),
      ),
    );

    expect(find.text('Voucher Ternak'), findsOneWidget);
  });
}
