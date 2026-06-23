import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/schedule_entry.dart';
import '../../providers/schedule_provider.dart';
import '../../providers/stats_provider.dart';
import '../../providers/user_provider.dart';
import '../../widgets/glass_button.dart';
import '../../widgets/glass_scaffold.dart';
import '../../widgets/slot_action_sheet.dart';
import '../../widgets/timeline_row.dart';
import 'widgets/all_done_card.dart';
import 'widgets/hero_card.dart';
import 'widgets/home_greeting.dart';
import 'widgets/next_pill_card.dart';
import 'widgets/no_pills_state.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(userNameProvider);
    final stats = ref.watch(statsProvider);
    final next = ref.watch(nextEntryProvider);
    final today = ref.watch(todayScheduleProvider);
    final actions = ref.read(scheduleActionsProvider);
    final now = DateTime.now();

    Future<void> open(ScheduleEntry e) => showSlotActions(
      context,
      entry: e,
      onTaken: () => actions.markTaken(e.pillId, e.scheduledAt),
      onSkipped: () => actions.markSkipped(e.pillId, e.scheduledAt),
      onClear: () => actions.clear(e.pillId, e.scheduledAt),
    );

    return GlassScaffold(
      bottomPadding: true,
      child: ListView(
        padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 120.h),
        children: [
          HomeGreeting(
            name: name,
            now: now,
            onSettings: () => context.go('/reminders'),
          ),
          Gap(22.h),
          HeroCard(stats: stats),
          Gap(22.h),
          if (next != null)
            NextPillCard(entry: next, onOpen: () => open(next))
          else if (today.isNotEmpty)
            const AllDoneCard()
          else
            NoPillsState(onAdd: () => context.go('/pills')),
          if (today.isNotEmpty) ...[
            Gap(28.h),
            Row(
              children: [
                Text('Bugungi jadval', style: AppText.h3),
                Gap(8.w),
                Text(
                  '${stats.todayTaken}/${stats.todayTotal}',
                  style: AppText.label.copyWith(color: AppColors.auroraTeal),
                ),
              ],
            ),
            Gap(14.h),
            for (final e in today) ...[
              TimelineRow(entry: e, onTap: () => open(e)),
              Gap(10.h),
            ],
          ],
        ],
      ),
    );
  }
}
