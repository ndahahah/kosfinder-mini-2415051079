import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class Kos {
  final int id;
  final String nama;
  final String lokasi;
  final int harga;

  const Kos(this.id, this.nama, this.lokasi, this.harga);
}

const daftarKos = [
  Kos(1, 'Kos Melati', 'Jalan Udayana', 650000),
  Kos(2, 'Kos Cempaka', 'Jalan Ahmad Yani', 800000),
  Kos(3, 'Kos Kamboja', 'Jalan Sudirman', 550000),
  Kos(4, 'Kos Mawar', 'Jalan Dewi Sartika', 700000),
  Kos(5, 'Kos Anggrek', 'Jalan Pramuka', 900000),
  Kos(6, 'Kos Kenanga', 'Jalan Gajah Mada', 600000),
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KosFinder Mini',
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const KosFinderPage(),
    );
  }
}

class KosFinderPage extends StatefulWidget {
  const KosFinderPage({super.key});

  @override
  State<KosFinderPage> createState() => _KosFinderPageState();
}

class _KosFinderPageState extends State<KosFinderPage> {
  String _kataPencarian = '';
  final Set<int> _idFavorit = {};

  void _ubahFavorit(int id) {
    setState(() {
      if (!_idFavorit.add(id)) {
        _idFavorit.remove(id);
      }
    });
  }

  String _formatHarga(int harga) {
    return harga.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final kataPencarian = _kataPencarian.trim().toLowerCase();
    final hasilPencarian = daftarKos.where((kos) {
      return kos.nama.toLowerCase().contains(kataPencarian);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('KosFinder Mini')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Cari nama kos',
                hintText: 'Contoh: Kos Melati',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (nilai) {
                setState(() {
                  _kataPencarian = nilai;
                });
              },
            ),
          ),
          Expanded(
            child: hasilPencarian.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.search_off, size: 48),
                        SizedBox(height: 8),
                        Text('Kos tidak ditemukan'),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                    itemCount: hasilPencarian.length,
                    itemBuilder: (context, index) {
                      final kos = hasilPencarian[index];
                      final isFavorit = _idFavorit.contains(kos.id);

                      return Card(
                        child: ListTile(
                          title: Text(kos.nama),
                          subtitle: Text(
                            '${kos.lokasi}\nRp${_formatHarga(kos.harga)} / bulan',
                          ),
                          isThreeLine: true,
                          trailing: IconButton(
                            tooltip: isFavorit
                                ? 'Hapus dari favorit'
                                : 'Tambah ke favorit',
                            icon: Icon(
                              isFavorit
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: isFavorit ? Colors.red : null,
                            ),
                            onPressed: () => _ubahFavorit(kos.id),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
