# Halaman Menu UMKM Pawon Pagi

Aplikasi Flutter satu halaman untuk usaha kuliner fiktif **Pawon Pagi** di
Medan. Pengunjung dapat melihat informasi usaha, memilih menu berdasarkan
kategori, dan menyimpan menu favorit.

## Identitas

- Nama: Zevan Irfandi Surbakti
- NIM: 4241250021
- Kelas: PSIK24C
- Program Studi: Ilmu Komputer

## Fitur

- Tema Material 3 dari satu seed color, dengan mode terang dan gelap mengikuti
  pengaturan sistem.
- Bagian kepala menampilkan identitas Pawon Pagi, deskripsi, dan tombol untuk
  menuju menu atau melihat jam buka.
- Kartu informasi usaha menampilkan lokasi, pemesanan, dan jam operasional.
- Lima menu dengan nama, harga, kategori, dan ikon.
- Filter menu berdasarkan kategori makanan, camilan, atau minuman.
- Ikon favorit pada setiap menu dapat diubah; SnackBar memberi umpan balik.
- Tombol **Favorit** menampilkan jumlah menu yang disimpan.
- Tata letak responsif dengan kartu, ikon, dan jarak yang nyaman dibaca.

## Tangkapan Layar

Simpan screenshot aplikasi pada mode terang dan gelap di folder `screenshots`.

Mode terang | Mode gelap
--- | ---
<img width="1901" height="895" alt="image" src="https://github.com/user-attachments/assets/9ef85251-e3b1-4888-b0a4-46dd9c6c01b5" />
 <img width="1911" height="900" alt="image" src="https://github.com/user-attachments/assets/11ad73ef-49cb-43a0-99ef-04283797419b" />

## Diagram Widget Tree

`(S)` = `StatelessWidget`, `(F)` = `StatefulWidget`

```text
MenuUmkmApp (S)
└─ MaterialApp [tema Material 3, mode terang/gelap]
   └─ HalamanMenu (F)
      └─ Scaffold
         ├─ AppBar [identitas Pawon Pagi]
         ├─ SafeArea
         │  └─ Center > ConstrainedBox > SingleChildScrollView
         │     └─ Column
         │        ├─ _KepalaUsaha (S)
         │        │  ├─ Hero usaha dan Chip kategori
         │        │  └─ FilledButton + OutlinedButton
         │        ├─ _JudulBagian (S) [informasi usaha]
         │        ├─ _KartuInformasiUsaha (S)
         │        │  └─ _BarisInformasi (S) x3
         │        ├─ _JudulBagian (S) [menu andalan]
         │        ├─ ChoiceChip kategori
         │        └─ _KartuMenu (S) x5
         │           └─ Ikon, nama, harga, Chip, IconButton favorit
         └─ FloatingActionButton.extended [ringkasan favorit]
```

## Penjelasan Arsitektur dan Pemilihan Stateless/Stateful

`MenuUmkmApp`, `_KepalaUsaha`, `_JudulBagian`, `_KartuInformasiUsaha`,
`_BarisInformasi`, dan `_KartuMenu` menggunakan `StatelessWidget` karena
tampilannya berasal dari konfigurasi atau data yang diterima. `HalamanMenu`
menggunakan `StatefulWidget` untuk menyimpan daftar favorit dan kategori menu
yang dipilih.

Saat ikon hati ditekan atau kategori dipilih, `setState()` memperbarui state
halaman. Kartu menu kemudian menampilkan ikon favorit dan daftar yang sesuai
dengan filter. Widget tree menggambarkan susunan widget, element tree
menghubungkan widget dengan posisinya dan menyimpan state, sedangkan render
tree mengatur layout serta proses menggambar. Warna antarmuka menggunakan
`Theme.of(context).colorScheme` agar menyesuaikan mode terang dan gelap.

## Cara Menjalankan

Jalankan perintah berikut dari folder project:

```powershell
flutter pub get
flutter run -d chrome
```

## Pengujian

Jalankan analisis dan widget test:

```powershell
flutter analyze
flutter test
```

Widget test memeriksa aksi menandai menu sebagai favorit dan filter kategori
yang hanya menampilkan menu sesuai pilihan.

## Pernyataan Penggunaan AI

Copilot digunakan sebagai alat bantu dalam penyusunan kode dan dokumentasi.
Isi aplikasi dan dokumentasi disesuaikan dengan project Pawon Pagi; pastikan
semua bagian dipahami dan pernyataan ini sesuai dengan proses pengerjaan.
