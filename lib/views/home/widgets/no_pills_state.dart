import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../icons/app_icons.dart';
import '../../../widgets/empty_state.dart';
import '../../../widgets/glass_button.dart';

class NoPillsState extends StatelessWidget {
  const NoPillsState({super.key, required this.onAdd});
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 28.h),
      child: EmptyState(
        icon: AppIcon.capsule,
        title: 'Hali dori yo\'q',
        message: 'Birinchi doringizni qo\'shing va biz vaqtida eslatamiz.',
        action: PrimaryButton(
          label: 'Dori qo\'shish',
          icon: AppIcon.plus,
          expand: false,
          onTap: onAdd,
        ),
      ),
    );
  }
}
