import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/app_date_utils.dart';
import '../../../providers/pill_provider.dart';
import '../../../providers/schedule_provider.dart';
import '../../../widgets/glass_button.dart';
import 'day_cell.dart';

class WeekStrip extends ConsumerStatefulWidget {
  const WeekStrip({super.key});

  @override
  ConsumerState<WeekStrip> createState() => _WeekStripState();
}

class _WeekStripState extends ConsumerState<WeekStrip> {
  static const _past = 5;
  static const _future = 30;
  late final ScrollController _controller;
  late final List<DateTime> _days;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    final start = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(const Duration(days: _past));
    _days = List.generate(
      _past + _future + 1,
      (i) => start.add(Duration(days: i)),
    );
    final itemWidth = 60.0;
    _controller = ScrollController(
      initialScrollOffset: (_past - 1).clamp(0, 999) * itemWidth,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selected = ref.watch(selectedDateProvider);
    final pills = ref.watch(pillsProvider);
    return SizedBox(
      height: 88.h,
      child: ListView.separated(
        controller: _controller,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        itemCount: _days.length,
        separatorBuilder: (_, _) => Gap(10.w),
        itemBuilder: (_, i) {
          final day = _days[i];
          final isSelected = AppDate.isSameDay(day, selected);
          final isToday = AppDate.isToday(day);
          final dots = pills
              .where((p) => p.isActive && p.isScheduledForDate(day))
              .map((p) => p.colorIndex)
              .toSet()
              .take(4)
              .map(AppColors.pill)
              .toList();
          return DayCell(
            day: day,
            selected: isSelected,
            isToday: isToday,
            dots: dots,
            onTap: () => ref.read(selectedDateProvider.notifier).select(day),
          );
        },
      ),
    );
  }
}
