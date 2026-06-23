import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_text_styles.dart';
import '../../../icons/app_icons.dart';
import '../../../providers/user_provider.dart';
import '../../../widgets/glass_button.dart';
import '../../../widgets/glass_sheet.dart';
import '../../../widgets/glass_text_field.dart';

Future<void> showEditNameSheet(BuildContext context, String current) {
  return showGlassSheet<void>(
    context: context,
    builder: (_) => EditNameSheet(current: current),
  );
}

class EditNameSheet extends ConsumerStatefulWidget {
  const EditNameSheet({super.key, required this.current});
  final String current;

  @override
  ConsumerState<EditNameSheet> createState() => _EditNameSheetState();
}

class _EditNameSheetState extends ConsumerState<EditNameSheet> {
  late final TextEditingController _ctrl = TextEditingController(
    text: widget.current,
  );

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GlassSheet(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Ismni tahrirlash', style: AppText.h2),
          Gap(18.h),
          GlassTextField(
            controller: _ctrl,
            label: 'Ismingiz',
            icon: AppIcon.user,
            autofocus: true,
            textInputAction: TextInputAction.done,
          ),
          Gap(22.h),
          PrimaryButton(
            label: 'Saqlash',
            icon: AppIcon.check,
            onTap: () async {
              final v = _ctrl.text.trim();
              if (v.length < 2) return;
              await ref.read(userNameProvider.notifier).setName(v);
              if (context.mounted) Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}
