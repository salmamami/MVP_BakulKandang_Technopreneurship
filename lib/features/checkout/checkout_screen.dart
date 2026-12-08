import 'package:bakul_kandang_app/core/routes/app_routes.dart';
import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _metode = 'delivery';
  String _alamat = '';
  String _slot = 'Pagi';
  DateTime _tanggal = DateTime.now().add(const Duration(days: 1));

  @override
  Widget build(BuildContext context) {
    final arguments = ModalRoute.of(context)?.settings.arguments;
    final listing = arguments is Map
        ? Map<String, dynamic>.from(arguments)
        : <String, dynamic>{};
    final id = listing['id']?.toString() ?? '';
    final nama = _value(listing['nama'], 'Ternak');
    final jenis = _value(listing['jenis'], 'Jenis belum dicantumkan');
    final peternak = _value(listing['peternak'], 'Peternak belum dicantumkan');
    final harga = _price(listing['harga']);
    final bobot = _value(listing['bobot'], 'Belum dicantumkan');
    final usia = _value(listing['usia'], 'Belum dicantumkan');
    final dp = harga * 80 ~/ 100;
    final sisa = harga - dp;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('Ringkasan pesanan'),
        backgroundColor: AppColors.surface,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _sectionTitle(context, 'Ternak yang dipilih'),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: _cardDecoration(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(jenis,
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(color: AppColors.primary)),
                      const SizedBox(height: 4),
                      Text(nama, style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 8),
                      Text('Peternak: $peternak'),
                      const SizedBox(height: 4),
                      Text('Bobot: $bobot  •  Usia: $usia'),
                      const SizedBox(height: 12),
                      Text(_formatPrice(harga),
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                  )),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _sectionTitle(context, 'Metode serah terima'),
                const SizedBox(height: 8),
                _MethodTile(
                  title: 'Diantar ke alamat',
                  subtitle: 'Biaya pengiriman dikonfirmasi peternak.',
                  icon: Icons.local_shipping_outlined,
                  selected: _metode == 'delivery',
                  onTap: () => setState(() => _metode = 'delivery'),
                ),
                const SizedBox(height: 8),
                _MethodTile(
                  title: 'Jemput di kandang',
                  subtitle: 'Biaya pengiriman tidak dikenakan.',
                  icon: Icons.agriculture_outlined,
                  selected: _metode == 'pickup',
                  onTap: () => setState(() => _metode = 'pickup'),
                ),
                if (_metode == 'delivery') ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: _cardDecoration(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text('Alamat pengiriman',
                                  style:
                                      Theme.of(context).textTheme.titleMedium),
                            ),
                            TextButton(
                              onPressed: _editAddress,
                              child: Text(_alamat.isEmpty ? 'Tambah' : 'Ubah'),
                            ),
                          ],
                        ),
                        Text(
                          _alamat.isEmpty
                              ? 'Tambahkan alamat lengkap untuk melanjutkan.'
                              : _alamat,
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 24),
                _sectionTitle(context, 'Jadwal serah terima'),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: _cardDecoration(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      OutlinedButton.icon(
                        onPressed: _selectDate,
                        icon: const Icon(Icons.calendar_today_outlined),
                        label: Text(DateFormat('dd/MM/yyyy').format(_tanggal)),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: [
                          ChoiceChip(
                            label: const Text('Pagi'),
                            selected: _slot == 'Pagi',
                            onSelected: (_) => setState(() => _slot = 'Pagi'),
                          ),
                          ChoiceChip(
                            label: const Text('Sore'),
                            selected: _slot == 'Sore',
                            onSelected: (_) => setState(() => _slot = 'Sore'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Jadwal masih perlu dikonfirmasi dengan peternak.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _sectionTitle(context, 'Rincian harga'),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: _cardDecoration(),
                  child: Column(
                    children: [
                      _PriceRow(
                          label: 'Harga ternak', value: _formatPrice(harga)),
                      const Divider(height: 24),
                      _PriceRow(
                        label: 'Biaya pengiriman',
                        value: _metode == 'pickup'
                            ? 'Gratis'
                            : 'Dikonfirmasi peternak',
                      ),
                      const Divider(height: 24),
                      _PriceRow(
                        label: 'Estimasi DP (80% harga ternak)',
                        value: _formatPrice(dp),
                        emphasized: true,
                      ),
                      const SizedBox(height: 8),
                      _PriceRow(
                        label: 'Sisa harga ternak',
                        value: _formatPrice(sisa),
                      ),
                      const SizedBox(height: 12),
                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.info_outline,
                              size: 18, color: AppColors.secondary),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'DP dihitung dari harga ternak saja. Ongkos kirim dan pembayaran belum dikonfirmasi.',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (id.isEmpty) ...[
                  const SizedBox(height: 16),
                  const Text(
                    'Data listing tidak tersedia. Kembali ke detail ternak dan coba lagi.',
                    textAlign: TextAlign.center,
                  ),
                ],
                const SizedBox(height: 24),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(
                  top: BorderSide(color: AppColors.outlineVariant),
                ),
              ),
              child: FilledButton(
                onPressed:
                    id.isEmpty ? null : () => _continue(listing, dp, sisa),
                child: const Text('Lanjut'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _editAddress() async {
    final controller = TextEditingController(text: _alamat);
    final address = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Alamat pengiriman'),
        content: TextField(
          controller: controller,
          autofocus: true,
          minLines: 2,
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: 'Jalan, kelurahan, kecamatan, kota, kode pos',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (address != null && mounted) {
      setState(() => _alamat = address);
    }
  }

  Future<void> _selectDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _tanggal,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date != null && mounted) {
      setState(() => _tanggal = date);
    }
  }

  void _continue(Map<String, dynamic> listing, int dp, int sisa) {
    if (_metode == 'delivery' && _alamat.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Tambahkan alamat pengiriman terlebih dahulu.')),
      );
      return;
    }
    Navigator.pushNamed(
      context,
      AppRoutes.pembayaranDp,
      arguments: {
        ...listing,
        'metodeSerahTerima': _metode,
        'alamatPengiriman': _alamat,
        'tanggalJadwal': DateFormat('yyyy-MM-dd').format(_tanggal),
        'slotJadwal': _slot,
        'dp': dp,
        'sisa': sisa,
        'biayaPengiriman': _metode == 'pickup' ? 0 : null,
      },
    );
  }

  static Widget _sectionTitle(BuildContext context, String title) {
    return Text(title, style: Theme.of(context).textTheme.titleLarge);
  }

  static BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: AppColors.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(16),
    );
  }

  static String _value(dynamic value, String fallback) {
    final text = value?.toString().trim() ?? '';
    return text.isEmpty ? fallback : text;
  }

  static int _price(dynamic value) {
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static String _formatPrice(int price) {
    return NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    ).format(price);
  }
}

class _MethodTile extends StatelessWidget {
  const _MethodTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: selected ? AppColors.primary : AppColors.outlineVariant,
          width: selected ? 2 : 1,
        ),
      ),
      tileColor: AppColors.surfaceContainerLowest,
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Icon(
        selected ? Icons.radio_button_checked : Icons.radio_button_off,
        color: selected ? AppColors.primary : AppColors.outlineVariant,
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  final String label;
  final String value;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final style = emphasized
        ? Theme.of(context).textTheme.titleSmall?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            )
        : Theme.of(context).textTheme.bodyMedium;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: Text(label, style: style)),
        const SizedBox(width: 12),
        Flexible(child: Text(value, textAlign: TextAlign.end, style: style)),
      ],
    );
  }
}
