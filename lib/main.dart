import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MenuUmkmApp());
}

class MenuUmkmApp extends StatelessWidget {
  const MenuUmkmApp({super.key});

  static const _seedColor = Color(0xFF386A54);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pawon Pagi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _seedColor),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system,
      home: const HalamanMenu(),
    );
  }
}

class HalamanMenu extends StatefulWidget {
  const HalamanMenu({super.key});

  @override
  State<HalamanMenu> createState() => _HalamanMenuState();
}

class _HalamanMenuState extends State<HalamanMenu> {
  final Set<String> _menuFavorit = <String>{};
  final GlobalKey _menuSectionKey = GlobalKey();
  String _kategoriDipilih = 'Semua';

  List<_MenuUmkm> get _menuTampil => _kategoriDipilih == 'Semua'
      ? _daftarMenu
      : _daftarMenu
            .where((menu) => menu.kategori == _kategoriDipilih)
            .toList();

  void _tampilkanPesan(String pesan) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(pesan)));
  }

  void _ubahFavorit(_MenuUmkm menu) {
    final sudahFavorit = _menuFavorit.contains(menu.id);

    setState(() {
      if (sudahFavorit) {
        _menuFavorit.remove(menu.id);
      } else {
        _menuFavorit.add(menu.id);
      }
    });

    _tampilkanPesan(
      sudahFavorit
          ? '${menu.nama} dihapus dari favorit.'
          : '${menu.nama} ditambahkan ke favorit.',
    );
  }

  void _bukaMenu() {
    final targetContext = _menuSectionKey.currentContext;
    if (targetContext == null) return;

    Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeInOut,
      alignment: 0.05,
    );
  }

  void _tampilkanJamBuka() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Mampir ke Pawon Pagi',
                style: Theme.of(sheetContext).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.schedule_outlined),
                title: Text('Senin-Sabtu'),
                subtitle: Text('09.00-20.00 WIB'),
              ),
              const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.location_on_outlined),
                title: Text('Medan, Sumatera Utara'),
                subtitle: Text('Pemesanan langsung di gerai'),
              ),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: () => Navigator.pop(sheetContext),
                child: const Text('Mengerti'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _tampilkanRingkasanFavorit() {
    final pesan = _menuFavorit.isEmpty
        ? 'Belum ada menu yang ditandai sebagai favorit.'
        : '${_menuFavorit.length} menu tersimpan sebagai favorit.';
    _tampilkanPesan(pesan);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final menus = _menuTampil;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                Icons.restaurant_menu,
                color: colors.onPrimaryContainer,
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Pawon Pagi'),
                Text(
                  'Dapur rumahan, Medan',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
        backgroundColor: colors.surface,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 112),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _KepalaUsaha(
                    onLihatMenu: _bukaMenu,
                    onJamBuka: _tampilkanJamBuka,
                  ),
                  const SizedBox(height: 28),
                  _JudulBagian(
                    judul: 'Informasi usaha',
                    keterangan: 'Kenali dapur dan waktu terbaik untuk mampir.',
                  ),
                  const SizedBox(height: 12),
                  const _KartuInformasiUsaha(),
                  const SizedBox(height: 30),
                  Container(
                    key: _menuSectionKey,
                    child: _JudulBagian(
                      judul: 'Menu andalan',
                      keterangan:
                          'Dimasak segar setiap hari, pilih yang kamu suka.',
                    ),
                  ),
                  const SizedBox(height: 14),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final kategori in _kategoriMenu)
                          Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              key: ValueKey('filter-$kategori'),
                              label: Text(kategori),
                              selected: _kategoriDipilih == kategori,
                              onSelected: (selected) {
                                if (selected) {
                                  setState(() {
                                    _kategoriDipilih = kategori;
                                  });
                                }
                              },
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  for (final menu in menus) ...[
                    _KartuMenu(
                      menu: menu,
                      isFavorit: _menuFavorit.contains(menu.id),
                      onFavorit: () => _ubahFavorit(menu),
                    ),
                    const SizedBox(height: 10),
                  ],
                  Card(
                    elevation: 0,
                    color: colors.secondaryContainer,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.lightbulb_outline),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Menu dan harga dapat berubah mengikuti '
                              'ketersediaan bahan.',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tampilkanRingkasanFavorit,
        icon: const Icon(Icons.favorite_outline),
        label: Text('Favorit (${_menuFavorit.length})'),
      ),
    );
  }
}

class _KepalaUsaha extends StatelessWidget {
  const _KepalaUsaha({required this.onLihatMenu, required this.onJamBuka});

  final VoidCallback onLihatMenu;
  final VoidCallback onJamBuka;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colors.primary, colors.primary.withAlpha(220)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -24,
            top: -30,
            child: Icon(
              Icons.restaurant,
              size: 170,
              color: colors.onPrimary.withAlpha(24),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Chip(
                  avatar: Icon(
                    Icons.storefront_outlined,
                    size: 17,
                    color: colors.onPrimary,
                  ),
                  label: Text(
                    'UMKM KULINER • MEDAN',
                    style: TextStyle(
                      color: colors.onPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  backgroundColor: colors.onPrimary.withAlpha(24),
                  side: BorderSide.none,
                  visualDensity: VisualDensity.compact,
                ),
                const SizedBox(height: 16),
                Text(
                  'Rasa rumahan,\nselalu dari hati.',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: colors.onPrimary,
                    fontWeight: FontWeight.bold,
                    height: 1.12,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Menu hangat dan segar, langsung dari dapur Pawon Pagi.',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: colors.onPrimary.withAlpha(220),
                  ),
                ),
                const SizedBox(height: 22),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    FilledButton.icon(
                      onPressed: onLihatMenu,
                      style: FilledButton.styleFrom(
                        backgroundColor: colors.onPrimary,
                        foregroundColor: colors.primary,
                      ),
                      icon: const Icon(Icons.restaurant_menu),
                      label: const Text('Jelajahi menu'),
                    ),
                    OutlinedButton.icon(
                      onPressed: onJamBuka,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: colors.onPrimary,
                        side: BorderSide(
                          color: colors.onPrimary.withAlpha(160),
                        ),
                      ),
                      icon: const Icon(Icons.schedule_outlined),
                      label: const Text('Jam buka'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _JudulBagian extends StatelessWidget {
  const _JudulBagian({required this.judul, required this.keterangan});

  final String judul;
  final String keterangan;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          judul,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          keterangan,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _KartuInformasiUsaha extends StatelessWidget {
  const _KartuInformasiUsaha();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      color: colors.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: const Column(
        children: [
          _BarisInformasi(
            ikon: Icons.location_on_outlined,
            judul: 'Lokasi',
            detail: 'Medan, Sumatera Utara',
          ),
          Divider(height: 1, indent: 68, endIndent: 16),
          _BarisInformasi(
            ikon: Icons.shopping_bag_outlined,
            judul: 'Pemesanan',
            detail: 'Langsung di gerai',
          ),
          Divider(height: 1, indent: 68, endIndent: 16),
          _BarisInformasi(
            ikon: Icons.schedule_outlined,
            judul: 'Jam operasional',
            detail: 'Senin-Sabtu, 09.00-20.00 WIB',
          ),
        ],
      ),
    );
  }
}

class _BarisInformasi extends StatelessWidget {
  const _BarisInformasi({
    required this.ikon,
    required this.judul,
    required this.detail,
  });

  final IconData ikon;
  final String judul;
  final String detail;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: colors.primaryContainer,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(ikon, color: colors.onPrimaryContainer, size: 20),
      ),
      title: Text(judul, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(detail),
    );
  }
}

class _KartuMenu extends StatelessWidget {
  const _KartuMenu({
    required this.menu,
    required this.isFavorit,
    required this.onFavorit,
  });

  final _MenuUmkm menu;
  final bool isFavorit;
  final VoidCallback onFavorit;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      color: colors.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: colors.secondaryContainer,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(
                menu.ikon,
                color: colors.onSecondaryContainer,
                size: 28,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    menu.nama,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    menu.harga,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Chip(
                    label: Text(menu.kategori),
                    visualDensity: VisualDensity.compact,
                    labelStyle: Theme.of(context).textTheme.labelSmall,
                    side: BorderSide.none,
                    backgroundColor: colors.surfaceContainerHighest,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 4),
            IconButton.filledTonal(
              key: ValueKey('favorite-${menu.id}'),
              tooltip: isFavorit ? 'Hapus dari favorit' : 'Tambah ke favorit',
              onPressed: onFavorit,
              icon: Icon(
                isFavorit ? Icons.favorite : Icons.favorite_border,
                color: isFavorit ? colors.error : colors.onSecondaryContainer,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuUmkm {
  const _MenuUmkm({
    required this.id,
    required this.nama,
    required this.harga,
    required this.kategori,
    required this.ikon,
  });

  final String id;
  final String nama;
  final String harga;
  final String kategori;
  final IconData ikon;
}

const _kategoriMenu = ['Semua', 'Makanan', 'Camilan', 'Minuman'];

const _daftarMenu = <_MenuUmkm>[
  _MenuUmkm(
    id: 'nasi-bakar',
    nama: 'Nasi Bakar Ayam Kemangi',
    harga: 'Rp18.000',
    kategori: 'Makanan',
    ikon: Icons.rice_bowl,
  ),
  _MenuUmkm(
    id: 'ayam-madu',
    nama: 'Ayam Bakar Madu',
    harga: 'Rp24.000',
    kategori: 'Makanan',
    ikon: Icons.outdoor_grill,
  ),
  _MenuUmkm(
    id: 'tahu-walik',
    nama: 'Tahu Walik',
    harga: 'Rp10.000',
    kategori: 'Camilan',
    ikon: Icons.fastfood_outlined,
  ),
  _MenuUmkm(
    id: 'es-lemon',
    nama: 'Es Teh Lemon',
    harga: 'Rp7.000',
    kategori: 'Minuman',
    ikon: Icons.local_cafe_outlined,
  ),
  _MenuUmkm(
    id: 'pisang-aroma',
    nama: 'Pisang Aroma Cokelat',
    harga: 'Rp9.000',
    kategori: 'Camilan',
    ikon: Icons.bakery_dining_outlined,
  ),
];
