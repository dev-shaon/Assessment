import 'package:flutter_riverpod/flutter_riverpod.dart';

enum NoticeFilter { all, unread, exams, classes }

class NoticeFilterNotifier extends Notifier<NoticeFilter> {
  @override
  NoticeFilter build() {
    return NoticeFilter.all;
  }

  void selectFilter(NoticeFilter filter) {
    state = filter;
  }
}

final noticeFilterProvider =
    NotifierProvider<NoticeFilterNotifier, NoticeFilter>(
      NoticeFilterNotifier.new,
    );
