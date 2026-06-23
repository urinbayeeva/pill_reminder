import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/glass_tokens.dart';
import '../../../icons/app_icons.dart';
import '../../../providers/service_providers.dart';
import '../../../widgets/glass_button.dart';
import '../../../widgets/glass_sheet.dart';
import '../../../widgets/liquid_glass.dart';

Future<void> runNotificationTest(BuildContext context, WidgetRef ref) async {
  final svc = ref.read(notificationServiceProvider);
  final granted = await svc.requestPermissions();
  if (granted) {
    await svc.showTestNow();
    await svc.scheduleTestIn(const Duration(seconds: 10));
  }
  if (!context.mounted) return;

  showGlassSheet<void>(
    context: context,
    builder: (ctx) => GlassSheet(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LiquidGlass(
            radius: GlassTokens.rMd,
            width: 64.w,
            height: 64.w,
            shadow: false,
            child: Center(
              child: LIcon(
                granted ? AppIcon.bell : AppIcon.info,
                size: 28.sp,
                color: granted ? AppColors.success : AppColors.warning,
              ),
            ),
          ),
          Gap(16.h),
          Text(
            granted ? 'Sinov yuborildi' : 'Ruxsat berilmagan',
            style: AppText.h2,
            textAlign: TextAlign.center,
          ),
          Gap(8.h),
          Text(
            granted
                ? 'Ilovani fonga o\'tkazing — darhol bitta, 10 soniyadan keyin yana bitta bildirishnoma kelishi kerak.'
                : 'Bildirishnoma ruxsati yo\'q. Telefon Sozlamalar → Pillab → Bildirishnomalar dan yoqing.',
            style: AppText.body,
            textAlign: TextAlign.center,
          ),
          Gap(22.h),
          PrimaryButton(
            label: 'Tushunarli',
            onTap: () => Navigator.of(ctx).pop(),
          ),
        ],
      ),
    ),
  );
}
