import 'package:flutter/material.dart';
import '../models/german_word.dart';

/// 単語出題画面
class WordQuestionScreen extends StatelessWidget {
  final GermanWord word;
  final VoidCallback onTap;
  final VoidCallback onHome;

  /// [word]：出題する単語
  /// [onTap]：タップ時のコールバック（答え表示画面へ遷移）
  /// [onHome]：ホーム画面へ遷移するコールバック
  const WordQuestionScreen({
    Key? key,
    required this.word,
    required this.onTap,
    required this.onHome,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.transparent,
          child: Center(
            child: Text(
              word.word,
              style: const TextStyle(fontSize: 56, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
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
