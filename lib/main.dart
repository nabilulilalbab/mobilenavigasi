import 'package:flutter/material.dart';

// Fungsi entry-point aplikasi Flutter. Memulai aplikasi dengan MyApp.
void main() {
  runApp(const MyApp());
}

// MyApp adalah root widget yang membungkus MaterialApp.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // build() mengembalikan MaterialApp yang men-setup tema dan rute.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Hilangkan label debug di pojok.
      title: 'Demo Komponen Flutter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      // home: HomePage(), // Alternatif tanpa routes.
      routes: {
        '/': (context) => const HomePage(), // Halaman utama.
        '/detail': (context) => const DetailPage(), // Halaman detail.
      },
    );
  }
}

// HomePage: contoh StatefulWidget agar bisa ubah state (counter).
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

// State dari HomePage menyimpan counter untuk demontrasi Text yang dinamis.
class _HomePageState extends State<HomePage> {
  int _counter = 0; // Nilai yang akan ditampilkan pada Text.

  // Metode untuk menaikkan nilai counter dan memicu rebuild UI.
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  // Build UI utama HomePage: Scaffold dengan AppBar, Column, Row, Text, dan Navigator.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar: bilah atas aplikasi yang menampilkan judul.
      appBar: AppBar(
        title: const Text('Komponen Flutter Dasar'), // Ini adalah Text di AppBar.
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),

      // Body berisi tata letak utama menggunakan Column.
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          // Column menyusun anak-anak secara vertikal.
          mainAxisAlignment: MainAxisAlignment.center, // Pusatkan di sumbu utama (vertikal).
          crossAxisAlignment: CrossAxisAlignment.center, // Pusatkan di sumbu silang (horizontal).
          children: [
            // Komponen Text yang menampilkan deskripsi.
            const Text(
              'Contoh komponen: AppBar, Text, Column, Row, dan Navigator',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 16),

            // Text dinamis yang berubah saat tombol ditekan.
            Text(
              'Counter: $_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),

            const SizedBox(height: 16),

            // Row: menyusun anak-anak secara horizontal.
            Row(
              mainAxisAlignment: MainAxisAlignment.center, // Pusatkan isi Row.
              children: const [
                Icon(Icons.star, color: Colors.amber),
                SizedBox(width: 8),
                Text(
                  'Ini Row: ikon dan teks sejajar horizontal',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Tombol untuk berpindah halaman menggunakan Navigator.
            ElevatedButton(
              onPressed: () {
                // Navigator mendorong (push) halaman baru ke atas stack.
                Navigator.of(context).pushNamed('/detail');
              },
              child: const Text('Ke Halaman Detail'),
            ),
          ],
        ),
      ),

      // FloatingActionButton untuk menaikkan counter.
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Tambah',
        child: const Icon(Icons.add),
      ),
    );
  }
}

// DetailPage: halaman tujuan setelah navigasi.
class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  // Build UI halaman detail dengan AppBar, Column, Row, dan tombol kembali (Navigator.pop).
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Detail'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Anda berada di Halaman Detail',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            // Row lain untuk memperlihatkan tata letak horizontal.
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.info, color: Colors.blue),
                SizedBox(width: 8),
                Text('Contoh Row di Halaman Detail'),
              ],
            ),

            const SizedBox(height: 24),

            // Tombol kembali menggunakan Navigator.pop untuk kembali ke halaman sebelumnya.
            ElevatedButton.icon(
              onPressed: () {
                Navigator.of(context).pop();
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text('Kembali'),
            ),
          ],
        ),
      ),
    );
  }
}
