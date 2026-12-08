import 'package:bakul_kandang_app/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('asks for local Firebase configuration when it is missing',
      (tester) async {
    await tester.pumpWidget(const BakulKandangApp());

    expect(
      find.textContaining('Konfigurasi Firebase belum tersedia.'),
      findsOneWidget,
    );
  });
}
