import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'expanded_notice_provider.g.dart';

@Riverpod(keepAlive: true)
class ExpandedNoticeController extends _$ExpandedNoticeController {
  @override
  String? build() => null;

  void toggle(String noticeId) {
    state = state == noticeId ? null : noticeId;
  }
}
