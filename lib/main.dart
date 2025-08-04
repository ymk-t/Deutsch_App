import 'package:flutter/material.dart';
import 'models/german_word.dart';
import 'data/word_list.dart';
import 'screens/home_screen.dart';
import 'screens/word_question_screen.dart';
import 'screens/word_answer_screen.dart';
import 'screens/result_screen.dart';

void main() {
  runApp(const DeutschApp());
}

/// アプリ全体のルート
class DeutschApp extends StatelessWidget {
  const DeutschApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ドイツ語単語帳',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        fontFamily: 'NotoSansJP',
      ),
      home: const AppNavigator(),
    );
  }
}

/// 画面遷移と状態管理を担うウィジェット
class AppNavigator extends StatefulWidget {
  const AppNavigator({Key? key}) : super(key: key);

  @override
  State<AppNavigator> createState() => _AppNavigatorState();
}

class _AppNavigatorState extends State<AppNavigator> {
  String? selectedLevel; // 選択中のレベル
  List<GermanWord> questions = []; // 出題リスト
  List<GermanWord> studyingWords = []; // 「勉強中」リスト
  List<GermanWord> learnedWords = []; // 「覚えた」リスト
  int currentIndex = 0; // 現在の設問インデックス
  bool showAnswer = false; // 答え表示中か

  /// レベル選択時の処理
  void selectLevel(String level) {
    // レベルに該当する単語を抽出し、シャッフル
    final levelWords = germanWords.where((w) => w.level == level).toList();
    levelWords.shuffle();
    setState(() {
      selectedLevel = level;
      questions = levelWords.take(10).toList();
      studyingWords = [];
      learnedWords = [];
      currentIndex = 0;
      showAnswer = false;
    });
  }

  /// 次の設問へ進む
  void nextQuestion({required bool isStudying}) {
    final word = questions[currentIndex];
    setState(() {
      if (isStudying) {
        // 「勉強中」リストに追加（重複防止）
        if (!studyingWords.contains(word)) studyingWords.add(word);
      } else {
        // 「覚えた」リストに追加
        learnedWords.add(word);
        studyingWords.remove(word);
      }
      currentIndex++;
      showAnswer = false;
    });
  }

  /// 「勉強中」単語のみで再出題
  void restartStudyingWords() {
    setState(() {
      questions = List<GermanWord>.from(studyingWords);
      currentIndex = 0;
      studyingWords = [];
      showAnswer = false;
    });
  }

  /// ホームに戻る
  void goHome() {
    setState(() {
      selectedLevel = null;
      questions = [];
      studyingWords = [];
      learnedWords = [];
      currentIndex = 0;
      showAnswer = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // 1. ホーム画面
    if (selectedLevel == null) {
      return HomeScreen(
        onLevelSelected: selectLevel,
      );
    }

    // 2. 問題出題 or 答え表示
    if (currentIndex < questions.length) {
      final word = questions[currentIndex];
      if (!showAnswer) {
        // 問題画面
        return WordQuestionScreen(
          word: word,
          onTap: () {
            setState(() {
              showAnswer = true;
            });
          },
          onHome: goHome,
        );
      } else {
        // 答え画面
        return WordAnswerScreen(
          word: word,
          onRemembered: () {
            nextQuestion(isStudying: false);
          },
          onStudying: () {
            nextQuestion(isStudying: true);
          },
          onHome: goHome,
        );
      }
    }

    // 3. 「勉強中」単語が残っていれば再出題
    if (studyingWords.isNotEmpty) {
      // 状態更新を次のフレームで行う
      Future.microtask(() {
        restartStudyingWords();
      });
      // ローディング表示
      return const Center(child: CircularProgressIndicator());
    }

    // 4. 結果画面
    return ResultScreen(
      learnedWords: learnedWords,
      onHome: goHome,
    );
  }
}
