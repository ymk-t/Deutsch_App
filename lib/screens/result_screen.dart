import 'package:flutter/material.dart';
import '../models/german_word.dart';

/// 学習結果画面
class ResultScreen extends StatelessWidget {
  final List<GermanWord> learnedWords;
  final VoidCallback onHome;

  /// [learnedWords]：学習した単語一覧
  const ResultScreen({
    Key? key,
    required this.learnedWords,
    required this.onHome,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('学習結果')),
      body: GestureDetector(
        onTap: onHome,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
          child: ListView.builder(
            itemCount: learnedWords.length,
            itemBuilder: (context, index) {
              final word = learnedWords[index];
              return ListTile(
                leading: Image.asset(word.imagePath, width: 56, height: 56),
                title: Text(word.word,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(word.meaningJp),
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'ホーム画面'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: '教材一覧'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: '学習データ'),
        ],
        onTap: (index) {
          if (index == 0) onHome();
        },
      ),
    );
  }
}
