import 'package:assessment/features/notices/data/datasources/notice_local_data_source.dart';
import 'package:assessment/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:assessment/features/notices/data/models/notice_model.dart';
import 'package:assessment/features/notices/domain/entities/notice_entity.dart';
import 'package:assessment/features/notices/domain/repositories/notice_repository.dart';

extension NoticeModelMapper on NoticeModel {
  NoticeEntity toEntity({bool? savedReadState}) => NoticeEntity(
    id: id,
    category: category,
    titleEn: titleEn,
    titleBn: titleBn,
    bodyEn: bodyEn,
    bodyBn: bodyBn,
    minutesAgo: minutesAgo,
    isRead: isRead || (savedReadState ?? false),
    link: link,
  );
}

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl(this._remote, this._local);

  final NoticeRemoteDataSource _remote;
  final NoticeLocalDataSource _local;

  @override
  Future<List<NoticeEntity>> getNotices() async {
    final models = await _remote.getNotices();
    final savedReadIds = await _local.getReadNoticeIds();

    return models.map((model) {
      return model.toEntity(savedReadState: savedReadIds.contains(model.id));
    }).toList();
  }

  @override
  Future<void> markAsRead(String noticeId) async {
    await _remote.markAsRead(noticeId);
    await _local.saveReadNoticeId(noticeId);
  }

  @override
  Future<void> markAllAsRead() async {
    final models = await _remote.getNotices();

    await _remote.markAllAsRead();

    final allIds = models.map((model) => model.id).toList();

    await _local.saveAllReadNoticeIds(allIds);
  }
}
