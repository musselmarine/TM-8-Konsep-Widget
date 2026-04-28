import 'package:flutter/material.dart';

void main() {
  runApp(const HabitTrackerApp());
}

class HabitTrackerApp extends StatelessWidget {
  const HabitTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Habit Tracker',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7EFE5),
      ),
      home: const HabitPage(),
    );
  }
}

class Habit {
  String name;
  bool isDone;

  Habit({required this.name, this.isDone = false});
}

class HabitPage extends StatefulWidget {
  const HabitPage({super.key});

  @override
  State<HabitPage> createState() => _HabitPageState();
}

class _HabitPageState extends State<HabitPage> {
  final TextEditingController habitController = TextEditingController();

  final List<Habit> habits = [
    Habit(name: 'Minum air'),
    Habit(name: 'Belajar'),
    Habit(name: 'Olahraga'),
    Habit(name: 'Membaca buku'),
  ];

  String getGreeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return 'Selamat pagi';
    } else if (hour < 15) {
      return 'Selamat siang';
    } else if (hour < 18) {
      return 'Selamat sore';
    } else {
      return 'Selamat malam';
    }
  }

  String getTanggalHariIni() {
    final now = DateTime.now();

    const hari = [
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
      'Minggu',
    ];

    const bulan = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];

    return '${hari[now.weekday - 1]}, ${now.day} ${bulan[now.month - 1]} ${now.year}';
  }

  void tambahHabit() {
    final habitBaru = habitController.text.trim();

    if (habitBaru.isNotEmpty) {
      setState(() {
        habits.add(Habit(name: habitBaru));
        habitController.clear();
      });
    }
  }

  void ubahStatusHabit(int index) {
    setState(() {
      habits[index].isDone = !habits[index].isDone;
    });
  }

  void hapusHabit(int index) {
    setState(() {
      habits.removeAt(index);
    });
  }

  Widget judulSection(String title, int jumlah) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 6),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4E342E),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFD7CCC8),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '$jumlah',
              style: const TextStyle(
                color: Color(0xFF5D4037),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget habitCard(Habit habit, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: habit.isDone ? const Color(0xFFD7CCC8) : Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.brown.withOpacity(0.12),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Checkbox(
          value: habit.isDone,
          activeColor: const Color(0xFF5D4037),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          onChanged: (_) {
            ubahStatusHabit(index);
          },
        ),
        title: Text(
          habit.name,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF4E342E),
            decoration: habit.isDone
                ? TextDecoration.lineThrough
                : TextDecoration.none,
          ),
        ),
        subtitle: Text(
          habit.isDone ? 'Sudah dilakukan' : 'Belum dilakukan',
          style: TextStyle(
            color: habit.isDone ? const Color(0xFF6D4C41) : Colors.grey[600],
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          color: const Color(0xFF8D6E63),
          onPressed: () {
            hapusHabit(index);
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    habitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final jumlahSelesai = habits.where((habit) => habit.isDone).length;
    final habitBelumSelesai = habits
        .asMap()
        .entries
        .where((entry) => !entry.value.isDone)
        .toList();
    final habitSelesai = habits
        .asMap()
        .entries
        .where((entry) => entry.value.isDone)
        .toList();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(22, 24, 22, 28),
              decoration: const BoxDecoration(
                color: Color(0xFF6D4C41),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(28),
                  bottomRight: Radius.circular(28),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    getGreeting(),
                    style: const TextStyle(
                      color: Color(0xFFFFE0B2),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    getTanggalHariIni(),
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Habit Tracker',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Mulai kebiasaan baikmu hari ini',
                    style: TextStyle(color: Color(0xFFFFF3E0), fontSize: 15),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 8),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.brown.withOpacity(0.12),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      height: 48,
                      width: 48,
                      decoration: const BoxDecoration(
                        color: Color(0xFFD7CCC8),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Color(0xFF5D4037),
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Progress hari ini',
                            style: TextStyle(
                              color: Color(0xFF795548),
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '$jumlahSelesai dari ${habits.length} habit selesai',
                            style: const TextStyle(
                              color: Color(0xFF4E342E),
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: habitController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        labelText: 'Tambah habit baru',
                        hintText: 'Silahkan isi habit anda',
                        prefixIcon: const Icon(Icons.edit_note),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    height: 56,
                    width: 56,
                    decoration: BoxDecoration(
                      color: const Color(0xFF6D4C41),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: IconButton(
                      onPressed: tambahHabit,
                      icon: const Icon(Icons.add),
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: habits.isEmpty
                  ? const Center(
                      child: Text(
                        'Belum ada habit.\nTambahkan habit baru!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          color: Color(0xFF6D4C41),
                        ),
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      children: [
                        judulSection(
                          'Belum dilakukan',
                          habitBelumSelesai.length,
                        ),
                        if (habitBelumSelesai.isEmpty)
                          const Padding(
                            padding: EdgeInsets.only(bottom: 18),
                            child: Text(
                              'Semua habit sudah dilakukan. Keren!',
                              style: TextStyle(
                                color: Color(0xFF8D6E63),
                                fontSize: 15,
                              ),
                            ),
                          )
                        else
                          ...habitBelumSelesai.map((entry) {
                            return habitCard(entry.value, entry.key);
                          }),

                        const SizedBox(height: 10),

                        judulSection('Sudah dilakukan', habitSelesai.length),
                        if (habitSelesai.isEmpty)
                          const Padding(
                            padding: EdgeInsets.only(bottom: 18),
                            child: Text(
                              'Belum ada habit yang diselesaikan.',
                              style: TextStyle(
                                color: Color(0xFF8D6E63),
                                fontSize: 15,
                              ),
                            ),
                          )
                        else
                          ...habitSelesai.map((entry) {
                            return habitCard(entry.value, entry.key);
                          }),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
