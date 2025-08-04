import 'package:flutter/material.dart';
import '../models/german_word.dart';

/// 単語答え表示画面
class WordAnswerScreen extends StatelessWidget {
  final GermanWord word;
  final VoidCallback onRemembered;
  final VoidCallback onStudying;
  final VoidCallback onHome;

  /// [word]：出題した単語
  /// [onRemembered]：「覚えた」ボタン押下時のコールバック
  /// [onStudying]：「勉強中」ボタン押下時のコールバック
  /// [onHome]：ホームボタン押下時のコールバック
  const WordAnswerScreen({
    Key? key,
    required this.word,
    required this.onRemembered,
    required this.onStudying,
    required this.onHome,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 32),
            Text(
              word.word,
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                word.imagePath,
                width: 320,
                height: 210,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              word.meaningJp,
              style: const TextStyle(fontSize: 36),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.thumb_down, size: 40),
                    onPressed: onStudying,
                  ),
                ),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.thumb_up, size: 40),
                    onPressed: onRemembered,
                  ),
                ),
              ],
            ),
          ],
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
