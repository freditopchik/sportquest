
import 'package:flutter/material.dart';

void main() => runApp(const SportQuest());

class SportQuest extends StatelessWidget {
  const SportQuest({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0B1220),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.lightBlue,
          brightness: Brightness.dark,
        ),
      ),
      home: const Home(),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int xp = 0;
  int coins = 0;
  final List<bool> completed = [false, false, false, false];

  final names = [
    'Разминка',
    'Отжимания',
    'Приседания',
    'Прогулка',
  ];

  final descriptions = [
    '5 минут лёгкой разминки',
    '2 подхода в комфортном темпе',
    '2 подхода с правильной техникой',
    '10–20 минут прогулки',
  ];

  void finish(int i) {
    setState(() {
      completed[i] = !completed[i];
      xp += completed[i] ? 25 : -25;
      coins += completed[i] ? 5 : -5;
    });
  }

  @override
  Widget build(BuildContext context) {
    int level = xp ~/ 100 + 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SPORTQUEST ⚡',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Text('🪙 $coins'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                colors: [Color(0xFF075985), Color(0xFF172554)],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('УРОВЕНЬ $level'),
                const SizedBox(height: 12),
                const Text(
                  'Твой путь к силе!',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                Text('$xp XP'),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: (xp % 100) / 100,
                  minHeight: 9,
                ),
                const SizedBox(height: 8),
                Text('${xp % 100} / 100 XP'),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            '🔥 Задания на сегодня',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          for (int i = 0; i < names.length; i++)
            Card(
              child: CheckboxListTile(
                value: completed[i],
                onChanged: (_) => finish(i),
                title: Text(names[i]),
                subtitle: Text(
                  '${descriptions[i]}\n+25 XP',
                ),
                secondary: const Icon(
                  Icons.fitness_center,
                  color: Colors.lightBlue,
                ),
              ),
            ),
          const SizedBox(height: 20),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '🥗 Питание',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text('• Питайся разнообразно.'),
                  Text('• Пей воду в течение дня.'),
                  Text('• Не пропускай основные приёмы пищи.'),
                  Text('• Давай организму время на отдых.'),
                ],
              ),
            ),
          ),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(18),
              child: Text(
                '🏆 Твоя цель — становиться сильнее постепенно!',
                style: TextStyle(fontSize: 17),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
