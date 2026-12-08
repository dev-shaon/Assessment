import 'package:flutter_riverpod/flutter_riverpod.dart';

class ExpandedNoticeNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void toggle(String noticeId) {
    state = state == noticeId ? null : noticeId;
  }
}

final expandedNoticeProvider =
    NotifierProvider<ExpandedNoticeNotifier, String?>(
      ExpandedNoticeNotifier.new,
    );
