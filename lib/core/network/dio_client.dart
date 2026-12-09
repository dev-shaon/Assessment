import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

class MockNoticeInterceptor extends Interceptor {
  List<Map<String, dynamic>>? _notices;

  bool _failNextLoad = false;
  bool _failNextSave = false;

  void Function()? onLoadFailureConsumed;
  void Function()? onSaveFailureConsumed;

  bool get failNextLoad => _failNextLoad;
  bool get failNextSave => _failNextSave;

  void setFailNextLoad(bool value) {
    _failNextLoad = value;
  }

  void setFailNextSave(bool value) {
    _failNextSave = value;
  }

  Future<List<Map<String, dynamic>>> _loadNotices() async {
    if (_notices != null) return _notices!;

    final jsonString = await rootBundle.loadString('assets/data/notices.json');

    final decoded = jsonDecode(jsonString) as Map<String, dynamic>;

    _notices = (decoded['notices'] as List)
        .map((item) => Map<String, dynamic>.from(item as Map))
        .toList();

    return _notices!;
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final path = options.path;
      final method = options.method;

      final isLoadRequest = method == 'GET' && path == '/notices';

      final isSingleSaveRequest =
          method == 'POST' && RegExp(r'^/notices/[^/]+/read$').hasMatch(path);

      final isAllSaveRequest = method == 'POST' && path == '/notices/read-all';

      final isSaveRequest = isSingleSaveRequest || isAllSaveRequest;

      final shouldFail =
          (isLoadRequest && _failNextLoad) || (isSaveRequest && _failNextSave);

      if (isLoadRequest && _failNextLoad) {
        _failNextLoad = false;
        onLoadFailureConsumed?.call();
      }

      if (isSaveRequest && _failNextSave) {
        _failNextSave = false;
        onSaveFailureConsumed?.call();
      }

      await Future.delayed(const Duration(seconds: 5));

      if (shouldFail) {
        handler.reject(
          DioException(
            requestOptions: options,
            type: DioExceptionType.connectionError,
            message: 'Debug: Simulated one-time request failure',
          ),
        );
        return;
      }

      final notices = await _loadNotices();

      if (isLoadRequest) {
        final filter = options.queryParameters['filter'];

        final result = filter == 'unread'
            ? notices.where((item) => item['is_read'] == false).toList()
            : notices;

        handler.resolve(
          Response(
            requestOptions: options,
            statusCode: 200,
            data: {
              'server_time': DateTime.now().toIso8601String(),
              'notices': result,
            },
          ),
        );
        return;
      }

      if (isSingleSaveRequest) {
        final id = path.split('/')[2];

        final index = notices.indexWhere((item) => item['id'] == id);

        if (index == -1) {
          handler.resolve(
            Response(
              requestOptions: options,
              statusCode: 404,
              data: {'message': 'Notice not found'},
            ),
          );
          return;
        }

        notices[index]['is_read'] = true;

        handler.resolve(
          Response(
            requestOptions: options,
            statusCode: 200,
            data: {'id': id, 'is_read': true},
          ),
        );
        return;
      }

      if (isAllSaveRequest) {
        final unreadCount = notices
            .where((notice) => notice['is_read'] == false)
            .length;

        for (final notice in notices) {
          notice['is_read'] = true;
        }

        handler.resolve(
          Response(
            requestOptions: options,
            statusCode: 200,
            data: {'updated': unreadCount},
          ),
        );
        return;
      }

      handler.resolve(
        Response(
          requestOptions: options,
          statusCode: 404,
          data: {'message': 'Endpoint not found'},
        ),
      );
    } catch (error) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: error,
          type: DioExceptionType.unknown,
        ),
      );
    }
  }
}

class DioClient {
  DioClient._();

  static final MockNoticeInterceptor mockInterceptor = MockNoticeInterceptor();

  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://mock.notice.api',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {'Content-Type': 'application/json'},
    ),
  )..interceptors.add(mockInterceptor);
}
