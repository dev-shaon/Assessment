import 'package:dio/dio.dart';

import '../models/notice_model.dart';

class NoticeRemoteDataSource {
  final Dio dio;

  NoticeRemoteDataSource(this.dio);

  Future<List<NoticeModel>> getNotices({bool unreadOnly = false}) async {
    final response = await dio.get(
      '/notices',
      queryParameters: unreadOnly ? {'filter': 'unread'} : null,
    );

    final noticeResponse = NoticeResponse.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );

    return noticeResponse.notices;
  }

  Future<void> markAsRead(String id) async {
    await dio.post('/notices/$id/read');
  }

  Future<void> markAllAsRead() async {
    await dio.post('/notices/read-all');
  }
}
