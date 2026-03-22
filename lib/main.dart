import 'package:flutter/material.dart';

void main() {
  runApp(const TugasUtsApp());
}

class TugasUtsApp extends StatelessWidget {
  const TugasUtsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BRImo UI ',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const BerandaBriPage(),
    );
  }
}

class BerandaBriPage extends StatelessWidget {
  const BerandaBriPage({super.key});

  final Color warnaBiruBri = const Color(0xFF00529C); 
  final Color warnaLatar = const Color(0xFFF4F7F9);
  final Color warnaAksenOranye = const Color(0xFFF37021);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: warnaLatar,
      appBar: AppBar(
        backgroundColor: warnaBiruBri,
        elevation: 0,
        centerTitle: false,
        title: Row(
          children: const [
            Icon(Icons.account_balance, color: Colors.white, size: 24),
            SizedBox(width: 12),
            Text(
              "BRImo",
              style: TextStyle(
                color: Colors.white, 
                fontWeight: FontWeight.w800, 
                fontSize: 20
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.help_outline, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none, color: Colors.white),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 180,
              decoration: BoxDecoration(
                color: warnaBiruBri,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(15),
                  bottomRight: Radius.circular(15),
                ),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text("Selamat Malam,", style: TextStyle(color: Colors.white70)),
                  SizedBox(height: 4),
                  Text(
                    "MOHAMMAD ALI IMRON", 
                    style: TextStyle(
                      color: Colors.white, 
                      fontSize: 20, 
                      fontWeight: FontWeight.bold
                    ),
                  ),
                ],
              ),
            ),

            Stack(
              clipBehavior: Clip.none,
              children: [
                // Isi konten di bawah kartu saldo
                Padding(
                  padding: const EdgeInsets.only(top: 85, left: 16, right: 16),
                  child: Column(
                    children: [

                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 4,
                        mainAxisSpacing: 20,
                        crossAxisSpacing: 10,
                        children: [
                          tombolFitur(Icons.swap_horiz, "Transfer"),
                          tombolFitur(Icons.receipt, "BRIVA"),
                          tombolFitur(Icons.account_balance_wallet, "Dompet Digital"),
                          tombolFitur(Icons.phone_android, "Pulsa/Data"),
                          tombolFitur(Icons.qr_code_scanner, "QRIS"),
                          tombolFitur(Icons.history, "Mutasi"),
                          tombolFitur(Icons.bolt, "Listrik"),
                          tombolFitur(Icons.apps, "Lainnya"),
                        ],
                      ),

                      const SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Promo Terbaru",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            "Lihat Semua",
                            style: TextStyle(color: warnaBiruBri, fontSize: 12),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      cardInfo("Cashback 50% pakai QRIS", "Nikmati promo di merchant favoritmu."),
                      cardInfo("Buka Tabungan Emas", "Mulai investasi masa depan dari BRImo."),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),

                Positioned(
                  top: -45,
                  left: 20,
                  right: 20,
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Saldo Rekening",
                          style: TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Rp 5.250.000",
                              style: TextStyle(
                                fontSize: 24, 
                                fontWeight: FontWeight.bold, 
                                color: Colors.black87
                              ),
                            ),
                            Icon(Icons.visibility_off, color: warnaBiruBri),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget tombolFitur(IconData ikon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(ikon, color: warnaBiruBri, size: 28),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
  
  Widget cardInfo(String judul, String sub) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(Icons.campaign, color: warnaAksenOranye, size: 30),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(judul, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(sub, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}