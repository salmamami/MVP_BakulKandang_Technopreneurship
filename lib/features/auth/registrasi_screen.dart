import 'package:bakul_kandang_app/core/auth/auth_service.dart';
import 'package:bakul_kandang_app/core/auth/user_session.dart';
import 'package:bakul_kandang_app/core/routes/app_routes.dart';
import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class RegistrasiScreen extends StatefulWidget {
  const RegistrasiScreen({super.key});

  @override
  State<RegistrasiScreen> createState() => _RegistrasiScreenState();
}

class _RegistrasiScreenState extends State<RegistrasiScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthService _authService = AuthService();
  String _selectedRole = 'pembeli';
  bool _isLoading = false;
  bool _obscurePassword = true;

  Future<void> _daftar() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    if (email.isEmpty || password.isEmpty) {
      _showError('Email dan kata sandi harus diisi.');
      return;
    }
    if (password.length < 6) {
      _showError('Kata sandi harus terdiri dari minimal 6 karakter.');
      return;
    }
    if (_selectedRole == 'penjual') {
      _showError(
        'Pendaftaran peternak belum tersedia karena unggah dokumen belum aktif.',
      );
      return;
    }

    setState(() => _isLoading = true);
    try {
      final credential = await _authService.register(email, password);
      final userId = credential.user?.uid;
      if (userId == null) {
        throw StateError('Akun tidak ditemukan setelah pendaftaran.');
      }
      await _authService.saveUserData(
        uid: userId,
        email: email,
        role: 'pembeli',
      );
      if (!mounted) return;
      UserSession.login(role: 'pembeli', email: email);
      Navigator.pushReplacementNamed(context, AppRoutes.beranda);
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      final message = switch (error.code) {
        'email-already-in-use' => 'Email sudah terdaftar.',
        'weak-password' => 'Kata sandi terlalu lemah.',
        'invalid-email' => 'Format email tidak valid.',
        _ => 'Pendaftaran gagal: ${error.message ?? error.code}',
      };
      _showError(message);
    } catch (error) {
      if (!mounted) return;
      _showError('Pendaftaran gagal: $error');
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
    final isSeller = _selectedRole == 'penjual';

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('Daftar akun'),
        backgroundColor: AppColors.surface,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Column(
              children: [
                const Icon(Icons.person_add_outlined,
                    size: 72, color: AppColors.primary),
                const SizedBox(height: 20),
                Text('Buat akun baru',
                    style: Theme.of(context).textTheme.headlineLarge),
                const SizedBox(height: 8),
                Text(
                  'Gunakan email yang aktif dan buat kata sandi sendiri.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 24),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: 'pembeli',
                      label: Text('Pembeli'),
                      icon: Icon(Icons.shopping_bag_outlined),
                    ),
                    ButtonSegment(
                      value: 'penjual',
                      label: Text('Peternak'),
                      icon: Icon(Icons.agriculture_outlined),
                    ),
                  ],
                  selected: {_selectedRole},
                  onSelectionChanged: (selection) =>
                      setState(() => _selectedRole = selection.first),
                ),
                const SizedBox(height: 24),
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.newUsername],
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
                  autofillHints: const [AutofillHints.newPassword],
                  decoration: InputDecoration(
                    labelText: 'Kata sandi',
                    helperText: 'Minimal 6 karakter',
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
                if (isSeller) ...[
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.info_outline,
                            color: AppColors.secondary, size: 20),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Pendaftaran peternak belum tersedia. Verifikasi dokumen belum terhubung, jadi akun peternak belum dapat dibuat dari aplikasi.',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: FilledButton(
                    onPressed: _isLoading || isSeller ? null : _daftar,
                    child: _isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(isSeller
                            ? 'Pendaftaran peternak belum tersedia'
                            : 'Daftar sebagai pembeli'),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Kembali ke masuk'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
