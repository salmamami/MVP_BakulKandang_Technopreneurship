import 'dart:typed_data';

import 'package:bakul_kandang_app/core/auth/user_session.dart';
import 'package:bakul_kandang_app/core/services/firestore_service.dart';
import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ListingManagerScreen extends StatefulWidget {
  const ListingManagerScreen({super.key});

  @override
  State<ListingManagerScreen> createState() => _ListingManagerScreenState();
}

class _ListingManagerScreenState extends State<ListingManagerScreen> {
  final _firestore = FirestoreService();

  Future<void> _hapus(String id) async {
    try {
      await _firestore.deleteListing(id);
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Listing dihapus')));
    } catch (_) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Gagal menghapus listing')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final uid = UserSession.uid;
    return Scaffold(
      appBar: AppBar(title: const Text('Hewan Dagang')),
      body: uid == null
          ? const Center(child: Text('Sesi peternak tidak ditemukan'))
          : StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: _firestore.getListingsByPeternak(uid),
              builder: (context, snapshot) {
                if (snapshot.hasError) return const Center(child: Text('Firestore belum aktif atau akses ditolak'));
                if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
                final docs = snapshot.data!.docs;
                if (docs.isEmpty) return const Center(child: Text('Belum ada hewan dagang. Tekan + untuk menambah.'));
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final doc = docs[index];
                    final data = doc.data();
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: _ListingImage(url: data['image']?.toString()),
                        title: Text(data['nama']?.toString() ?? '-'),
                        subtitle: Text('${data['jenis'] ?? '-'} • Rp ${data['harga'] ?? 0}\n${data['adminStatus'] ?? 'Menunggu verifikasi'}'),
                        isThreeLine: true,
                        trailing: PopupMenuButton<String>(
                          onSelected: (value) async {
                            if (value == 'edit') {
                              await Navigator.push(context, MaterialPageRoute(builder: (_) => ListingFormScreen(existing: doc)));
                            } else {
                              await _hapus(doc.id);
                            }
                          },
                          itemBuilder: (_) => const [PopupMenuItem(value: 'edit', child: Text('Edit')), PopupMenuItem(value: 'hapus', child: Text('Hapus'))],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ListingFormScreen())),
        icon: const Icon(Icons.add),
        label: const Text('Tambah hewan'),
      ),
    );
  }
}

class ListingFormScreen extends StatefulWidget {
  final DocumentSnapshot<Map<String, dynamic>>? existing;
  const ListingFormScreen({super.key, this.existing});

  @override
  State<ListingFormScreen> createState() => _ListingFormScreenState();
}

class _ListingFormScreenState extends State<ListingFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nama = TextEditingController();
  final _harga = TextEditingController();
  final _bobot = TextEditingController();
  final _usia = TextEditingController();
  final _jenis = TextEditingController();
  final _picker = ImagePicker();
  Uint8List? _image;
  String? _imageName;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final d = widget.existing?.data();
    _nama.text = d?['nama']?.toString() ?? '';
    _harga.text = d?['harga']?.toString() ?? '';
    _bobot.text = d?['bobot']?.toString() ?? '';
    _usia.text = d?['usia']?.toString() ?? '';
    _jenis.text = d?['jenis']?.toString() ?? '';
  }

  @override
  void dispose() {
    for (final c in [_nama, _harga, _bobot, _usia, _jenis]) c.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final file = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 82);
    if (file == null) return;
    setState(() async {
      _image = await file.readAsBytes();
      _imageName = file.name;
    });
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate() || UserSession.uid == null) return;
    setState(() => _saving = true);
    try {
      var imageUrl = widget.existing?.data()?['image']?.toString() ?? '';
      if (_image != null) {
        final ref = FirebaseStorage.instance.ref('listings/${UserSession.uid}/${DateTime.now().millisecondsSinceEpoch}_${_imageName ?? 'foto.jpg'}');
        await ref.putData(_image!, SettableMetadata(contentType: 'image/jpeg'));
        imageUrl = await ref.getDownloadURL();
      }
      await FirestoreService().saveListing(
        id: widget.existing?.id ?? FirebaseFirestore.instance.collection('listings').doc().id,
        peternakId: UserSession.uid!,
        nama: _nama.text.trim(),
        jenis: _jenis.text.trim(),
        harga: int.parse(_harga.text.replaceAll('.', '').replaceAll(',', '')),
        bobot: _bobot.text.trim(),
        usia: _usia.text.trim(),
        peternak: UserSession.userEmail ?? 'Peternak',
        jarak: '-',
        image: imageUrl,
        verified: false,
      );
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal menyimpan: $e')));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.existing == null ? 'Tambah Hewan' : 'Edit Hewan')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            OutlinedButton.icon(onPressed: _pickImage, icon: const Icon(Icons.photo_library), label: Text(_image == null ? 'Pilih foto' : 'Foto dipilih')),
            const SizedBox(height: 16),
            _field(_nama, 'Nama hewan'),
            _field(_jenis, 'Jenis, contoh: Sapi'),
            _field(_harga, 'Harga', number: true),
            _field(_bobot, 'Bobot'),
            _field(_usia, 'Usia'),
            const SizedBox(height: 12),
            SizedBox(height: 48, child: ElevatedButton(onPressed: _saving ? null : _simpan, child: _saving ? const CircularProgressIndicator() : const Text('Simpan listing'))),
          ],
        ),
      ),
    );
  }

  Widget _field(TextEditingController controller, String label, {bool number = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: number ? TextInputType.number : TextInputType.text,
        validator: (value) => value == null || value.trim().isEmpty ? '$label wajib diisi' : null,
        decoration: InputDecoration(labelText: label),
      ),
    );
  }
}

class _ListingImage extends StatelessWidget {
  final String? url;
  const _ListingImage({this.url});

  @override
  Widget build(BuildContext context) {
    if (url == null || url!.isEmpty) return const CircleAvatar(child: Icon(Icons.pets));
    return CircleAvatar(backgroundImage: NetworkImage(url!));
  }
}
