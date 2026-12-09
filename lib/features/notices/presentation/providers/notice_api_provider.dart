import 'package:assessment/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:assessment/features/notices/domain/repositories/notice_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/dio_client.dart';
import '../../data/datasources/notice_remote_data_source.dart';

final noticeRemoteDataSourceProvider = Provider<NoticeRemoteDataSource>((ref) {
  return NoticeRemoteDataSource(DioClient.dio);
});

final noticeRepositoryProvider = Provider<NoticeRepository>((ref) {
  return NoticeRepositoryImpl(ref.watch(noticeRemoteDataSourceProvider));
});
