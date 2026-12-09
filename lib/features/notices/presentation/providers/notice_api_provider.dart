import 'package:assessment/core/network/dio_client.dart';
import 'package:assessment/features/notices/data/datasources/notice_local_data_source.dart';
import 'package:assessment/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:assessment/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:assessment/features/notices/domain/repositories/notice_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Remote Data Source
final noticeRemoteDataSourceProvider = Provider<NoticeRemoteDataSource>((ref) {
  return NoticeRemoteDataSource(DioClient.dio);
});

// Local Data Source
final noticeLocalDataSourceProvider = Provider<NoticeLocalDataSource>((ref) {
  return NoticeLocalDataSource();
});

// Repository
final noticeRepositoryProvider = Provider<NoticeRepository>((ref) {
  return NoticeRepositoryImpl(
    ref.watch(noticeRemoteDataSourceProvider),
    ref.watch(noticeLocalDataSourceProvider),
  );
});
