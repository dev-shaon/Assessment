import 'package:assessment/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:assessment/features/notices/data/models/notice_model.dart';
import 'package:assessment/features/notices/domain/entities/notice_entity.dart';
import 'package:assessment/features/notices/domain/repositories/notice_repository.dart';

extension NoticeModelMapper on NoticeModel {
  NoticeEntity toEntity() => NoticeEntity(
    id: id,
    category: category,
    titleEn: titleEn,
    titleBn: titleBn,
    bodyEn: bodyEn,
    bodyBn: bodyBn,
    minutesAgo: minutesAgo,
    isRead: isRead,
    link: link,
  );
}

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl(this._remote);
  final NoticeRemoteDataSource _remote;

  @override
  Future<List<NoticeEntity>> getNotices() async {
    final models = await _remote.getNotices();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> markAsRead(String noticeId) => _remote.markAsRead(noticeId);

  @override
  Future<void> markAllAsRead() => _remote.markAllAsRead();
}
