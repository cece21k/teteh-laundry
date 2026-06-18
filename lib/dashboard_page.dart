import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'main.dart';
import 'riwayat_page.dart';
import 'welcome_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final namaController = TextEditingController();
  final beratController = TextEditingController();
  String layanan = 'Cuci Biasa';

  // Fungsi untuk menampilkan e-Receipt dalam bentuk Dialog
  void tampilkanReceipt(Map data) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Center(child: Text("E-Receipt Teteh Laundry", style: TextStyle(fontWeight: FontWeight.bold))),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Divider(),
            Text("Tanggal: ${data['tanggal']}"),
            Text("Nama: ${data['nama']}"),
            Text("Layanan: ${data['layanan']}"),
            Text("Berat: ${data['berat']} Kg"),
            const Divider(),
            Text("Total Bayar: Rp ${data['total']}", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
            const SizedBox(height: 10),
            const Center(child: Text("Terima kasih sudah mencuci di sini!", style: TextStyle(fontStyle: FontStyle.italic, fontSize: 12))),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("TUTUP")),
        ],
      ),
    );
  }

  Future<void> simpanPesanan() async {
  if (namaController.text.isEmpty || beratController.text.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Mohon isi semua data!"))
    );
    return;
  }

  globalLoading(context);

  try {
    int hargaPerKg = (layanan == 'Cuci Biasa') ? 5000 : (layanan == 'Cuci + Setrika' ? 7000 : 10000);
    double berat = double.parse(beratController.text);
    
    Map<String, dynamic> dataPesanan = {
      'nama': namaController.text,
      'layanan': layanan,
      'berat': berat,
      'total': berat * hargaPerKg,
      'tanggal': DateFormat('dd MMM yyyy, HH:mm').format(DateTime.now()),
      'timestamp': FieldValue.serverTimestamp(), // Untuk mengurutkan riwayat
    };

    // KIRIM DATA KE FIREBASE ONLINE
    await FirebaseFirestore.instance.collection('pesanan').add(dataPesanan);

    if (mounted) {
      Navigator.pop(context); // Tutup loading
      namaController.clear();
      beratController.clear();
      tampilkanReceipt(dataPesanan); // Munculkan e-receipt
    }
  } catch (e) {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Gagal simpan online: $e"))
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Teteh Laundry"),
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
        // Tambahkan tombol Keluar/Logout di kiri
        leading: IconButton(
          icon: const Icon(Icons.logout),
          onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const WelcomePage())),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const RiwayatPage())),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(Icons.local_laundry_service_outlined, size: 60, color: Colors.lightBlue),
            const SizedBox(height: 20),
            TextField(controller: namaController, decoration: const InputDecoration(labelText: "Nama Pelanggan", border: OutlineInputBorder())),
            const SizedBox(height: 15),
            TextField(controller: beratController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Berat (Kg)", border: OutlineInputBorder())),
            const SizedBox(height: 15),
            DropdownButtonFormField<String>(
              value: layanan,
              decoration: const InputDecoration(border: OutlineInputBorder(), labelText: "Jenis Layanan"),
              items: ['Cuci Biasa', 'Cuci + Setrika', 'Express'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => setState(() => layanan = v!),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.lightBlue, foregroundColor: Colors.white),
                onPressed: simpanPesanan,
                child: const Text("HITUNG & SIMPAN", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}