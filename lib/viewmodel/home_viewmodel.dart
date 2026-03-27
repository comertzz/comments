import 'package:dio/dio.dart';
import 'package:flutter_application_1/model/comment.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_viewmodel.g.dart';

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
  @override
  FutureOr<HomeUiState> build() {
    Dio dio = Dio();
    dio.options.headers['Content-Type'] = 'application/json';
    return dio.get('https://jsonplaceholder.typicode.com/comments').then((
      response,
    ) {
      List<Comment> comments = (response.data as List)
          .map((e) => Comment.fromJson(e))
          .toList();

      return HomeUiState(comments: comments, query: '');
    });
  }

  void setQuery(String value) {
    state = state.whenData((s) => s.copyWith(query: value));
  }

  void clearQuery() {
    setQuery('');
  }
}
