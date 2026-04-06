import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:flutter_application_1/model/comment.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:fresh_dio/fresh_dio.dart';

part 'home_viewmodel.g.dart';

//Token Modeli
class OAuth2Token {
  final String accessToken;
  final String refreshToken;
  OAuth2Token({required this.accessToken, required this.refreshToken});
}

// UI State
class HomeUiState {
  final List<Comment> comments;
  final String query;

  const HomeUiState({required this.comments, required this.query});

  HomeUiState copyWith({List<Comment>? comments, String? query}) {
    return HomeUiState(
      comments: comments ?? this.comments,
      query: query ?? this.query,
    );
  }

  List<Comment> get filteredComments {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return comments;
    return comments
        .where(
          (c) =>
              c.name.toLowerCase().contains(q) ||
              c.body.toLowerCase().contains(q),
        )
        .toList();
  }
}

@riverpod
class HomeViewModel extends _$HomeViewModel {
  static const _commentsUrl = 'https://jsonplaceholder.typicode.com/comments';

  // Dio ve Fresh instance'larını bir kez oluşturup saklıyor
  late final Fresh<OAuth2Token> _fresh;
  late final Dio _client;

  @override
  FutureOr<HomeUiState> build() async {
    _client = _setupDio();
    return _fetchComments();
  }

  Dio _setupDio() {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 3),
        headers: {
          'Content-Type': 'application/json',
          'User-Agent': 'flutter_application_1',
        },
      ),
    );

    // Fresh Interceptor (Token Yönetimi)
    _fresh = Fresh<OAuth2Token>(
      tokenStorage: InMemoryTokenStorage<OAuth2Token>(),
      refreshToken: (token, client) async {
        Logger().i("Token süresi doldu, yenileniyor...");
        // Real scenario: await client.post('/auth/refresh', data: {'refresh': token?.refreshToken});
        await Future.delayed(const Duration(seconds: 1)); // Simülasyon
        return OAuth2Token(
          accessToken: 'new_access_token',
          refreshToken: 'new_refresh_token',
        );
      },
      tokenHeader: (token) => {'Authorization': 'Bearer ${token.accessToken}'},
    );

    // 2. Cache Interceptor
    final cacheOptions = CacheOptions(
      store: MemCacheStore(),
      policy: CachePolicy.request,
    );

    // Interceptors add
    dio.interceptors.addAll([
      _fresh, // Önce yetkilendirme
      DioCacheInterceptor(options: cacheOptions), //cache kontrolü
      LogInterceptor(requestBody: true, responseHeader: false), //son loglama
    ]);

    return dio;
  }

  Future<HomeUiState> _fetchComments() async {
    try {
      final response = await _client.get(_commentsUrl);

      if (response.statusCode == 200) {
        final List<Comment> comments = (response.data as List)
            .map((e) => Comment.fromJson(e))
            .toList();
        return HomeUiState(comments: comments, query: '');
      } else {
        throw DioException.badResponse(
          statusCode: response.statusCode ?? -1,
          requestOptions: response.requestOptions,
          response: response,
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> silentRefresh() async {
    final prevState = state;
    if (!prevState.hasValue) {
      state = const AsyncLoading<HomeUiState>();
    }

    try {
      final freshData = await _fetchComments();
      Logger().i("Yorumlar güncellendi: ${freshData.comments.length}");

      state = AsyncData(
        prevState.value?.copyWith(comments: freshData.comments) ?? freshData,
      );
    } catch (e, st) {
      Logger().e("Yenileme hatası: $e");
      if (!prevState.hasValue) {
        state = AsyncError(e, st);
      } else {
        state = prevState;
      }
    }
  }

  Future<void> fetchComments() async {
    state = const AsyncLoading<HomeUiState>();
    try {
      final freshData = await _fetchComments();
      state = AsyncData(freshData);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }

  void setQuery(String value) {
    state = state.whenData((s) => s.copyWith(query: value));
  }

  void clearQuery() => setQuery('');
}
