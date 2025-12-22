import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class PosisiDiinginkanPage extends StatefulWidget {
  const PosisiDiinginkanPage({Key? key}) : super(key: key);

  @override
  State<PosisiDiinginkanPage> createState() => _PosisiDiinginkanPageState();
}

class _PosisiDiinginkanPageState extends State<PosisiDiinginkanPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController posisiController = TextEditingController();

  List<Map<String, dynamic>> posisiList = [];
  final dbHelper = DatabaseHelper.instance;

  @override
  void initState() {
    super.initState();
    _loadPosisi();
  }

  Future<void> _loadPosisi() async {
    final data = await dbHelper.getAllPosisi();
    setState(() {
      posisiList = data;
    });
  }

  Future<void> _tambahPosisi() async {
    if (_formKey.currentState!.validate()) {
      await dbHelper.insertPosisi(posisiController.text);
      posisiController.clear();
      _loadPosisi();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Posisi berhasil ditambahkan")),
      );
    }
  }

  Future<void> _hapusPosisi(int id) async {
    await dbHelper.deletePosisi(id);
    _loadPosisi();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Posisi berhasil dihapus")));
  }

  /// ================================
  /// SIMPAN KE PROFIL
  /// ================================
  Future<void> _simpanKeProfil() async {
    if (posisiList.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Tidak ada posisi untuk disimpan")),
      );
      return;
    }

    // Ambil posisi paling baru
    final posisiTerakhir = posisiList.first['nama_posisi'];

    // Simpan ke DB versi lama (satu baris saja untuk profil)
    await dbHelper.insertOrUpdatePosisiDiinginkan(posisiTerakhir);

    // Kirim balik ke halaman profil
    Navigator.pop(context, {'posisi': posisiTerakhir});

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Posisi berhasil disimpan ke profil")),
    );
  }

  @override
  void dispose() {
    posisiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Posisi Diinginkan"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
        actions: [
          TextButton(
            onPressed: _simpanKeProfil,
            child: const Text(
              "Simpan",
              style: TextStyle(
                color: Colors.blue,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: posisiController,
                    decoration: InputDecoration(
                      labelText: "Posisi Diinginkan",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    validator: (value) => value == null || value.isEmpty
                        ? "Tidak boleh kosong"
                        : null,
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _tambahPosisi,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        backgroundColor: Colors.blue,
                      ),
                      child: const Text(
                        "Tambah Posisi",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            const Text(
              "Daftar Posisi Diinginkan",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: posisiList.isEmpty
                  ? const Center(
                      child: Text(
                        "Belum ada posisi...",
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: posisiList.length,
                      itemBuilder: (context, index) {
                        final item = posisiList[index];

                        return Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 2,
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            title: Text(
                              item["nama_posisi"] ?? "",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _hapusPosisi(item["id"]),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
