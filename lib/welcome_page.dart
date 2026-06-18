import 'package:flutter/material.dart';
import 'main.dart';
import 'dashboard_page.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.lightBlueAccent, Colors.white],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo Icon Modern sebagai ganti gambar
            const Icon(Icons.local_laundry_service_rounded, size: 120, color: Colors.white),
            const SizedBox(height: 20),
            const Text(
              "Teteh Laundry",
              style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white, shadows: [
                Shadow(blurRadius: 10, color: Colors.black26, offset: Offset(2, 2))
              ]),
            ),
            const Text("Bersih, Cepat & Terpercaya", style: TextStyle(fontSize: 16, color: Colors.blueGrey)),
            const SizedBox(height: 80),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.lightBlue,
                    elevation: 5,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  onPressed: () async {
                    globalLoading(context);
                    await Future.delayed(const Duration(seconds: 1));
                    if (context.mounted) {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const DashboardPage()));
                    }
                  },
                  child: const Text("MULAI PESANAN", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}