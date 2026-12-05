import 'package:bakul_kandang_app/core/auth/auth_service.dart';
import 'package:bakul_kandang_app/core/auth/user_session.dart';
import 'package:bakul_kandang_app/core/routes/app_routes.dart';
import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthService _authService = AuthService();
  bool _isLoading = false;
  bool _obscurePassword = true;

  Future<void> _login() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    if (email.isEmpty || password.isEmpty) {
      _showError('Email dan kata sandi harus diisi.');
      return;
    }

    setState(() => _isLoading = true);
    try {
      final credential = await _authService.login(email, password);
      final userId = credential.user?.uid;
      if (userId == null) {
        throw StateError('Akun tidak ditemukan setelah login.');
      }

      final profile = await _authService.getUserData(userId);
      final userData = profile.data() as Map<String, dynamic>?;
      final role = userData?['role'];
      if (role is! String || (role != 'pembeli' && role != 'penjual')) {
        await _authService.logout();
        if (!mounted) return;
        _showError('Profil akun belum lengkap. Silakan hubungi pengelola.');
        return;
      }

      if (!mounted) return;
      UserSession.login(role: role, email: email);
      Navigator.pushReplacementNamed(
        context,
        role == 'penjual' ? AppRoutes.dashboardPeternak : AppRoutes.beranda,
      );
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      final message = switch (error.code) {
        'user-not-found' ||
        'wrong-password' ||
        'invalid-credential' =>
          'Email atau kata sandi salah.',
        'invalid-email' => 'Format email tidak valid.',
        _ => 'Login gagal: ${error.message ?? error.code}',
      };
      _showError(message);
    } catch (error) {
      if (!mounted) return;
      _showError('Login gagal: $error');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: AppColors.error),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.cottage, size: 72, color: AppColors.primary),
                const SizedBox(height: 20),
                Text(
                  'Bakul Kandang',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  'Masuk menggunakan email dan kata sandi yang didaftarkan.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 28),
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.email],
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email_outlined),
                    hintText: 'nama@email.com',
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.password],
                  onSubmitted: (_) {
                    if (!_isLoading) _login();
                  },
                  decoration: InputDecoration(
                    labelText: 'Kata sandi',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      tooltip: _obscurePassword
                          ? 'Tampilkan kata sandi'
                          : 'Sembunyikan kata sandi',
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: FilledButton(
                    onPressed: _isLoading ? null : _login,
                    child: _isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Masuk'),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.registrasi),
                  child: const Text('Belum punya akun? Daftar'),
                ),
                TextButton(
                  onPressed: () {
                    UserSession.logout();
                    Navigator.pushReplacementNamed(context, AppRoutes.beranda);
                  },
                  child: const Text('Lanjut sebagai tamu'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
