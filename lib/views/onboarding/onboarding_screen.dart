import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/glass_tokens.dart';
import '../../icons/app_icons.dart';
import '../../providers/service_providers.dart';
import '../../providers/user_provider.dart';
import '../../widgets/glass_button.dart';
import '../../widgets/glass_scaffold.dart';
import '../../widgets/glass_text_field.dart';
import '../../widgets/liquid_glass.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = TextEditingController();
  bool _valid = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      final v = _controller.text.trim().length >= 2;
      if (v != _valid) setState(() => _valid = v);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _start() async {
    if (!_valid) return;
    await ref.read(userNameProvider.notifier).setName(_controller.text);
    await ref.read(notificationServiceProvider).requestPermissions();
    if (mounted) context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    return GlassScaffold(
      tint: AppColors.auroraViolet,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 24.h),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: 0.82.sh),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 0.10.sh),
              _Logo(),
              Gap(36.h),
              Text(
                'Salomatlik\nsizning qo\'lingizda',
                style: AppText.display.copyWith(height: 1.06),
              ),
              Gap(14.h),
              Text(
                'Dorilaringizni qo\'shing, vaqtini belgilang — '
                'qolganini Pillab eslatadi.',
                style: AppText.body.copyWith(fontSize: 15.5.sp),
              ),
              Gap(40.h),
              GlassTextField(
                controller: _controller,
                label: 'Ismingiz',
                hint: 'Masalan, Samandar',
                icon: AppIcon.user,
                autofocus: false,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _start(),
              ),
              Gap(28.h),
              PrimaryButton(
                label: 'Boshlash',
                icon: AppIcon.bolt,
                enabled: _valid,
                onTap: _start,
              ),
              Gap(16.h),
              Row(
                children: [
                  LIcon(AppIcon.shield, size: 16.sp, color: AppColors.textLow),
                  Gap(8.w),
                  Expanded(
                    child: Text(
                      'Ma\'lumotlaringiz faqat shu qurilmada saqlanadi.',
                      style: AppText.caption,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        LiquidGlass(
          radius: GlassTokens.rLg,
          width: 68.w,
          height: 68.w,
          glow: AppColors.auroraTeal,
          tintTop: 0.20,
          child: Center(
            child: LIcon(
              AppIcon.capsule,
              size: 34.sp,
              color: AppColors.auroraTeal,
            ),
          ),
        ),
        Gap(14.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Pillab', style: AppText.h1),
            Text('Dori eslatuvchi', style: AppText.label),
          ],
        ),
      ],
    );
  }
}
