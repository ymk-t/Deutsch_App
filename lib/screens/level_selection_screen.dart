import 'package:flutter/material.dart';

/// レベル選択画面
class LevelSelectionScreen extends StatelessWidget {
  final void Function(String level) onLevelSelected;

  const LevelSelectionScreen({Key? key, required this.onLevelSelected}) : super(key: key);

  static const List<Map<String, dynamic>> levels = [
    {'level': 'A1', 'title': '初心者', 'icon': Icons.filter_1},
    {'level': 'A2', 'title': '基礎', 'icon': Icons.filter_2},
    {'level': 'B1', 'title': '中級者', 'icon': Icons.filter_3},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('レベルを選択')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1,
          ),
          itemCount: levels.length,
          itemBuilder: (context, index) {
            final levelInfo = levels[index];
            return _buildLevelCard(
              context,
              icon: levelInfo['icon'],
              level: levelInfo['level'],
              title: levelInfo['title'],
              onTap: () {
                Navigator.pop(context);
                onLevelSelected(levelInfo['level']);
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildLevelCard(BuildContext context, {
    required IconData icon,
    required String level,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 64, color: Theme.of(context).primaryColor),
            const SizedBox(height: 16),
            Text('ドイツ語 $level', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
