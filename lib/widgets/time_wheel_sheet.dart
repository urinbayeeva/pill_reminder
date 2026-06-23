import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/glass_tokens.dart';
import 'glass_button.dart';
import 'glass_sheet.dart';

Future<int?> showTimeWheelSheet({
  required BuildContext context,
  int initialMinutes = 480,
}) {
  return showGlassSheet<int>(
    context: context,
    builder: (_) => _TimeWheel(initialMinutes: initialMinutes),
  );
}

class _TimeWheel extends StatefulWidget {
  const _TimeWheel({required this.initialMinutes});
  final int initialMinutes;

  @override
  State<_TimeWheel> createState() => _TimeWheelState();
}

class _TimeWheelState extends State<_TimeWheel> {
  late int _hour = (widget.initialMinutes ~/ 60).clamp(0, 23);
  late int _minute = widget.initialMinutes % 60;
  late final FixedExtentScrollController _hc = FixedExtentScrollController(
    initialItem: _hour,
  );
  late final FixedExtentScrollController _mc = FixedExtentScrollController(
    initialItem: _minute,
  );

  @override
  void dispose() {
    _hc.dispose();
    _mc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GlassSheet(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Vaqtni tanlang', style: AppText.h2),
          Gap(6.h),
          Text(
            '${_two(_hour)} : ${_two(_minute)}',
            style: AppText.numLg.copyWith(color: AppColors.auroraTeal),
          ),
          Gap(14.h),
          SizedBox(
            height: 190.h,
            child: Stack(
              children: [
                Center(
                  child: Container(
                    height: 52.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(GlassTokens.rSm),
                      color: AppColors.glassFill(0.07),
                      border: GlassTokens.hairline(o: 0.12),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: _wheel(
                        controller: _hc,
                        count: 24,
                        onChanged: (v) => setState(() => _hour = v),
                        builder: (i) => _two(i),
                      ),
                    ),
                    Text(
                      ':',
                      style: AppText.numMd.copyWith(color: AppColors.textMid),
                    ),
                    Expanded(
                      child: _wheel(
                        controller: _mc,
                        count: 60,
                        onChanged: (v) => setState(() => _minute = v),
                        builder: (i) => _two(i),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Gap(18.h),
          Row(
            children: [
              Expanded(
                child: GlassButton(
                  label: 'Bekor',
                  onTap: () => Navigator.of(context).pop(),
                ),
              ),
              Gap(12.w),
              Expanded(
                child: PrimaryButton(
                  label: 'Qo\'shish',
                  onTap: () => Navigator.of(context).pop(_hour * 60 + _minute),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _wheel({
    required FixedExtentScrollController controller,
    required int count,
    required ValueChanged<int> onChanged,
    required String Function(int) builder,
  }) {
    return ListWheelScrollView.useDelegate(
      controller: controller,
      itemExtent: 52.h,
      perspective: 0.004,
      diameterRatio: 1.6,
      physics: const FixedExtentScrollPhysics(),
      onSelectedItemChanged: onChanged,
      childDelegate: ListWheelChildBuilderDelegate(
        childCount: count,
        builder: (ctx, i) {
          return Center(
            child: Text(
              builder(i),
              style: AppText.numMd.copyWith(fontSize: 24.sp),
            ),
          );
        },
      ),
    );
  }

  String _two(int v) => v.toString().padLeft(2, '0');
}
