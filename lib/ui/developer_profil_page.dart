import 'package:flutter/material.dart';

class DeveloperProfilePage extends StatelessWidget {
  const DeveloperProfilePage({super.key});

  // ================= DATA 6 PROFIL =================
  final List<Map<String, String>> developers = const [
    {
      'nama': 'Rizky Maulana Dzuhry',
      'nim': '19230177',
      'kelas': '19.5E.01',
      'matkul': 'Mobile Programming',
      'foto': 'assets/Rizkymaulana.png',
    },
    {
      'nama': 'Dian Srikandi',
      'nim': '19230322',
      'kelas': '19.5E.01',
      'matkul': 'Mobile Programming',
      'foto': 'assets/Diansrikandi.png',
    },
    {
      'nama': 'Nasywa Mutia',
      'nim': '19230799',
      'kelas': '19.5E.01',
      'matkul': 'Mobile Programming',
      'foto': 'assets/Nasywamutia.png',
    },
    {
      'nama': 'Septiana Girsang',
      'nim': '19230933',
      'kelas': '19.5E.01',
      'matkul': 'Mobile Programming',
      'foto': 'assets/septianagirsang.png',
    },
    {
      'nama': 'Mohamad Andi Budiono',
      'nim': '19231256',
      'kelas': '19.5E.01',
      'matkul': 'Mobile Programming',
      'foto': 'assets/Andibudiono.png',
    },
    {
      'nama': 'Muhammad Ryan',
      'nim': '19232206',
      'kelas': '19.5E.01',
      'matkul': 'Mobile Programming',
      'foto': 'assets/bsi.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Pembuat Aplikasi'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: developers.length,
        itemBuilder: (context, index) {
          final dev = developers[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ================= FOTO =================
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      dev['foto']!,
                      width: 120,
                      height: 150,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(width: 16),

                  // ================= DATA DIRI =================
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _InfoRow(label: 'Nama', value: dev['nama']!),
                        _InfoRow(label: 'NIM', value: dev['nim']!),
                        _InfoRow(label: 'Kelas', value: dev['kelas']!),
                        _InfoRow(label: 'Mata Kuliah', value: dev['matkul']!),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ================= WIDGET BANTU =================
class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          SizedBox(
            width: 95,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          const Text(':  '),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }
}
