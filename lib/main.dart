
import 'package:flutter/material.dart';

void main() {
  runApp(const NanhiDuniyaApp());
}

class NanhiDuniyaApp extends StatelessWidget {
  const NanhiDuniyaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Nanhi Duniya',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, dynamic>> rhymes = const [
    {'name': 'मछली जल की रानी है', 'emoji': '🐠', 'color': Colors.blue},
    {'name': 'चंदा मामा दूर के', 'emoji': '🌙', 'color': Colors.purple},
    {'name': 'नानी तेरी मोरनी', 'emoji': '🦚', 'color': Colors.green},
    {'name': 'लकड़ी की काठी', 'emoji': '🐴', 'color': Colors.orange},
    {'name': 'ट्विंकल ट्विंकल', 'emoji': '⭐', 'color': Colors.pink},
    {'name': 'बंदर मामा', 'emoji': '🐵', 'color': Colors.teal},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF7049E8), Color(0xFFFF80AB)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                '🌈 नन्ही दुनिया 🌈',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const Text(
                'आओ गाएँ प्यारी-प्यारी कविताएँ!',
                style: TextStyle(fontSize: 17, color: Colors.white),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: rhymes.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 0.95,
                  ),
                  itemBuilder: (context, index) {
                    final rhyme = rhymes[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => RhymePage(
                              name: rhyme['name'],
                              emoji: rhyme['emoji'],
                            ),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              rhyme['emoji'],
                              style: const TextStyle(fontSize: 65),
                            ),
                            const SizedBox(height: 10),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 5),
                              child: Text(
                                rhyme['name'],
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.deepPurple,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Icon(Icons.play_circle_fill,
                                color: Colors.pink, size: 32),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RhymePage extends StatelessWidget {
  final String name;
  final String emoji;

  const RhymePage({
    super.key,
    required this.name,
    required this.emoji,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFE0F0),
      appBar: AppBar(
        title: const Text('मेरी कविता'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 130)),
            const SizedBox(height: 25),
            Text(
              name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 30),
            const Text('🎵 हमारी प्यारी कविता 🎵',
                style: TextStyle(fontSize: 20)),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.play_arrow),
              label: const Text('कविता चलाएँ'),
            ),
          ],
        ),
      ),
    );
  }
}
