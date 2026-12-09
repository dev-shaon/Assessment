import 'package:assessment/features/notices/domain/entities/notice_entity.dart';
import 'package:assessment/features/notices/presentation/providers/notice_api_provider.dart';
import 'package:assessment/features/notices/presentation/providers/notice_filter_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SaveFailure {
  const SaveFailure({required this.noticeId});

  final String? noticeId;
}

class SaveFailureNotifier extends Notifier<SaveFailure?> {
  @override
  SaveFailure? build() => null;

  void report({String? noticeId}) => state = SaveFailure(noticeId: noticeId);
}

final saveFailureProvider = NotifierProvider<SaveFailureNotifier, SaveFailure?>(
  SaveFailureNotifier.new,
);

class NoticeListNotifier extends AsyncNotifier<List<NoticeEntity>> {
  final Set<String> _pending = {};
  bool _markingAll = false;

  @override
  Future<List<NoticeEntity>> build() async {
    final notices = await ref.watch(noticeRepositoryProvider).getNotices();

    notices.sort((a, b) => a.minutesAgo.compareTo(b.minutesAgo));

    return notices;
  }

  Future<void> markAsRead(String id) async {
    final current = state.value;
    if (current == null) return;

    final index = current.indexWhere((n) => n.id == id);
    if (index == -1 || current[index].isRead) return;
    if (_pending.contains(id)) return;

    _pending.add(id);
    state = AsyncData(_setRead(current, id, true));
    try {
      await ref.read(noticeRepositoryProvider).markAsRead(id);
    } catch (_) {
      state = AsyncData(_setRead(state.value ?? current, id, false));
      ref.read(saveFailureProvider.notifier).report(noticeId: id);
    } finally {
      _pending.remove(id);
    }
  }

  Future<void> markAllAsRead() async {
    final current = state.value;
    if (current == null || _markingAll) return;

    final unreadIds = current.where((n) => !n.isRead).map((n) => n.id).toSet();
    if (unreadIds.isEmpty) return;

    _markingAll = true;
    state = AsyncData([for (final n in current) n.copyWith(isRead: true)]);

    try {
      await ref.read(noticeRepositoryProvider).markAllAsRead();
    } catch (_) {
      final latest = state.value ?? current;
      state = AsyncData([
        for (final n in latest)
          if (unreadIds.contains(n.id)) n.copyWith(isRead: false) else n,
      ]);
      ref.read(saveFailureProvider.notifier).report();
    } finally {
      _markingAll = false;
    }
  }

  Future<void> retry(SaveFailure failure) {
    final id = failure.noticeId;
    return id == null ? markAllAsRead() : markAsRead(id);
  }

  List<NoticeEntity> _setRead(List<NoticeEntity> list, String id, bool isRead) {
    return [
      for (final n in list)
        if (n.id == id) n.copyWith(isRead: isRead) else n,
    ];
  }
}

final noticeListProvider =
    AsyncNotifierProvider<NoticeListNotifier, List<NoticeEntity>>(
      NoticeListNotifier.new,
    );

final filteredNoticesProvider =
    Provider.family<List<NoticeEntity>, List<NoticeEntity>>((ref, notices) {
      final selectedFilter = ref.watch(noticeFilterProvider);

      switch (selectedFilter) {
        case NoticeFilter.all:
          return notices;

        case NoticeFilter.unread:
          return notices.where((notice) => !notice.isRead).toList();

        case NoticeFilter.exams:
          return notices
              .where((notice) => notice.category.toLowerCase() == 'exams')
              .toList();

        case NoticeFilter.classes:
          return notices
              .where((notice) => notice.category.toLowerCase() == 'classes')
              .toList();
      }
    });
