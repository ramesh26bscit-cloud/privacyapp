import 'package:material_ui/material_ui.dart';

import '../data/privacy_data.dart';
import '../theme/app_theme.dart';

class RemindersScreen extends StatelessWidget {
  const RemindersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daily Privacy Reminders')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: PrivacyData.dailyReminders.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: AppTheme.primary.withOpacity(0.16),
                child: Text('${index + 1}', style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w800)),
              ),
              title: Text(PrivacyData.dailyReminders[index], style: const TextStyle(height: 1.35)),
            ),
          );
        },
      ),
    );
  }
}
