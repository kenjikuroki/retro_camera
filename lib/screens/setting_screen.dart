import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('設定')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              leading: Icon(Icons.language),
              title: Text('言語設定'),
              subtitle: Text('端末の地域設定に合わせて自動で切り替わります。'),
            ),
            Divider(height: 24),
            ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('アプリ情報'),
              subtitle: Text('Retro Camera'),
            ),
          ],
        ),
      ),
    );
  }
}
