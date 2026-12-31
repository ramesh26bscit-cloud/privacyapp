import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'about_screen.dart';
import 'faq_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key, required this.onLogout});

  final VoidCallback onLogout;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _dailyReminders = true;
  bool _securityAlerts = true;
  bool _quizReminders = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings', style: TextStyle(fontWeight: FontWeight.w800))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            child: Text('Account & Profile', style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.primary)),
          ),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.person_outline_rounded),
                  title: const Text('Profile Information'),
                  subtitle: const Text('Update your display name and email'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Profile settings opened.')),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.lock_outline_rounded),
                  title: const Text('Change Password'),
                  subtitle: const Text('Keep your account protected with a strong password'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Password update dialog coming soon.')),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            child: Text('Notifications', style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.primary)),
          ),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  value: _dailyReminders,
                  activeColor: AppTheme.primary,
                  onChanged: (v) => setState(() => _dailyReminders = v),
                  title: const Text('Daily Privacy Reminders'),
                  subtitle: const Text('Receive one practical privacy tip every day'),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  value: _securityAlerts,
                  activeColor: AppTheme.primary,
                  onChanged: (v) => setState(() => _securityAlerts = v),
                  title: const Text('Cyber Security Alerts'),
                  subtitle: const Text('Get notified about common online scams'),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  value: _quizReminders,
                  activeColor: AppTheme.primary,
                  onChanged: (v) => setState(() => _quizReminders = v),
                  title: const Text('Weekly Quiz Reminder'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            child: Text('Support & Info', style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.primary)),
          ),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.help_outline_rounded),
                  title: const Text('FAQ & Support'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const FaqScreen()),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.info_outline_rounded),
                  title: const Text('About Privora'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => AboutScreen(onLogout: widget.onLogout)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
