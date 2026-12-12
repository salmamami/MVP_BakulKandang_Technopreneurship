import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/firebase_core_platform_interface.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:bakul_kandang_app/features/pesanan/pesanan_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  TestFirebaseCoreHostApi.setup(_MockFirebaseCoreHostApi());

  testWidgets('halaman pesanan menampilkan status login dan tab riwayat',
      (WidgetTester tester) async {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: 'test-api-key',
        appId: '1:123:android:123',
        messagingSenderId: '123',
        projectId: 'test-project',
      ),
    );
    await tester.pumpWidget(
      MaterialApp(theme: appTheme, home: const PesananScreen()),
    );

    expect(find.text('Pesanan Saya'), findsOneWidget);
    expect(find.text('Masuk untuk melihat pesanan'), findsOneWidget);

    await tester.tap(find.text('Riwayat'));
    await tester.pump();
    expect(find.text('Masuk untuk melihat pesanan'), findsOneWidget);
  });
}

class _MockFirebaseCoreHostApi implements TestFirebaseCoreHostApi {
  @override
  Future<PigeonInitializeResponse> initializeApp(
    String appName,
    PigeonFirebaseOptions initializeAppRequest,
  ) async {
    return PigeonInitializeResponse(
      name: appName,
      options: _options,
      pluginConstants: {},
    );
  }

  @override
  Future<List<PigeonInitializeResponse?>> initializeCore() async {
    return [
      PigeonInitializeResponse(
        name: defaultFirebaseAppName,
        options: _options,
        pluginConstants: {},
      ),
    ];
  }

  @override
  Future<PigeonFirebaseOptions> optionsFromResource() async => _options;

  static final _options = PigeonFirebaseOptions(
    apiKey: 'test-api-key',
    appId: '1:123:android:123',
    messagingSenderId: '123',
    projectId: 'test-project',
  );
}
