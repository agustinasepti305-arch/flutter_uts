import 'package:flutter/material.dart';

void main() {
  runApp(MyXLApp());
}

class MyXLApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyXL Clone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFF1E88E5),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF1E88E5),
          elevation: 0,
        ),
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // contoh data awal
  String phoneNumber = '0812-3456-7890';
  double balance = 125000; // rupiah
  double dataRemaining = 3.5; // GB

  int _selectedIndex = 0;

  // contoh paket
  final List<Map<String, String>> paketList = [
    {'title': 'Paket 1GB', 'price': 'Rp 10.000'},
    {'title': 'Paket 5GB', 'price': 'Rp 35.000'},
    {'title': 'Paket 10GB', 'price': 'Rp 60.000'},
    {'title': 'Unlimited Malam', 'price': 'Rp 20.000'},
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    String label;
    switch (index) {
      case 0:
        label = 'Beranda';
        break;
      case 1:
        label = 'Riwayat';
        break;
      case 2:
        label = 'Bantuan';
        break;
      case 3:
        label = 'Profil';
        break;
      default:
        label = '';
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Menu: $label')),
    );
  }

  String formatRupiah(double value) {
    // format sederhana
    final rupiah = value.toInt().toString().replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.');
    return 'Rp $rupiah';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            // simple logo text
            Icon(Icons.flash_on, color: Colors.yellowAccent),
            SizedBox(width: 8),
            Text('myXL', style: TextStyle(fontWeight: FontWeight.bold)),
            Spacer(),
            IconButton(
              icon: Icon(Icons.notifications_none),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Tidak ada notifikasi baru')));
              },
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildAccountCard(),
              SizedBox(height: 16),
              _buildQuickActions(),
              SizedBox(height: 16),
              _buildPaketSection(),
              SizedBox(height: 16),
              _buildPromoCard(),
              SizedBox(height: 24),
              Text('Rekomendasi untukmu',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              SizedBox(height: 12),
              _buildRecommendationList(),
              SizedBox(height: 50),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey.shade600,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Riwayat'),
          BottomNavigationBarItem(icon: Icon(Icons.headset_mic), label: 'Bantuan'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }

  Widget _buildAccountCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.blue.shade50,
              radius: 28,
              child: Icon(Icons.sim_card, size: 32, color: Theme.of(context).primaryColor),
            ),
            SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(phoneNumber, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.account_balance_wallet, size: 16, color: Colors.grey),
                      SizedBox(width: 6),
                      Text(formatRupiah(balance), style: TextStyle(fontSize: 14)),
                      SizedBox(width: 12),
                      Icon(Icons.data_usage, size: 16, color: Colors.grey),
                      SizedBox(width: 6),
                      Text('${dataRemaining.toStringAsFixed(1)} GB', style: TextStyle(fontSize: 14)),
                    ],
                  )
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  balance += 50000; // demo top-up
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Top-up berhasil +Rp 50.000')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Text('Top-up'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildActionButton(Icons.send, 'Kirim pulsa', () {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Fitur Kirim Pulsa')));
        }),
        _buildActionButton(Icons.call, 'Beli Paket', () {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Fitur Beli Paket')));
        }),
        _buildActionButton(Icons.payment, 'Bayar', () {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Fitur Pembayaran')));
        }),
        _buildActionButton(Icons.devices, 'Roaming', () {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Fitur Roaming')));
        }),
      ],
    );
  }

  Widget _buildActionButton(IconData icon, String label, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 26, color: Theme.of(context).primaryColor),
            ),
            SizedBox(height: 8),
            Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildPaketSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Paket Populer', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        SizedBox(height: 12),
        SizedBox(
          height: 120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: paketList.length,
            separatorBuilder: (_, __) => SizedBox(width: 12),
            itemBuilder: (context, index) {
              final paket = paketList[index];
              return _buildPaketCard(paket['title']!, paket['price']!);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPaketCard(String title, String price) {
    return Container(
      width: 200,
      decoration: BoxDecoration(
        color: Colors.indigo.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.indigo.shade100),
      ),
      padding: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text(price, style: TextStyle(fontSize: 14)),
          Spacer(),
          Row(
            children: [
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Berhasil beli $title')));
                  setState(() {
                    dataRemaining += 1.0; // demo efek
                  });
                },
                child: Text('Beli'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
              ),
              SizedBox(width: 8),
              OutlinedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Detail $title')));
                },
                child: Text('Detail'),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildPromoCard() {
    return Card(
      color: Colors.orange.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Promo Spesial', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  SizedBox(height: 8),
                  Text('Dapatkan ekstra kuota hingga 50% untuk pembelian paket tertentu. Berlaku hari ini!'),
                  SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Lihat Promo')));
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                    child: Text('Lihat Promo'),
                  ),
                ],
              ),
            ),
            SizedBox(width: 12),
            Icon(Icons.local_offer, size: 48, color: Colors.orange.shade700),
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendationList() {
    final items = [
      {'title': 'Kuota Harian 1GB', 'subtitle': 'Cocok untuk pemakaian ringan'},
      {'title': 'Kuota Malam 5GB', 'subtitle': 'Hemat saat malam hari'},
      {'title': 'Paket Nelpon 30 menit', 'subtitle': 'Untuk telepon keluarga'},
    ];

    return Column(
      children: items.map((it) {
        return Card(
          margin: EdgeInsets.symmetric(vertical: 6),
          child: ListTile(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Pilih ${it['title']}')));
            },
            title: Text(it['title']!),
            subtitle: Text(it['subtitle']!),
            trailing: Icon(Icons.chevron_right),
          ),
        );
      }).toList(),
    );
  }
}

