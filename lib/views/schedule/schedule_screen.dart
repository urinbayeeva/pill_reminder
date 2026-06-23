import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/app_date_utils.dart';
import '../../icons/app_icons.dart';
import '../../models/schedule_entry.dart';
import '../../providers/schedule_provider.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/glass_button.dart';
import '../../widgets/glass_scaffold.dart';
import '../../widgets/slot_action_sheet.dart';
import '../../widgets/timeline_row.dart';
import 'widgets/month_strip.dart';
import 'widgets/week_strip.dart';

class ScheduleScreen extends ConsumerWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedDateProvider);
    final entries = ref.watch(selectedDateScheduleProvider);
    final actions = ref.read(scheduleActionsProvider);

    final taken = entries.where((e) => e.status == SlotStatus.taken).length;

    Future<void> open(ScheduleEntry e) => showSlotActions(
      context,
      entry: e,
      onTaken: () => actions.markTaken(e.pillId, e.scheduledAt),
      onSkipped: () => actions.markSkipped(e.pillId, e.scheduledAt),
      onClear: () => actions.clear(e.pillId, e.scheduledAt),
    );

    return GlassScaffold(
      bottomPadding: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppHeader(
            title: 'Jadval',
            subtitle: AppDate.isToday(selected)
                ? 'Bugun · ${AppDate.dayMonth(selected)}'
                : AppDate.headerDate(selected),
          ),
          Gap(14.h),
          const MonthStrip(),
          Gap(14.h),
          const WeekStrip(),
          Gap(18.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Row(
              children: [
                SizedBox(
                  width: 48.w,
                  child: Text('Vaqt', style: AppText.label),
                ),
                Gap(12.w),
                Text('Dori', style: AppText.label),
                const Spacer(),
                Text(
                  '$taken / ${entries.length}',
                  style: AppText.label.copyWith(color: AppColors.accent),
                ),
              ],
            ),
          ),
          Gap(12.h),
          Expanded(
            child: entries.isEmpty
                ? EmptyState(
                    icon: AppIcon.calendar,
                    title: 'Bu kunda dori yo\'q',
                    message:
                        'Tanlangan kunda rejalashtirilgan dorilar mavjud emas.',
                  )
                : ListView.separated(
                    padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 120.h),
                    itemCount: entries.length,
                    separatorBuilder: (_, _) => Gap(12.h),
                    itemBuilder: (_, i) => TimelineRow(
                      entry: entries[i],
                      onTap: () => open(entries[i]),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
