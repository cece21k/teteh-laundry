import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; 

class RiwayatPage extends StatelessWidget {
  const RiwayatPage({super.key});

  void lihatReceipt(BuildContext context, Map data) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Center(child: Text("E-Receipt", style: TextStyle(fontWeight: FontWeight.bold))),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Tanggal: ${data['tanggal']}"),
            Text("Nama: ${data['nama']}"),
            Text("Layanan: ${data['layanan']}"),
            Text("Berat: ${data['berat']} Kg"),
            const Divider(),
            Text("Total Bayar: Rp ${data['total']}", 
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("KEMBALI")),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Riwayat Pesanan Online")),
      // StreamBuilder akan otomatis update layar kalau ada data baru di Firebase
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('pesanan')
            .orderBy('timestamp', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) return const Center(child: Text("Terjadi kesalahan"));
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final dataRiwayat = snapshot.data!.docs;

          if (dataRiwayat.isEmpty) {
            return const Center(child: Text("Belum ada riwayat transaksi online."));
          }

          return ListView.builder(
            itemCount: dataRiwayat.length,
            itemBuilder: (context, index) {
              final item = dataRiwayat[index].data() as Map<String, dynamic>;
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                child: ListTile(
                  onTap: () => lihatReceipt(context, item),
                  leading: const CircleAvatar(child: Icon(Icons.cloud_done)),
                  title: Text(item['nama'] ?? '-', style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("${item['layanan']} - ${item['tanggal']}"),
                  trailing: const Icon(Icons.chevron_right),
                ),
              );
            },
          );
        },
      ),
    );
  }
}