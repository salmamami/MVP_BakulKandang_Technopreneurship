import 'package:bakul_kandang_app/features/checkout/pembayaran_dp_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('payment page shows the selected listing and unavailable status',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    settings: const RouteSettings(
                      arguments: {
                        'nama': 'Kambing PE',
                        'harga': 3850000,
                        'dp': 3080000,
                        'metodeSerahTerima': 'pickup',
                      },
                    ),
                    builder: (_) => const PembayaranDpScreen(),
                  ),
                );
              },
              child: const Text('Buka pembayaran'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Buka pembayaran'));
    await tester.pumpAndSettle();

    expect(find.text('Kambing PE'), findsOneWidget);
    expect(find.text('Rp 3.080.000'), findsOneWidget);
    expect(find.text('Pembayaran belum tersedia'), findsOneWidget);
    expect(find.text('8870812345678901'), findsNothing);
  });
}
