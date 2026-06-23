import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constants/app_constants.dart';
import '../../icons/app_icons.dart';
import '../../models/pill.dart';
import '../../providers/pill_provider.dart';
import '../../providers/reminder_provider.dart';
import '../../widgets/glass_button.dart';
import '../../widgets/glass_sheet.dart';
import '../../widgets/time_wheel_sheet.dart';
import 'widgets/step_header.dart';
import 'widgets/step_info.dart';
import 'widgets/step_reminder.dart';
import 'widgets/step_schedule.dart';

Future<void> showAddPillSheet(BuildContext context, {Pill? existing}) {
  return showGlassSheet<void>(
    context: context,
    builder: (_) => _AddPillFlow(existing: existing),
  );
}

class _AddPillFlow extends ConsumerStatefulWidget {
  const _AddPillFlow({this.existing});
  final Pill? existing;

  @override
  ConsumerState<_AddPillFlow> createState() => _AddPillFlowState();
}

class _AddPillFlowState extends ConsumerState<_AddPillFlow> {
  final _pageController = PageController();
  int _step = 0;

  late final _nameCtrl = TextEditingController(
    text: widget.existing?.name ?? '',
  );
  late final _doseCtrl = TextEditingController(
    text: widget.existing?.dose ?? '',
  );
  late final _noteCtrl = TextEditingController(
    text: widget.existing?.note ?? '',
  );

  late int _colorIndex = widget.existing?.colorIndex ?? 0;
  late String _frequency = widget.existing?.frequency ?? AppConstants.freqDaily;
  late final Set<int> _customDays = {...?widget.existing?.customDays};
  late final Set<int> _times = {...?widget.existing?.scheduledMinutes};
  late bool _remind = widget.existing?.isActive ?? true;
  late final Set<int> _minutesBefore = {
    ...ref.read(reminderSettingsProvider).minutesBefore,
  };

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    _nameCtrl.addListener(_refresh);
    _doseCtrl.addListener(_refresh);
  }

  void _refresh() => setState(() {});

  @override
  void dispose() {
    _pageController.dispose();
    _nameCtrl.dispose();
    _doseCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  bool get _step1Valid =>
      _nameCtrl.text.trim().length >= 2 && _doseCtrl.text.trim().isNotEmpty;

  bool get _step2Valid =>
      _times.isNotEmpty &&
      (_frequency != AppConstants.freqCustom || _customDays.isNotEmpty);

  bool get _canContinue =>
      _step == 0 ? _step1Valid : (_step == 1 ? _step2Valid : true);

  void _next() {
    if (_step < 2) {
      setState(() => _step++);
      _pageController.animateToPage(
        _step,
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    } else {
      _save();
    }
  }

  void _back() {
    if (_step == 0) {
      Navigator.of(context).pop();
      return;
    }
    setState(() => _step--);
    _pageController.animateToPage(
      _step,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _save() async {
    final times = _times.toList()..sort();
    await ref
        .read(reminderSettingsProvider.notifier)
        .setMinutesBefore(_minutesBefore.toList());

    if (_isEdit) {
      final updated = widget.existing!.copyWith(
        name: _nameCtrl.text.trim(),
        dose: _doseCtrl.text.trim(),
        colorIndex: _colorIndex,
        scheduledMinutes: times,
        frequency: _frequency,
        customDays: _customDays.toList()..sort(),
        isActive: _remind,
        note: _noteCtrl.text.trim().isEmpty ? null : _noteCtrl.text.trim(),
      );
      await ref.read(pillsProvider.notifier).updatePill(updated);
    } else {
      final pill = Pill(
        name: _nameCtrl.text.trim(),
        dose: _doseCtrl.text.trim(),
        colorIndex: _colorIndex,
        scheduledMinutes: times,
        frequency: _frequency,
        customDays: _customDays.toList()..sort(),
        isActive: _remind,
        note: _noteCtrl.text.trim().isEmpty ? null : _noteCtrl.text.trim(),
      );
      await ref.read(pillsProvider.notifier).addPill(pill);
    }
    if (mounted) Navigator.of(context).pop();
  }

  static const _titles = ['Maʼlumot', 'Jadval', 'Eslatma'];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 0.9.sh,
      child: GlassSheet(
        padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 18.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            StepHeader(
              step: _step,
              title: _isEdit ? 'Dorini tahrirlash' : 'Yangi dori',
              subtitle: _titles[_step],
            ),
            Gap(18.h),
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  StepInfo(
                    nameCtrl: _nameCtrl,
                    doseCtrl: _doseCtrl,
                    colorIndex: _colorIndex,
                    onColor: (i) => setState(() => _colorIndex = i),
                  ),
                  StepSchedule(
                    frequency: _frequency,
                    customDays: _customDays,
                    times: _times,
                    colorIndex: _colorIndex,
                    onFrequency: (f) => setState(() => _frequency = f),
                    onToggleDay: (d) => setState(() {
                      _customDays.contains(d)
                          ? _customDays.remove(d)
                          : _customDays.add(d);
                    }),
                    onToggleTime: (m) => setState(() {
                      _times.contains(m) ? _times.remove(m) : _times.add(m);
                    }),
                    onAddTime: _pickTime,
                  ),
                  StepReminder(
                    remind: _remind,
                    minutesBefore: _minutesBefore,
                    noteCtrl: _noteCtrl,
                    onRemind: (v) => setState(() => _remind = v),
                    onToggleBefore: (m) => setState(() {
                      _minutesBefore.contains(m)
                          ? _minutesBefore.remove(m)
                          : _minutesBefore.add(m);
                    }),
                  ),
                ],
              ),
            ),
            Gap(14.h),
            Row(
              children: [
                Expanded(
                  child: GlassButton(
                    label: _step == 0 ? 'Bekor' : 'Orqaga',
                    onTap: _back,
                  ),
                ),
                Gap(12.w),
                Expanded(
                  flex: 2,
                  child: PrimaryButton(
                    label: _step == 2
                        ? (_isEdit ? 'Saqlash' : 'Qo\'shish')
                        : 'Davom etish',
                    icon: _step == 2 ? AppIcon.check : AppIcon.chevronRight,
                    enabled: _canContinue,
                    onTap: _next,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickTime() async {
    final m = await showTimeWheelSheet(context: context, initialMinutes: 480);
    if (m != null) setState(() => _times.add(m));
  }
}
