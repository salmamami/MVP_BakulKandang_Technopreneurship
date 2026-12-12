import 'dart:async';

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
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String _selectedRole = 'pembeli'; // 'pembeli', 'penjual', or 'admin'
  bool _isLoading = false;
  final AuthService _authService = AuthService();

  Future<void> _login() async {
    final input = _emailController.text.trim();
    final password = _passwordController.text.trim();
    final email = AuthService.normalizeEmail(input);
    if (input.isEmpty || password.isEmpty) {
      _showError('Email dan kata sandi harus diisi');
      return;
    }
    setState(() => _isLoading = true);
    try {
      await _authService.login(email, password).timeout(const Duration(seconds: 20));
      if (!mounted) return;
      final isAdmin = email == 'admin@bakul.com';
      UserSession.login(
        role: isAdmin ? 'admin' : _selectedRole,
        email: email,
        userId: _authService.currentUser?.uid,
      );
      if (isAdmin) {
        Navigator.pushReplacementNamed(context, AppRoutes.admin);
      } else if (_selectedRole == 'penjual') {
        Navigator.pushReplacementNamed(context, AppRoutes.dashboardPeternak);
      } else {
        Navigator.pushReplacementNamed(context, AppRoutes.beranda);
      }
    } on TimeoutException {
      _showError('Login timeout. Cek koneksi lalu coba lagi.');
    } on FirebaseAuthException catch (e) {
      String message;
      if (e.code == 'user-not-found') {
        message = 'Email tidak terdaftar';
      } else if (e.code == 'wrong-password' ||
          e.code == 'invalid-credential') {
        message = 'Email atau kata sandi salah';
      } else if (e.code == 'invalid-email') {
        message = 'Email tidak valid';
      } else if (e.code == 'configuration-not-found' ||
          e.code == 'operation-not-allowed') {
        message = 'Email/Password belum aktif di Firebase Console';
      } else if (e.code == 'network-request-failed') {
        message = 'Koneksi internet bermasalah';
      } else if (e.code == 'too-many-requests') {
        message = 'Terlalu banyak percobaan, coba lagi nanti';
      } else {
        message = 'Login gagal (${e.code})';
      }
      _showError(message);
    } catch (e) {
      _showError('Login gagal: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.cottage, size: 80, color: AppColors.primary),
              const SizedBox(height: 24),
              Text(
                'Bakul Kandang',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'Masuk ke akun Anda',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 32),
              // Role selector
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedRole = 'pembeli'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: _selectedRole == 'pembeli'
                                ? AppColors.primary
                                : AppColors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Pembeli',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: _selectedRole == 'pembeli'
                                  ? Colors.white
                                  : AppColors.onSurfaceVariant,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedRole = 'penjual'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: _selectedRole == 'penjual'
                                ? AppColors.primary
                                : AppColors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Penjual',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: _selectedRole == 'penjual'
                                  ? Colors.white
                                  : AppColors.onSurfaceVariant,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email),
                  hintText: 'Contoh: nama@bakul.com',
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Kata Sandi',
                  prefixIcon: Icon(Icons.lock),
                  hintText: 'Masukkan kata sandi Anda',
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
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
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, AppRoutes.registrasi),
                child: const Text('Daftar akun baru'),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.beranda),
                child: const Text('Masuk sebagai tamu'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
