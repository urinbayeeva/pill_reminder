import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../icons/app_icons.dart';
import '../../providers/pill_provider.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/glass_button.dart';
import '../../widgets/glass_scaffold.dart';
import 'add_pill_screen.dart';
import 'pill_detail_sheet.dart';
import 'widgets/pill_list_card.dart';

class PillsScreen extends ConsumerWidget {
  const PillsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pills = ref.watch(pillsProvider);

    return GlassScaffold(
      bottomPadding: true,
      child: Column(
        children: [
          AppHeader(
            title: 'Dorilar',
            subtitle: '${pills.length} ta dori',
            trailing: GlassIconButton(
              icon: AppIcon.plus,
              onTap: () => showAddPillSheet(context),
            ),
          ),
          Gap(8.h),
          Expanded(
            child: pills.isEmpty
                ? EmptyState(
                    icon: AppIcon.capsule,
                    title: 'Dorilar ro\'yxati bo\'sh',
                    message:
                        'Doringizni qo\'shing — nomi, dozasi va qabul vaqtini belgilang.',
                    action: PrimaryButton(
                      label: 'Dori qo\'shish',
                      icon: AppIcon.plus,
                      expand: false,
                      onTap: () => showAddPillSheet(context),
                    ),
                  )
                : ListView.separated(
                    padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 120.h),
                    itemCount: pills.length,
                    separatorBuilder: (_, _) => Gap(12.h),
                    itemBuilder: (_, i) => PillListCard(
                      pill: pills[i],
                      onTap: () => showPillDetail(context, pills[i]),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
