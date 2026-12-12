import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ===== LISTINGS =====

  /// Ambil semua listing ternak
  Stream<QuerySnapshot> getListings() {
    return _db.collection('listings').snapshots();
  }

  /// Ambil satu listing berdasarkan ID
  Future<DocumentSnapshot> getListing(String id) {
    return _db.collection('listings').doc(id).get();
  }

  /// Simpan listing baru
  Future<void> saveListing({
    required String id,
    required String peternakId,
    required String nama,
    required String jenis,
    required int harga,
    required String bobot,
    required String usia,
    required String peternak,
    required String jarak,
    required String image,
    required bool verified,
  }) {
    return _db.collection('listings').doc(id).set({
      'peternakId': peternakId,
      'nama': nama,
      'jenis': jenis,
      'harga': harga,
      'bobot': bobot,
      'usia': usia,
      'peternak': peternak,
      'jarak': jarak,
      'image': image,
      'verified': verified,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // ===== ORDERS =====

  /// Simpan order baru
  Future<String> saveOrder({
    required String pembeliId,
    required String listingId,
    String? peternakId,
    required int jumlah,
    required String tanggalJadwal,
    required String slot,
    required int dp,
    required int total,
    required String status, // 'pending_dp', 'dp_lunas', 'selesai', 'dibatalkan'
  }) async {
    final docRef = await _db.collection('orders').add({
      'pembeliId': pembeliId,
      'listingId': listingId,
      'peternakId': peternakId,
      'jumlah': jumlah,
      'tanggalJadwal': tanggalJadwal,
      'slot': slot,
      'dp': dp,
      'dpLunas': false,
      'total': total,
      'status': status,
      'createdAt': FieldValue.serverTimestamp(),
    });
    return docRef.id;
  }

  /// Update status DP
  Future<void> updateDpStatus(String orderId, bool dpLunas, String status) {
    return _db.collection('orders').doc(orderId).update({
      'dpLunas': dpLunas,
      'status': status,
    });
  }

  /// Ambil order berdasarkan ID
  Future<DocumentSnapshot> getOrder(String id) {
    return _db.collection('orders').doc(id).get();
  }

  /// Stream order pembeli
  Stream<QuerySnapshot> getOrdersByPembeli(String pembeliId) {
    return _db
        .collection('orders')
        .where('pembeliId', isEqualTo: pembeliId)
        .snapshots();
  }

  // ===== VOUCHERS =====

  /// Simpan voucher baru
  Future<String> saveVoucher({
    required String orderId,
    required String kodeUnik,
    required String qrCode,
    required String status, // 'aktif', 'menunggu_pelunasan', 'siap_diserahterimakan', 'selesai'
  }) async {
    final docRef = await _db.collection('vouchers').add({
      'orderId': orderId,
      'kodeUnik': kodeUnik,
      'qrCode': qrCode,
      'status': status,
      'redeemAt': null,
      'redeemBy': null,
      'createdAt': FieldValue.serverTimestamp(),
    });
    return docRef.id;
  }

  /// Update status voucher saat redeem
  Future<void> redeemVoucher(String voucherId, String peternakId) {
    return _db.collection('vouchers').doc(voucherId).update({
      'status': 'selesai',
      'redeemAt': FieldValue.serverTimestamp(),
      'redeemBy': peternakId,
    });
  }

  /// Ambil voucher berdasarkan ID
  Future<DocumentSnapshot> getVoucher(String id) {
    return _db.collection('vouchers').doc(id).get();
  }

  // ===== PAYMENTS =====

  /// Simpan data pembayaran
  Future<String> savePayment({
    required String orderId,
    required String jenis, // 'dp' or 'pelunasan'
    required int nominal,
    required String vaNumber,
    required String status, // 'pending', 'berhasil', 'gagal'
  }) async {
    final docRef = await _db.collection('payments').add({
      'orderId': orderId,
      'jenis': jenis,
      'nominal': nominal,
      'vaNumber': vaNumber,
      'status': status,
      'createdAt': FieldValue.serverTimestamp(),
    });
    return docRef.id;
  }

  /// Update status pembayaran
  Future<void> updatePaymentStatus(String paymentId, String status) {
    return _db.collection('payments').doc(paymentId).update({
      'status': status,
    });
  }

  // ===== ADMIN =====

  Stream<QuerySnapshot<Map<String, dynamic>>> getAdminListings() {
    return _db.collection('listings').orderBy('createdAt', descending: true).snapshots();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> getAdminUsers() {
    return _db.collection('users').orderBy('createdAt', descending: true).snapshots();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> getAdminOrders() {
    return _db.collection('orders').orderBy('createdAt', descending: true).snapshots();
  }

  Future<void> reviewListing(String id, bool approved) {
    return _db.collection('listings').doc(id).set({
      'verified': approved,
      'adminStatus': approved ? 'approved' : 'rejected',
      'reviewedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<void> reviewUser(String id, bool approved) {
    return _db.collection('users').doc(id).set({
      'verified': approved,
      'adminStatus': approved ? 'approved' : 'rejected',
      'reviewedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  // ===== LISTINGS BY PETERNAK =====

  /// Ambil semua listing milik peternak
  Stream<QuerySnapshot<Map<String, dynamic>>> getListingsByPeternak(String peternakId) {
    return _db.collection('listings').where('peternakId', isEqualTo: peternakId).snapshots();
  }

  Future<void> deleteListing(String id) {
    return _db.collection('listings').doc(id).delete();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> getOrdersByPeternak(String peternakId) {
    return _db.collection('orders').where('peternakId', isEqualTo: peternakId).snapshots();
  }

  Future<void> updateOrderStatus(String orderId, String status) {
    return _db.collection('orders').doc(orderId).update({'status': status, 'updatedAt': FieldValue.serverTimestamp()});
  }
}
