import '../entities/notice_entity.dart';

abstract class NoticeRepository {
  Future<List<NoticeEntity>> getNotices();

  Future<void> markAsRead(String noticeId);

  Future<void> markAllAsRead();
}
