import 'package:flutter/widgets.dart';

import '../../../core/theme/glass_tokens.dart';
import '../../../widgets/liquid_glass.dart';

class SettingsCard extends StatelessWidget {
  const SettingsCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LiquidGlass(
      radius: GlassTokens.rLg,
      child: Column(children: children),
    );
  }
}
