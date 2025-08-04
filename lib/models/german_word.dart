/// ドイツ語単語データモデル
class GermanWord {
  final String word;         // ドイツ語単語
  final String meaningJp;    // 日本語訳
  final String imagePath;    // 画像パス
  final String level;        // レベル（例: "A1", "A2", "B1"）

  GermanWord({
    required this.word,
    required this.meaningJp,
    required this.imagePath,
    required this.level,
  });
}
