import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/pill.dart';
import 'service_providers.dart';

class PillNotifier extends Notifier<List<Pill>> {
  @override
  List<Pill> build() => ref.read(hiveServiceProvider).getAllPills();

  Future<void> addPill(Pill pill) async {
    final hive = ref.read(hiveServiceProvider);
    await hive.savePill(pill);
    await ref
        .read(notificationServiceProvider)
        .schedulePillNotifications(pill, hive.getSettings());
    state = hive.getAllPills();
  }

  Future<void> updatePill(Pill pill) async {
    final hive = ref.read(hiveServiceProvider);
    await hive.savePill(pill);
    await ref
        .read(notificationServiceProvider)
        .reschedulePillNotifications(pill, hive.getSettings());
    state = hive.getAllPills();
  }

  Future<void> deletePill(String pillId) async {
    final hive = ref.read(hiveServiceProvider);
    await hive.deletePill(pillId);
    await hive.deleteLogsForPill(pillId);
    await ref.read(notificationServiceProvider).cancelPillNotifications(pillId);
    state = hive.getAllPills();
    ref.read(logRevisionProvider.notifier).bump();
  }

  Future<void> toggleActive(String pillId) async {
    final pill = state.firstWhere((p) => p.id == pillId);
    await updatePill(pill.copyWith(isActive: !pill.isActive));
  }

  int get activeCount => state.where((p) => p.isActive).length;
}

final pillsProvider = NotifierProvider<PillNotifier, List<Pill>>(
  PillNotifier.new,
);
