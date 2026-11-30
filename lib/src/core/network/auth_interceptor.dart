import 'package:dio/dio.dart';
import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/src/core/session/token_store.dart';

/// Sends the access token with every call. On a 401 it refreshes once and
/// retries; when the server refuses the refresh token it clears the session
/// and calls [onExpired].
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this.dio,
    required this.tokens,
    required this.refreshDio,
    required this.onExpired,
  });

  /// Retries go through [dio] again, so they pick up the new token.
  final Dio dio;
  final TokenStore tokens;

  /// Without this interceptor, so a refused refresh can't loop.
  final Dio refreshDio;
  final void Function() onExpired;

  /// One refresh at a time: the backend rotates refresh tokens, and reusing
  /// the old one revokes the whole session.
  Future<bool>? _refreshing;

  static const _retried = 'jc_retried';

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final access = await tokens.access;
    if (access != null) options.headers['Authorization'] = 'Bearer $access';
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final request = err.requestOptions;
    if (err.response?.statusCode != 401 ||
        request.path.startsWith('/api/v1/auth/') ||
        request.extra[_retried] == true) {
      return handler.next(err);
    }
    final refreshed = await (_refreshing ??= _refresh().whenComplete(
      () => _refreshing = null,
    ));
    if (!refreshed) return handler.next(err);
    request.extra[_retried] = true;
    try {
      handler.resolve(await dio.fetch<Object?>(request));
    } on DioException catch (e) {
      handler.next(e);
    }
  }

  Future<bool> _refresh() async {
    final refresh = await tokens.refresh;
    if (refresh == null) {
      onExpired();
      return false;
    }
    try {
      final pair = (await api.JcApi(refreshDio).auth.authRefreshCreate(
        body: api.RefreshRequest(refresh: refresh),
      )).data;
      await tokens.save(access: pair.access, refresh: pair.refresh);
      return true;
    } on DioException catch (e) {
      // Offline: keep the session; the call fails as offline.
      if (e.response == null) return false;
      await tokens.clear();
      onExpired();
      return false;
    }
  }
}
