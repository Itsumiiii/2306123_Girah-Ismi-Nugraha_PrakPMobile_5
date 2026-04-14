import 'package:flutter/material.dart';
import 'package:flutter_application_1/header_widget.dart';
import 'package:flutter_application_1/chip_widget.dart';
import 'package:flutter_application_1/quest_widget.dart';

void main() {
  runApp(MaterialApp(home: MyApp(), debugShowCheckedModeBanner: false,));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> quests = [
      {
        "title": "Misteri Hutan Berbisik: Temukan Artefak Elf Kuno",
        "reward": "500 EXP, 1x Elixir of Focus"
      },
      {
        "title": "Menyucikan Danau Terkutuk: Kalahkan Water Elemental",
        "reward": "1,500 EXP, Aqua Pendant"
      },
      {
        "title": "Menjinakkan Celestial Beast di Puncak Mahameru",
        "reward": "5,000 EXP, Mount: Celestial Lion"
      },
      {
        "title": "Tumbangkan Abyssal Knight di Reruntuhan Citadel",
        "reward": "25,000 EXP, Pedang Legendaris 'Abyssal Bane'"
      },
    ];

    return Scaffold(
      backgroundColor: Color(0xFFFFF8F0),
      appBar: AppBar(
        title: Text('Quest Board'),
        backgroundColor: Color(0xFF00897B),
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeaderWidget(
              name: 'Girah Ismi Nugraha',
              level: 999,
              role: 'Demon King',
            ),
            SizedBox(height: 8),
            Row(
              children: [
                ChipWidget(
                  icon: Icons.favorite,
                  label: 'HP',
                  value: '100%',
                  color: Color(0xFFF44336),
                ),
                SizedBox(width: 8),
                ChipWidget(
                  icon: Icons.bolt,
                  label: 'MP',
                  value: '80%',
                  color: Color(0xFF2979FF),
                ),
                SizedBox(width: 8),
                ChipWidget(
                  icon: Icons.star,
                  label: 'EXP',
                  value: '45%',
                  color: Color(0xFF00BFA5),
                ),
              ],
            ),
            SizedBox(height: 8),
            Text(
              'Today\'s Quest',
              style: TextStyle(
                color: Color(0xFF00695C),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            ...quests.map((quest) => Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: QuestWidget(
                    title: quest["title"]!,
                    reward: quest["reward"]!,
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
