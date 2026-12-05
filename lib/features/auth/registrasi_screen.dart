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
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nomorController = TextEditingController();
  final _lokasiController = TextEditingController();
  String _selectedRole = 'pembeli'; // 'pembeli' or 'penjual'
  bool _isLoading = false;
  bool _ktpUploaded = false;
  bool _peternakanUploaded = false;
  final AuthService _authService = AuthService();

  Future<void> _daftar() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    if (email.isEmpty || password.isEmpty) return;
    if (_selectedRole == 'penjual') {
      if (_nomorController.text.isEmpty ||
          _lokasiController.text.isEmpty ||
          !_ktpUploaded ||
          !_peternakanUploaded) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Lengkapi semua data penjual: nomor, KTP, foto peternakan, lokasi'),
          ),
        );
        return;
      }
    }
    setState(() => _isLoading = true);
    try {
      final userCredential = await _authService.register(email, password);
      if (!mounted) return;
      // Simpan data pengguna ke Firestore
      await _authService.saveUserData(
        uid: userCredential.user!.uid,
        email: email,
        role: _selectedRole,
        nomorHp: _nomorController.text.trim(),
        lokasiPeternakan: _lokasiController.text.trim(),
        ktpUploaded: _ktpUploaded,
        peternakanUploaded: _peternakanUploaded,
      );
      UserSession.login(role: _selectedRole, email: email);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _selectedRole == 'penjual'
                ? 'Akun penjual berhasil dibuat. Email: $email, Password default: admin1234'
                : 'Akun pembeli berhasil dibuat',
          ),
        ),
      );
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      String message = 'Daftar gagal';
      if (e.code == 'email-already-in-use') {
        message = 'Email sudah terdaftar';
      } else if (e.code == 'weak-password') {
        message = 'Kata sandi terlalu lemah';
      } else if (e.code == 'invalid-email') {
        message = 'Email tidak valid';
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.red),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Daftar gagal: $e'), backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  List<Widget> _buildPenjualFields() {
    return [
      const SizedBox(height: 16),
      TextField(
        controller: _nomorController,
        keyboardType: TextInputType.phone,
        decoration: const InputDecoration(
          labelText: 'Nomor HP',
          prefixIcon: Icon(Icons.phone),
          hintText: 'Contoh: 08123456789',
        ),
      ),
      const SizedBox(height: 16),
      TextField(
        controller: _lokasiController,
        decoration: const InputDecoration(
          labelText: 'Lokasi Peternakan',
          prefixIcon: Icon(Icons.location_on),
          hintText: 'Contoh: Kalibawang, Kulon Progo',
        ),
      ),
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(
            child: _UploadBox(
              label: 'Foto KTP',
              uploaded: _ktpUploaded,
              onTap: () => setState(() => _ktpUploaded = !_ktpUploaded),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _UploadBox(
              label: 'Foto Peternakan',
              uploaded: _peternakanUploaded,
              onTap: () => setState(() => _peternakanUploaded = !_peternakanUploaded),
            ),
          ),
        ],
      ),
      const SizedBox(height: 16),
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            const Icon(Icons.info, color: AppColors.primary, size: 16),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Email aplikasi akan dibuat otomatis sebagai ${_emailController.text.split('@').first}@bakul.com',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.primary),
              ),
            ),
          ],
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('Daftar Akun'),
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.person_add, size: 80, color: AppColors.primary),
            const SizedBox(height: 24),
            Text(
              'Buat Akun Baru',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Isi data dengan lengkap dan benar',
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
                hintText: 'Masukkan email Anda',
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Kata Sandi',
                prefixIcon: Icon(Icons.lock),
                hintText: 'Minimal 6 karakter',
              ),
            ),
            ..._buildPenjualFields(),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _daftar,
                child: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Daftar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UploadBox extends StatelessWidget {
  final String label;
  final bool uploaded;
  final VoidCallback onTap;
  const _UploadBox({required this.label, required this.uploaded, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: uploaded ? AppColors.primary.withOpacity(0.1) : AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: uploaded ? AppColors.primary : AppColors.outlineVariant,
          width: uploaded ? 2 : 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(uploaded ? Icons.check_circle : Icons.cloud_upload,
                color: uploaded ? AppColors.primary : AppColors.onSurfaceVariant, size: 28),
            const SizedBox(height: 4),
            Text(label,
                style: TextStyle(
                  fontSize: 10,
                  color: uploaded ? AppColors.primary : AppColors.onSurfaceVariant,
                  fontWeight: FontWeight.bold,
                )),
          ],
        ),
      ),
    );
  }
}
