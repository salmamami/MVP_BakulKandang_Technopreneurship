import 'package:bakul_kandang_app/core/auth/user_session.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// "yudi" -> "yudi@bakul.com", email lengkap dibiarkan.
  static String normalizeEmail(String input) {
    final value = input.trim();
    return value.contains('@') ? value : '$value@bakul.com';
  }

  /// Login dengan email dan password
  Future<UserCredential> login(String email, String password) async {
    return await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  /// Register dengan email dan password
  Future<UserCredential> register(String email, String password) async {
    return await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  /// Simpan data pengguna ke Firestore
  Future<void> saveUserData({
    required String uid,
    required String email,
    required String role, // 'pembeli' or 'penjual'
    String? nomorHp,
    String? lokasiPeternakan,
    bool? ktpUploaded,
    bool? peternakanUploaded,
  }) async {
    await _firestore.collection('users').doc(uid).set({
      'email': email,
      'role': role,
      'nomorHp': nomorHp,
      'lokasiPeternakan': lokasiPeternakan,
      'ktpUploaded': ktpUploaded,
      'peternakanUploaded': peternakanUploaded,
      'createdAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  /// Ambil data pengguna dari Firestore
  Future<DocumentSnapshot> getUserData(String uid) async {
    return await _firestore.collection('users').doc(uid).get();
  }

  /// Logout
  Future<void> logout() async {
    UserSession.logout();
    await _auth.signOut();
  }

  /// Stream auth state changes
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// User yang sedang login
  User? get currentUser => _auth.currentUser;
}
