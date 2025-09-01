import 'package:flutter/material.dart';

class PengaturanPage extends StatefulWidget {
  const PengaturanPage({super.key});

  @override
  _PengaturanPageState createState() => _PengaturanPageState();
}

class _PengaturanPageState extends State<PengaturanPage> {
  bool suaraAktif = true;
  bool notifikasiAktif = true;
  bool temaGelap = false;
  String bahasa = 'Indonesia';

  final List<String> daftarBahasa = ['Indonesia', 'Arab', 'Inggris'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF3E0),
      appBar: AppBar(
        title: const Text('Pengaturan'),
        backgroundColor: Colors.orangeAccent,
        leading: const BackButton(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: ListView(
              shrinkWrap: true,
              children: [
                const Text(
                  'Preferensi',
                  style: TextStyle(
                    fontSize: 18,
                    fontFamily: 'Baloo',
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Divider(),

                SwitchListTile(
                  title: const Text(
                    'Suara',
                    style: TextStyle(fontFamily: 'Baloo'),
                  ),
                  subtitle: Text(suaraAktif ? 'Aktif' : 'Mati'),
                  value: suaraAktif,
                  onChanged: (value) {
                    setState(() {
                      suaraAktif = value;
                    });
                  },
                ),

                SwitchListTile(
                  title: const Text(
                    'Notifikasi',
                    style: TextStyle(fontFamily: 'Baloo'),
                  ),
                  subtitle: Text(notifikasiAktif ? 'Aktif' : 'Mati'),
                  value: notifikasiAktif,
                  onChanged: (value) {
                    setState(() {
                      notifikasiAktif = value;
                    });
                  },
                ),

                SwitchListTile(
                  title: const Text(
                    'Tema Gelap',
                    style: TextStyle(fontFamily: 'Baloo'),
                  ),
                  subtitle: Text(temaGelap ? 'Aktif' : 'Nonaktif'),
                  value: temaGelap,
                  onChanged: (value) {
                    setState(() {
                      temaGelap = value;
                    });
                  },
                ),

                const SizedBox(height: 16),
                const Text(
                  'Bahasa',
                  style: TextStyle(
                    fontFamily: 'Baloo',
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: bahasa,
                  icon: const Icon(Icons.language),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.orange[50],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: daftarBahasa.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        style: const TextStyle(fontFamily: 'Baloo'),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      bahasa = value!;
                    });
                  },
                ),

                const Divider(height: 32),
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: const Text(
                    'Tentang Aplikasi',
                    style: TextStyle(fontFamily: 'Baloo'),
                  ),
                  subtitle: const Text('Little Arabee versi 1.0'),
                  onTap: () {
                    showAboutDialog(
                      context: context,
                      applicationName: 'Little Arabee',
                      applicationVersion: '1.0',
                      applicationIcon: const Icon(Icons.star),
                      children: const [
                        Text(
                          'Aplikasi edukatif belajar huruf Arab untuk anak-anak.',
                        ),
                      ],
                    );
                  },
                ),

                const Divider(),
                ListTile(
                  leading: const Icon(Icons.logout),
                  title: const Text(
                    'Keluar',
                    style: TextStyle(fontFamily: 'Baloo'),
                  ),
                  onTap: () {
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
