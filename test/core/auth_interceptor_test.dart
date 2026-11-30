import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jc_connect_app/src/core/network/auth_interceptor.dart';
import 'package:jc_connect_app/src/core/session/token_store.dart';

/// Answers each request with [answer] and records what was sent.
class _Server implements HttpClientAdapter {
  _Server(this.answer);
  final (int, Map<String, Object?>) Function(RequestOptions) answer;
  final sent = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    sent.add(options);
    final (status, body) = answer(options);
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// In-memory secure storage.
class _Storage implements FlutterSecureStorage {
  final values = <String, String>{};

  @override
  Future<String?> read({
    required String key,
    Object? aOptions,
    Object? iOptions,
    Object? lOptions,
    Object? webOptions,
    Object? mOptions,
    Object? wOptions,
  }) async => values[key];

  @override
  Future<void> write({
    required String key,
    required String? value,
    Object? aOptions,
    Object? iOptions,
    Object? lOptions,
    Object? webOptions,
    Object? mOptions,
    Object? wOptions,
  }) async => value == null ? values.remove(key) : values[key] = value;

  @override
  Future<void> delete({
    required String key,
    Object? aOptions,
    Object? iOptions,
    Object? lOptions,
    Object? webOptions,
    Object? mOptions,
    Object? wOptions,
  }) async => values.remove(key);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

({Dio dio, _Server server, TokenStore tokens, List<bool> expired}) _setUp(
  (int, Map<String, Object?>) Function(RequestOptions) answer,
) {
  final server = _Server(answer);
  final tokens = TokenStore(_Storage());
  final expired = <bool>[];
  final dio = Dio()..httpClientAdapter = server;
  final refreshDio = Dio()..httpClientAdapter = server;
  dio.interceptors.add(
    AuthInterceptor(
      dio: dio,
      tokens: tokens,
      refreshDio: refreshDio,
      onExpired: () => expired.add(true),
    ),
  );
  return (dio: dio, server: server, tokens: tokens, expired: expired);
}

const _tokens = {
  'data': {
    'access': 'new-access',
    'refresh': 'new-refresh',
    'token_type': 'Bearer',
    'expires_in': 900,
  },
};

void main() {
  test('auth interceptor on 401 refreshes once and retries the call', () async {
    final s = _setUp(
      (o) => o.path.endsWith('/auth/refresh')
          ? (200, _tokens)
          : o.headers['Authorization'] == 'Bearer new-access'
          ? (200, {'data': 'ok'})
          : (
              401,
              {
                'error': {'code': 'token_expired'},
              },
            ),
    );
    await s.tokens.save(access: 'old-access', refresh: 'old-refresh');

    final response = await s.dio.get<Object?>('/api/v1/events');

    expect(response.statusCode, 200);
    expect(
      s.server.sent.map((o) => o.path),
      ['/api/v1/events', '/api/v1/auth/refresh', '/api/v1/events'],
    );
    expect(await s.tokens.refresh, 'new-refresh');
    expect(s.expired, isEmpty);
  });

  test('auth interceptor with a refused refresh ends the session', () async {
    final s = _setUp(
      (o) => (
        401,
        {
          'error': {'code': 'token_stale'},
        },
      ),
    );
    await s.tokens.save(access: 'old-access', refresh: 'old-refresh');

    await expectLater(
      s.dio.get<Object?>('/api/v1/events'),
      throwsA(isA<DioException>()),
    );

    expect(await s.tokens.access, isNull);
    expect(s.expired, [true]);
  });

  test('auth interceptor shares one refresh between parallel 401s', () async {
    final s = _setUp(
      (o) => o.path.endsWith('/auth/refresh')
          ? (200, _tokens)
          : o.headers['Authorization'] == 'Bearer new-access'
          ? (200, {'data': 'ok'})
          : (
              401,
              {
                'error': {'code': 'token_expired'},
              },
            ),
    );
    await s.tokens.save(access: 'old-access', refresh: 'old-refresh');

    await Future.wait([
      s.dio.get<Object?>('/api/v1/events'),
      s.dio.get<Object?>('/api/v1/events/1'),
    ]);

    expect(
      s.server.sent.where((o) => o.path.endsWith('/auth/refresh')),
      hasLength(1),
    );
  });
}
