import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';

// =========================================================================
// ZONA 1: CETAK BIRU DATA (DATA MODEL - OOP)
// Properti baru: nim, kelas, prodi, daftarPeran, daftarKutipan
// Class baru: Hobi (kartu hobi interaktif) dan Mood (pemilih mood musik)
// =========================================================================
class Hobi {
  final String nama;
  final String emoji;
  final String deskripsi;
  final Color warna;

  const Hobi({
    required this.nama,
    required this.emoji,
    required this.deskripsi,
    required this.warna,
  });
}

class Mood {
  final String nama;
  final String emoji;
  final String saran;
  final Color warna;
  final double energi; // tinggi maksimum batang equalizer (maks 48)

  const Mood({
    required this.nama,
    required this.emoji,
    required this.saran,
    required this.warna,
    required this.energi,
  });
}

class ProfilDiri {
  final String nama;
  final String julukan;
  final String bio;
  final String fotoBase64; // foto ditanam di kode agar jalan di web/DartPad
  final List<Hobi> daftarHobi;
  // TODO 1: Properti baru
  final String nim;
  final String kelas;
  final String prodi;
  final List<String> daftarPeran;
  final List<String> daftarKutipan;

  ProfilDiri({
    required this.nama,
    required this.julukan,
    required this.bio,
    required this.fotoBase64,
    required this.daftarHobi,
    // TODO 2: Daftarkan properti baru
    required this.nim,
    required this.kelas,
    required this.prodi,
    required this.daftarPeran,
    required this.daftarKutipan,
  });

  // Inisial nama (misal: "NF")
  String get inisial {
    final kata = nama.trim().split(' ');
    if (kata.length == 1) return kata.first[0];
    return '${kata.first[0]}${kata.last[0]}';
  }
}

void main() {
  runApp(const AplikasiPortofolio());
}

class AplikasiPortofolio extends StatefulWidget {
  const AplikasiPortofolio({super.key});

  @override
  State<AplikasiPortofolio> createState() => _AplikasiPortofolioState();
}

class _AplikasiPortofolioState extends State<AplikasiPortofolio> {
  ThemeMode _mode = ThemeMode.light;

  // =====================================================================
  // ZONA 2: KUSTOMISASI TEMA WARNA
  // Ganti angka warna seed di bawah untuk mengubah seluruh tema!
  // Tersedia mode terang & gelap (tombol bulan/matahari di AppBar).
  // =====================================================================
  ThemeData _tema(Brightness b) {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF8DB4E8), // biru pastel
        brightness: b,
      ),
      useMaterial3: true,
      scaffoldBackgroundColor:
          b == Brightness.light ? const Color(0xFFF3F8FF) : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portofolio Neshrin',
      theme: _tema(Brightness.light),
      darkTheme: _tema(Brightness.dark),
      themeMode: _mode,
      home: HalamanUtama(
        onGantiTema: () {
          setState(() {
            _mode =
                _mode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
          });
        },
      ),
    );
  }
}

class HalamanUtama extends StatefulWidget {
  final VoidCallback onGantiTema;
  const HalamanUtama({super.key, required this.onGantiTema});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama>
    with SingleTickerProviderStateMixin {
  // =========================================================================
  // ZONA 3: PENGISIAN DATA DIRI (OBJEK NYATA)
  // Edit teks di bawah ini, lalu tekan Run lagi untuk melihat hasilnya.
  // =========================================================================
  final dataSaya = ProfilDiri(
    nama: "NESHRIN FEBRILIANA",
    julukan: "Beginner Mobile Developer",
    bio:
        "Halo! Ini adalah aplikasi Flutter pertama saya. Saya suka mengeksplorasi "
        "teknologi baru, merancang tampilan aplikasi, dan tentu saja... "
        "adonan kue serta musik!",
    fotoBase64: _fotoBase64,
    daftarHobi: const [
      Hobi(
        nama: "Baking",
        emoji: "🧁",
        deskripsi:
            "Dari cupcake sampai brownies, saya suka melihat adonan berubah "
            "menjadi sesuatu yang manis. Tantangan terbesar: sabar menunggu oven!",
        warna: Color(0xFFFFD6E0),
      ),
      Hobi(
        nama: "Mendengarkan Musik",
        emoji: "🎧",
        deskripsi:
            "Musik menemani saya belajar, ngoding, dan baking. "
            "Setiap suasana hati punya playlist-nya sendiri.",
        warna: Color(0xFFCDE4FF),
      ),
      Hobi(
        nama: "Menari",
        emoji: "💃",
        deskripsi:
            "Menari adalah cara saya mengekspresikan diri dan mengusir penat "
            "setelah seharian di depan layar.",
        warna: Color(0xFFE4D9FF),
      ),
    ],
    // TODO 3: Nilai properti baru
    nim: "260102003",
    kelas: "TI1D",
    prodi: "Teknik Informatika",
    daftarPeran: [
      "Beginner Mobile Developer",
      "Baking Enthusiast 🧁",
      "Music Lover 🎧",
      "Happy Dancer 💃",
    ],
    daftarKutipan: [
      "Hallo, selamat datang di web saya!!",
      "Kode yang baik seperti resep yang baik: bahan tepat, langkah rapi, hasilnya bikin senang.",
      "Jangan takut salah, karena error adalah guru terbaik programmer.",
      "Hidup itu seperti menari: tidak harus sempurna, yang penting dinikmati.",
    ],
  );

  // Daftar mood untuk kartu "Mood Musik"
  final List<Mood> daftarMood = const [
    Mood(
      nama: "Semangat",
      emoji: "⚡",
      saran: "Pop dance beat, pas untuk latihan koreografi!",
      warna: Color(0xFFFF8FAB),
      energi: 48,
    ),
    Mood(
      nama: "Santai",
      emoji: "☕",
      saran: "Lo-fi dan akustik, teman terbaik saat menunggu kue matang.",
      warna: Color(0xFF8DB4E8),
      energi: 22,
    ),
    Mood(
      nama: "Fokus",
      emoji: "🎯",
      saran: "Instrumental lembut, bikin ngoding jadi lebih lancar.",
      warna: Color(0xFFB197FC),
      energi: 30,
    ),
    Mood(
      nama: "Ceria",
      emoji: "🌈",
      saran: "Lagu-lagu riang yang langsung bikin ingin bergoyang!",
      warna: Color(0xFFFFC857),
      energi: 40,
    ),
  ];

  // Foto didekode sekali saja
  late final _foto = base64Decode(dataSaya.fotoBase64);

  // Variabel State (data dinamis)
  bool isAvailable = true;
  int jumlahCupcake = 0;
  int indeksKutipan = 0;
  int indeksPeran = 0;
  int indeksMood = 0;
  int? hobiTerbuka;

  late final AnimationController _ctrl;
  Timer? _timerPeran;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    // Ganti peran/julukan otomatis tiap 3 detik
    _timerPeran = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!mounted) return;
      setState(() {
        indeksPeran = (indeksPeran + 1) % dataSaya.daftarPeran.length;
      });
    });
  }

  @override
  void dispose() {
    _timerPeran?.cancel();
    _ctrl.dispose();
    super.dispose();
  }

  String get _levelBaker {
    if (jumlahCupcake < 5) return "Pemula Dapur 🥄";
    if (jumlahCupcake < 10) return "Baker Rumahan 🍪";
    if (jumlahCupcake < 20) return "Pastry Chef 🧁";
    return "Master Patissier 👑";
  }

  void _pesan(String teks) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(teks),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  // Animasi muncul bertahap (fade + naik) untuk tiap bagian halaman
  Widget _muncul(int urutan, Widget child) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 500 + urutan * 180),
      curve: Curves.easeOutCubic,
      builder: (context, v, c) => Opacity(
        opacity: v,
        child: Transform.translate(offset: Offset(0, 30 * (1 - v)), child: c),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final gelap = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Portofolio Saya"),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            tooltip: gelap ? "Mode terang" : "Mode gelap",
            icon: Icon(gelap ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onGantiTema,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              children: [
                _muncul(0, _kartuIdentitas(gelap)),
                const SizedBox(height: 28),
                _muncul(1, _bagianHobi()),
                const SizedBox(height: 28),

                // =============================================================
                // ZONA 4: AREA KREASI MANDIRI
                // 1) Dapur Virtual  : tombol panggang cupcake + level baker
                // 2) Mood Musik     : equalizer animasi yang berubah sesuai mood
                // 3) Kartu Kutipan  : kutipan berganti dengan animasi
                // 4) Kartu Kontak   : Card & ListTile
                // 5) Mode Gelap/Terang di AppBar + animasi masuk + peran otomatis
                // =============================================================
                _muncul(2, _kartuDapur()),
                const SizedBox(height: 20),
                _muncul(3, _kartuMood()),
                const SizedBox(height: 20),
                _muncul(4, _kartuKutipan()),
                const SizedBox(height: 20),
                _muncul(5, _kartuKontak()),
                const SizedBox(height: 24),
                Text(
                  "© 2026 ${dataSaya.nama}",
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- Dekorasi emoji yang melayang naik-turun di header ---
  Widget _melayang(Alignment a, String emoji, double fase, double ukuran) {
    final t = _ctrl.value * 2 * pi;
    return Align(
      alignment: a,
      child: Transform.translate(
        offset: Offset(0, 8 * sin(t + fase)),
        child: Text(emoji, style: TextStyle(fontSize: ukuran)),
      ),
    );
  }

  Widget _lencana(IconData ikon, String teks, bool gelap) {
    final warnaTeks = gelap ? Colors.white : const Color(0xFF1F2A44);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: gelap ? Colors.white24 : Colors.white60,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(ikon, size: 14, color: warnaTeks),
          const SizedBox(width: 6),
          Text(teks, style: TextStyle(fontSize: 12, color: warnaTeks)),
        ],
      ),
    );
  }

  // --- KARTU IDENTITAS UTAMA ---
  Widget _kartuIdentitas(bool gelap) {
    final warnaNama = gelap ? Colors.white : const Color(0xFF1F2A44);
    final warnaSub = gelap ? Colors.white70 : const Color(0xFF3B4A6B);

    return Card(
      elevation: 6,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: gelap
                    ? const [Color(0xFF2B3A67), Color(0xFF4A5F9A)]
                    : const [Color(0xFF9EC1F0), Color(0xFFD3E5FB)],
              ),
            ),
            child: Stack(
              children: [
                // Emoji melayang
                Positioned.fill(
                  child: AnimatedBuilder(
                    animation: _ctrl,
                    builder: (context, _) => Stack(
                      children: [
                        _melayang(const Alignment(-0.95, -0.9), "✨", 0, 22),
                        _melayang(const Alignment(0.95, -0.7), "🎵", 1.5, 24),
                        _melayang(const Alignment(-0.9, 0.2), "🧁", 3.0, 22),
                        _melayang(const Alignment(0.92, 0.35), "💃", 4.5, 24),
                        _melayang(const Alignment(0.6, -0.95), "⭐", 2.2, 16),
                      ],
                    ),
                  ),
                ),
                Column(
                  children: [
                    // Foto profil dengan bingkai & denyut halus
                    AnimatedBuilder(
                      animation: _ctrl,
                      builder: (context, child) => Transform.scale(
                        scale: 1 + 0.025 * sin(_ctrl.value * 2 * pi),
                        child: child,
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 12,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 56,
                          backgroundColor: const Color(0xFFD3E5FB),
                          backgroundImage: MemoryImage(_foto),
                          onBackgroundImageError: (_, __) {},
                          child: null,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      dataSaya.nama,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                        color: warnaNama,
                      ),
                    ),
                    const SizedBox(height: 6),
                    // Peran berganti otomatis
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      transitionBuilder: (child, anim) => FadeTransition(
                        opacity: anim,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.6),
                            end: Offset.zero,
                          ).animate(anim),
                          child: child,
                        ),
                      ),
                      child: Text(
                        dataSaya.daftarPeran[indeksPeran],
                        key: ValueKey<int>(indeksPeran),
                        style: TextStyle(fontSize: 15, color: warnaSub),
                      ),
                    ),
                    // TODO 4: Menampilkan properti baru
                    const SizedBox(height: 14),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _lencana(Icons.badge, "NIM ${dataSaya.nim}", gelap),
                        _lencana(Icons.class_, "Kelas ${dataSaya.kelas}", gelap),
                        _lencana(Icons.computer, dataSaya.prodi, gelap),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                ActionChip(
                  avatar: Icon(
                    Icons.circle,
                    size: 12,
                    color: isAvailable ? Colors.green : Colors.orange,
                  ),
                  label: Text(
                    isAvailable ? "Siap Berkolaborasi" : "Sedang Fokus Belajar",
                  ),
                  onPressed: () {
                    setState(() {
                      isAvailable = !isAvailable;
                    });
                  },
                ),
                const Divider(height: 30),
                Text(
                  dataSaya.bio,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14, height: 1.6),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- HOBI & MINAT (kartu yang bisa dibuka) ---
  Widget _bagianHobi() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Hobi & Minat Saya",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          "Ketuk kartu untuk membaca ceritanya",
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        const SizedBox(height: 12),
        for (int i = 0; i < dataSaya.daftarHobi.length; i++)
          _kartuHobi(i, dataSaya.daftarHobi[i]),
      ],
    );
  }

  Widget _kartuHobi(int i, Hobi h) {
    final buka = hobiTerbuka == i;
    const navy = Color(0xFF1F2A44);

    return Card(
      color: h.warna,
      elevation: buka ? 5 : 1,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          setState(() {
            hobiTerbuka = buka ? null : i;
          });
        },
        child: AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(h.emoji, style: const TextStyle(fontSize: 30)),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        h.nama,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: navy,
                        ),
                      ),
                    ),
                    AnimatedRotation(
                      turns: buka ? 0.5 : 0,
                      duration: const Duration(milliseconds: 300),
                      child: const Icon(Icons.expand_more, color: navy),
                    ),
                  ],
                ),
                if (buka)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      h.deskripsi,
                      style: const TextStyle(height: 1.5, color: navy),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- DAPUR VIRTUAL ---
  Widget _kartuDapur() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "🍰 Dapur Virtual",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              "Level: $_levelBaker",
              style: TextStyle(color: Theme.of(context).colorScheme.primary),
            ),
            const SizedBox(height: 14),
            LinearProgressIndicator(
              value: (jumlahCupcake % 10) / 10,
              minHeight: 10,
              borderRadius: BorderRadius.circular(8),
            ),
            const SizedBox(height: 14),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: Text(
                jumlahCupcake == 0
                    ? "Oven masih kosong..."
                    : "🧁" * min(jumlahCupcake, 30),
                key: ValueKey<int>(jumlahCupcake),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 22),
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              alignment: WrapAlignment.center,
              children: [
                FilledButton.icon(
                  onPressed: () {
                    setState(() {
                      jumlahCupcake++;
                    });
                    if (jumlahCupcake % 10 == 0) {
                      _pesan("Wow! $jumlahCupcake cupcake matang 🎉");
                    }
                  },
                  icon: const Icon(Icons.cake),
                  label: Text("Panggang Cupcake ($jumlahCupcake)"),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      jumlahCupcake = 0;
                    });
                  },
                  child: const Text("Reset"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // --- MOOD MUSIK + EQUALIZER ANIMASI ---
  Widget _kartuMood() {
    final m = daftarMood[indeksMood];

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "🎧 Mood Musik Hari Ini",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: List.generate(daftarMood.length, (i) {
                return ChoiceChip(
                  label: Text("${daftarMood[i].emoji} ${daftarMood[i].nama}"),
                  selected: indeksMood == i,
                  onSelected: (_) {
                    setState(() {
                      indeksMood = i;
                    });
                  },
                );
              }),
            ),
            const SizedBox(height: 18),
            SizedBox(
              height: 62,
              child: AnimatedBuilder(
                animation: _ctrl,
                builder: (context, _) {
                  final t = _ctrl.value * 2 * pi;
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: List.generate(16, (i) {
                      final tinggi =
                          10 + m.energi * (0.5 + 0.5 * sin(t * (1 + i % 3) + i));
                      return Container(
                        width: 8,
                        height: tinggi,
                        decoration: BoxDecoration(
                          color: m.warna,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Text(
                m.saran,
                key: ValueKey<int>(indeksMood),
                textAlign: TextAlign.center,
                style: const TextStyle(fontStyle: FontStyle.italic),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- KARTU KUTIPAN ---
  Widget _kartuKutipan() {
    final warna = Theme.of(context).colorScheme;
    return Card(
      elevation: 2,
      color: warna.secondaryContainer,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(Icons.format_quote, size: 36, color: warna.onSecondaryContainer),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              child: Text(
                dataSaya.daftarKutipan[indeksKutipan],
                key: ValueKey<int>(indeksKutipan),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                  height: 1.5,
                  color: warna.onSecondaryContainer,
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: () {
                setState(() {
                  indeksKutipan =
                      (indeksKutipan + 1) % dataSaya.daftarKutipan.length;
                });
              },
              icon: const Icon(Icons.refresh),
              label: const Text("Kutipan Lainnya"),
            ),
          ],
        ),
      ),
    );
  }

  // --- KARTU KONTAK ---
  Widget _kartuKontak() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 16, 20, 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Hubungi Saya",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.email_outlined),
            title: const Text("Email"),
            subtitle: const Text("ecincintt@gmail.com"),
            onTap: () => _pesan("Terimakasih telah menghubingi email!!"),
          ),
          ListTile(
            leading: const Icon(Icons.camera_alt_outlined),
            title: const Text("Instagram"),
            subtitle: const Text("@nshrn.brlian"),
            onTap: () => _pesan("Terimakasih telah menghubingi instagram!!"),
          ),
          ListTile(
            leading: const Icon(Icons.code),
            title: const Text("GitHub"),
            subtitle: const Text("github.com/ecintta"),
            onTap: () => _pesan("Terimakasih telah menghubingi github!!"),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

// Foto profil (JPEG 220x220, base64). Biarkan di paling bawah agar kode rapi.
const String _fotoBase64 =
    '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';