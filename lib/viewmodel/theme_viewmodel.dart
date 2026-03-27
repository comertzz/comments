import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:logger/logger.dart';

part 'theme_viewmodel.g.dart';

@riverpod
class ThemeViewModel extends _$ThemeViewModel {
  @override
  bool build() => false;

  void setDarkMode(bool value) {
    state = value;
    Logger().i("Dark Mode: $state");
  }

  void toggleDarkMode() {
    state = !state;
    Logger().i("Dark Mode: $state");
  }
}
