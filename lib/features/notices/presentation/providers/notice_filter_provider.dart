import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_filter_provider.g.dart';

enum NoticeFilter { all, unread, exams, classes }

@riverpod
class NoticeFilterController extends _$NoticeFilterController {
  @override
  NoticeFilter build() {
    return NoticeFilter.all;
  }

  void selectFilter(NoticeFilter filter) {
    state = filter;
  }
}
