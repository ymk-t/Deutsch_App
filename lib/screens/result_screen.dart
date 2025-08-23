import 'package:flutter/material.dart';
import '../models/german_word.dart';

/// 学習結果画面
class ResultScreen extends StatelessWidget {
  final List<GermanWord> learnedWords;
  final List<GermanWord> studyingWords;
  final VoidCallback onHome;
  final VoidCallback onRestart;

  /// [learnedWords]：学習した単語一覧
  const ResultScreen({
    Key? key,
    required this.learnedWords,
    required this.studyingWords,
    required this.onHome,
    required this.onRestart,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onHome,
      child: Scaffold(
        appBar: AppBar(title: const Text('学習結果')),
        body: ListView(
          children: [
            if (studyingWords.isNotEmpty)
              _buildRestartButton(),
            if (learnedWords.isNotEmpty)
              _buildSectionTitle('覚えた単語'),
            ...learnedWords.map((word) => _buildWordTile(word)),
            if (studyingWords.isNotEmpty)
              _buildSectionTitle('勉強中の単語'),
            ...studyingWords.map((word) => _buildWordTile(word)),
          ],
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
      ),
    );
  }

  /// 「勉強中」単語で再開ボタン
  Widget _buildRestartButton() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ElevatedButton(
        onPressed: onRestart,
        child: const Text('「勉強中」の単語で再開'),
      ),
    );
  }

  /// セクションタイトル
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  /// 単語タイル
  Widget _buildWordTile(GermanWord word) {
    return ListTile(
      leading: Image.asset(word.imagePath, width: 56, height: 56),
      title: Text(word.word,
          style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(word.meaningJp),
    );
  }
}
