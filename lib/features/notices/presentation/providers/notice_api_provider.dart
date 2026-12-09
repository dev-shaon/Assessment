import 'package:assessment/core/network/dio_client.dart';
import 'package:assessment/features/notices/data/datasources/notice_local_data_source.dart';
import 'package:assessment/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:assessment/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:assessment/features/notices/domain/repositories/notice_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_api_provider.g.dart';

// Remote Data Source
@Riverpod(keepAlive: true)
NoticeRemoteDataSource noticeRemoteDataSource(Ref ref) {
  return NoticeRemoteDataSource(DioClient.dio);
}

// Local Data Source
@Riverpod(keepAlive: true)
NoticeLocalDataSource noticeLocalDataSource(Ref ref) {
  return NoticeLocalDataSource();
}

// Repository
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  return NoticeRepositoryImpl(
    ref.watch(noticeRemoteDataSourceProvider),
    ref.watch(noticeLocalDataSourceProvider),
  );
}
