import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class HelplineBanner extends StatelessWidget {
  const HelplineBanner({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.primary.withOpacity(0.14),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Row(
        children: [
          Icon(Icons.support_agent_rounded, color: AppTheme.primary),
          SizedBox(width: 10),
          Expanded(child: Text('Cybercrime Helpline: Call 1930 or visit cybercrime.gov.in', style: TextStyle(fontWeight: FontWeight.w600))),
        ],
      ),
    );
  }
}

