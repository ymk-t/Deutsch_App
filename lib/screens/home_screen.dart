import 'package:flutter/material.dart';

import 'level_selection_screen.dart';

/// ホーム画面
class HomeScreen extends StatelessWidget {
  final void Function(String level) onLevelSelected;

  const HomeScreen({Key? key, required this.onLevelSelected}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ドイツ語単語帳')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildModeCard(
              context,
              icon: Icons.school,
              title: 'レベル別単語学習',
              description: 'レベルを選択して単語を学習します。',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LevelSelectionScreen(
                      onLevelSelected: onLevelSelected,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            _buildModeCard(
              context,
              icon: Icons.directions_run,
              title: 'サバイバルモード',
              description: '間違えるまで続く四択問題に挑戦！',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('このモードは現在開発中です。')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  /// モード選択カード
  Widget _buildModeCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Icon(icon, size: 64, color: Theme.of(context).primaryColor),
              const SizedBox(height: 16),
              Text(title,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(description, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}
