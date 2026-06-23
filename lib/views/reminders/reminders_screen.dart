import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/app_date_utils.dart';
import '../../icons/app_icons.dart';
import '../../providers/reminder_provider.dart';
import '../../widgets/glass_button.dart';
import '../../widgets/glass_scaffold.dart';
import '../../widgets/pressable.dart';
import '../../widgets/section_label.dart';
import '../../widgets/select_chip.dart';
import '../../widgets/time_wheel_sheet.dart';
import 'widgets/notification_test.dart';
import 'widgets/settings_card.dart';
import 'widgets/toggle_tile.dart';

class RemindersScreen extends ConsumerWidget {
  const RemindersScreen({super.key});

  String _beforeLabel(int m) {
    if (m == 0) return 'Aniq vaqtda';
    if (m >= 60) return '${m ~/ 60} soat';
    return '$m daqiqa';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(reminderSettingsProvider);
    final notifier = ref.read(reminderSettingsProvider.notifier);

    return GlassScaffold(
      bottomPadding: true,
      child: Column(
        children: [
          const AppHeader(
            title: 'Eslatmalar',
            subtitle: 'Bildirishnoma sozlamalari',
          ),
          Gap(12.h),
          Expanded(
            child: ListView(
              padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 120.h),
              children: [
                SettingsCard(
                  children: [
                    ToggleTile(
                      icon: AppIcon.bell,
                      accent: AppColors.auroraTeal,
                      title: 'Push bildirishnoma',
                      subtitle: 'Dori vaqtida eslatma yuborilsin',
                      value: s.pushEnabled,
                      onChanged: notifier.setPush,
                    ),
                  ],
                ),
                Gap(12.h),
                GlassButton(
                  label: 'Sinov bildirishnomasini yuborish',
                  icon: AppIcon.bolt,
                  onTap: () => runNotificationTest(context, ref),
                ),
                Gap(16.h),
                SectionLabel('Bildirishnoma ko\'rinishi'),
                SettingsCard(
                  children: [
                    ToggleTile(
                      icon: AppIcon.volume,
                      accent: AppColors.auroraIndigo,
                      title: 'Ovoz',
                      subtitle: 'Bildirishnoma ovozi',
                      value: s.soundEnabled,
                      onChanged: notifier.setSound,
                    ),
                    const _Divider(),
                    ToggleTile(
                      icon: AppIcon.vibrate,
                      accent: AppColors.auroraViolet,
                      title: 'Titroq',
                      subtitle: 'Qurilma tebransin',
                      value: s.vibrationEnabled,
                      onChanged: notifier.setVibration,
                    ),
                  ],
                ),
                Gap(16.h),
                SectionLabel('Eslatish vaqti'),
                SettingsCard(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Necha vaqt oldin eslatilsin',
                            style: AppText.bodyHi,
                          ),
                          Gap(14.h),
                          Wrap(
                            spacing: 10.w,
                            runSpacing: 10.h,
                            children: AppConstants.minutesBeforeOptions.map((
                              m,
                            ) {
                              return SelectChip(
                                label: _beforeLabel(m),
                                selected: s.minutesBefore.contains(m),
                                accent: AppColors.auroraTeal,
                                onTap: () => notifier.toggleMinutesBefore(m),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Gap(16.h),
                SectionLabel('Takroriy eslatma'),
                SettingsCard(
                  children: [
                    ToggleTile(
                      icon: AppIcon.repeat,
                      accent: AppColors.auroraCoral,
                      title: 'Qoldirilsa qaytarilsin',
                      subtitle: 'Ichilmaguncha qayta eslatadi',
                      value: s.repeatIfMissed,
                      onChanged: notifier.setRepeatIfMissed,
                    ),
                    if (s.repeatIfMissed) ...[
                      const _Divider(),
                      Padding(
                        padding: EdgeInsets.all(16.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Takrorlash intervali', style: AppText.bodyHi),
                            Gap(14.h),
                            Wrap(
                              spacing: 10.w,
                              runSpacing: 10.h,
                              children: const [5, 10, 15, 30].map((m) {
                                return SelectChip(
                                  label: '$m daqiqa',
                                  selected: s.repeatIntervalMinutes == m,
                                  accent: AppColors.auroraCoral,
                                  onTap: () => notifier.setRepeatInterval(m),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
                Gap(16.h),
                SectionLabel('Kunlik xulosa'),
                SettingsCard(
                  children: [
                    ToggleTile(
                      icon: AppIcon.sparkle,
                      accent: AppColors.auroraAmber,
                      title: 'Kunlik xulosa',
                      subtitle: 'Kun yakunida hisobot yuborilsin',
                      value: s.dailySummaryEnabled,
                      onChanged: notifier.setDailySummary,
                    ),
                    if (s.dailySummaryEnabled) ...[
                      const _Divider(),
                      Pressable(
                        onTap: () async {
                          final m = await showTimeWheelSheet(
                            context: context,
                            initialMinutes:
                                s.summaryHour * 60 + s.summaryMinute,
                          );
                          if (m != null) {
                            notifier.setSummaryTime(m ~/ 60, m % 60);
                          }
                        },
                        child: Padding(
                          padding: EdgeInsets.all(16.w),
                          child: Row(
                            children: [
                              LIcon(
                                AppIcon.clock,
                                size: 20.sp,
                                color: AppColors.auroraAmber,
                              ),
                              Gap(14.w),
                              Expanded(
                                child: Text(
                                  'Xulosa vaqti',
                                  style: AppText.bodyHi,
                                ),
                              ),
                              Text(
                                AppDate.fromMinutes(
                                  s.summaryHour * 60 + s.summaryMinute,
                                ),
                                style: AppText.numMd.copyWith(fontSize: 18.sp),
                              ),
                              Gap(8.w),
                              LIcon(
                                AppIcon.chevronRight,
                                size: 18.sp,
                                color: AppColors.textLow,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(height: 1, color: AppColors.strokeAt(0.08)),
    );
  }
}
