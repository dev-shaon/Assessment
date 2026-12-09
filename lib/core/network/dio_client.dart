import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

class MockNoticeInterceptor extends Interceptor {
  List<Map<String, dynamic>>? _notices;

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
      final notices = await _loadNotices();

      await Future.delayed(const Duration(seconds: 5));

      final path = options.path;
      final method = options.method;

      if (method == 'GET' && path == '/notices') {
        final filter = options.queryParameters['filter'];

        final result = filter == 'unread'
            ? notices.where((item) => item['is_read'] == false).toList()
            : notices;

        handler.resolve(
          Response(
            requestOptions: options,
            statusCode: 200,
            data: {'notices': result},
          ),
        );
        return;
      }

      if (method == 'POST' && RegExp(r'^/notices/[^/]+/read$').hasMatch(path)) {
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
            data: {'message': 'Notice marked as read'},
          ),
        );
        return;
      }

      if (method == 'POST' && path == '/notices/read-all') {
        for (final notice in notices) {
          notice['is_read'] = true;
        }

        handler.resolve(
          Response(
            requestOptions: options,
            statusCode: 200,
            data: {'message': 'All notices marked as read'},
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

  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://mock.notice.api',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {'Content-Type': 'application/json'},
    ),
  )..interceptors.add(MockNoticeInterceptor());
}
