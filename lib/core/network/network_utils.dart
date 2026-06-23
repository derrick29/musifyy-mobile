import 'dart:async';

import 'package:dio/dio.dart';
import 'package:musifyy/core/errors/app_failure.dart';

Uri requireHttpUri(String value, {required String label}) {
  final uri = Uri.tryParse(value.trim());
  if (uri == null ||
      !uri.hasAuthority ||
      (uri.scheme != 'http' && uri.scheme != 'https')) {
    throw ConfigurationFailure(
      '$label must be a complete http:// or https:// URL.',
    );
  }
  return uri;
}

String withoutTrailingSlash(String value) =>
    value.trim().replaceFirst(RegExp(r'/+$'), '');

Never throwDioFailure(DioException error) {
  if (error.type == DioExceptionType.connectionTimeout ||
      error.type == DioExceptionType.sendTimeout ||
      error.type == DioExceptionType.receiveTimeout) {
    throw TimeoutFailure('The server took too long to respond.', error);
  }
  final status = error.response?.statusCode;
  if (status != null) {
    throw NetworkFailure('The server returned HTTP $status.', error);
  }
  throw NetworkFailure(
    'Could not reach the server. Check Wi-Fi, URL, and firewall.',
    error,
  );
}

Future<T> withTransientRetry<T>(
  Future<T> Function() action, {
  int retries = 2,
}) async {
  Object? lastError;
  for (var attempt = 0; attempt <= retries; attempt++) {
    try {
      return await action();
    } on DioException catch (error) {
      lastError = error;
      final status = error.response?.statusCode;
      final retryable =
          status == 408 ||
          status == 429 ||
          (status != null && status >= 500) ||
          error.response == null;
      if (!retryable || attempt == retries) rethrow;
      await Future<void>.delayed(Duration(milliseconds: 350 * (1 << attempt)));
    }
  }
  throw NetworkFailure('Request failed after retrying.', lastError);
}
