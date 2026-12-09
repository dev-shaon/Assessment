import 'package:shared_preferences/shared_preferences.dart';

class NoticeLocalDataSource {
  static const String _readNoticeIdsKey = 'read_notice_ids';

  Future<Set<String>> getReadNoticeIds() async {
    final prefs = await SharedPreferences.getInstance();

    final ids = prefs.getStringList(_readNoticeIdsKey) ?? [];

    return ids.toSet();
  }

  Future<void> saveReadNoticeId(String noticeId) async {
    final prefs = await SharedPreferences.getInstance();

    final ids = prefs.getStringList(_readNoticeIdsKey) ?? [];

    if (!ids.contains(noticeId)) {
      ids.add(noticeId);
      await prefs.setStringList(_readNoticeIdsKey, ids);
    }
  }

  Future<void> saveAllReadNoticeIds(List<String> noticeIds) async {
    final prefs = await SharedPreferences.getInstance();

    final ids = prefs.getStringList(_readNoticeIdsKey) ?? [];

    final updatedIds = {...ids, ...noticeIds}.toList();

    await prefs.setStringList(_readNoticeIdsKey, updatedIds);
  }
}
