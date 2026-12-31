import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class PrivoraLogo extends StatelessWidget {
  const PrivoraLogo({super.key, this.size = 56});
  final double size;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: Icon(Icons.shield_rounded, color: AppTheme.textOnPrimary, size: size * 0.55),
    );
  }
}

