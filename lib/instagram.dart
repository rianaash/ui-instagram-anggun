import 'package:flutter/material.dart';

// ==========================================================
// 1. PENGATURAN MENU BAWAH (BOTTOM NAVIGATION)
// ==========================================================
class InstagramApp extends StatefulWidget {
  const InstagramApp({super.key});

  @override
  State<InstagramApp> createState() => _InstagramAppState();
}

class _InstagramAppState extends State<InstagramApp> {
  int _selectedIndex = 0; // Untuk tahu kita lagi di halaman nomor berapa

  // Daftar 2 halaman yang kita buat
  final List<Widget> _halaman = [
    const HalamanFeed(),
    const HalamanProfile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _halaman[_selectedIndex], // Menampilkan halaman sesuai pilihan
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index; // Pindah halaman pas ikon dipencet
          });
        },
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home, size: 30), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person, size: 30), label: 'Profile'),
        ],
      ),
    );
  }
}

// ==========================================================
// 2. HALAMAN FEED (BERANDA)
// ==========================================================
class HalamanFeed extends StatelessWidget {
  const HalamanFeed({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("Instagram", style: TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.bold)),
        actions: const [
          Icon(Icons.favorite_border, color: Colors.black, size: 28),
          SizedBox(width: 15),
          Icon(Icons.send_outlined, color: Colors.black, size: 28),
          SizedBox(width: 15),
        ],
      ),
      body: ListView(
        children: [
          // --- BAGIAN STORY (Bisa di-scroll ke samping) ---
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                buatStory("Cerita Kamu", "https://picsum.photos/100"),
                buatStory("budi_anjay", "https://picsum.photos/101"),
                buatStory("siti_keren", "https://picsum.photos/102"),
                buatStory("joko_pro", "https://picsum.photos/103"),
                buatStory("andi_dev", "https://picsum.photos/104"),
              ],
            ),
          ),
          const Divider(thickness: 1, color: Colors.black12),

          // --- BAGIAN POSTINGAN ---
          buatPostingan("budi_anjay", "https://picsum.photos/101", "https://picsum.photos/500", "Lagi jalan-jalan nih! Seru banget 🔥"),
          buatPostingan("siti_keren", "https://picsum.photos/102", "https://picsum.photos/501", "Belajar Flutter bareng mentor, pusing dikit tapi asik! 💻🚀"),
        ],
      ),
    );
  }

  // --- Fungsi Bantuan untuk Feed biar kodingan gak kepanjangan ---
  Widget buatStory(String nama, String urlFoto) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundColor: Colors.pink, // Warna border story
            child: CircleAvatar(radius: 32, backgroundImage: NetworkImage(urlFoto)),
          ),
          const SizedBox(height: 5),
          Text(nama, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget buatPostingan(String username, String fotoProfil, String fotoPostingan, String caption) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header Post (Foto profil & Nama)
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              CircleAvatar(radius: 15, backgroundImage: NetworkImage(fotoProfil)),
              const SizedBox(width: 10),
              Text(username, style: const TextStyle(fontWeight: FontWeight.bold)),
              const Spacer(), // Dorong icon titik 3 ke ujung kanan
              const Icon(Icons.more_vert),
            ],
          ),
        ),
        // Gambar Postingan
        Image.network(fotoPostingan, fit: BoxFit.cover, width: double.infinity, height: 350),
        // Deretan Icon Like, Comment, Share
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: const [
              Icon(Icons.favorite_border, size: 28), SizedBox(width: 15),
              Icon(Icons.chat_bubble_outline, size: 28), SizedBox(width: 15),
              Icon(Icons.send_outlined, size: 28),
              Spacer(),
              Icon(Icons.bookmark_border, size: 28),
            ],
          ),
        ),
        // Caption
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(color: Colors.black),
              children: [
                TextSpan(text: "$username ", style: const TextStyle(fontWeight: FontWeight.bold)),
                TextSpan(text: caption),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

// ==========================================================
// 3. HALAMAN PROFILE
// ==========================================================
class HalamanProfile extends StatelessWidget {
  const HalamanProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("user_belajar_flutter", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        actions: const [
          Icon(Icons.add_box_outlined, color: Colors.black, size: 28),
          SizedBox(width: 15),
          Icon(Icons.menu, color: Colors.black, size: 28),
          SizedBox(width: 15),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Foto Profil & Statistik Angka ---
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const CircleAvatar(radius: 40, backgroundImage: NetworkImage("https://picsum.photos/105")),
                buatStatistik("12", "Posts"),
                buatStatistik("1,250", "Followers"),
                buatStatistik("150", "Following"),
              ],
            ),
          ),
          // --- Bio Profile ---
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text("Mahasiswa IT 🚀\nLagi semangat belajar UI Flutter!\n📍 Indonesia", style: TextStyle(fontSize: 14)),
          ),
          const SizedBox(height: 15),
          
          // --- Tombol Edit Profile ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(5)),
              child: const Center(child: Text("Edit Profile", style: TextStyle(fontWeight: FontWeight.bold))),
            ),
          ),
          const SizedBox(height: 15),

          // --- Grid Foto-Foto (Materi GridView) ---
          Expanded(
            child: GridView.count(
              crossAxisCount: 3, // 3 kolom ke samping
              crossAxisSpacing: 2, // Jarak antar foto
              mainAxisSpacing: 2,
              children: [
                Image.network("https://picsum.photos/200", fit: BoxFit.cover),
                Image.network("https://picsum.photos/201", fit: BoxFit.cover),
                Image.network("https://picsum.photos/202", fit: BoxFit.cover),
                Image.network("https://picsum.photos/203", fit: BoxFit.cover),
                Image.network("https://picsum.photos/204", fit: BoxFit.cover),
                Image.network("https://picsum.photos/205", fit: BoxFit.cover),
              ],
            ),
          )
        ],
      ),
    );
  }

  // Fungsi Bantuan untuk angka statistik di Profile
  Widget buatStatistik(String angka, String teks) {
    return Column(
      children: [
        Text(angka, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        Text(teks, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}