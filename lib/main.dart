import 'package:flutter/cupertino.dart';
import 'package:flutter_application_1/view/main_view.dart';
import 'package:flutter_application_1/viewmodel/theme_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/web.dart';

void main() {
  runApp(
    ProviderScope(
      observers: [AppObserver()],
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(themeViewModelViewModel);
    Logger().i("isDarkMode: $isDarkMode");
    Logger().i(
      "Brightness: ${isDarkMode ? Brightness.dark : Brightness.light}",
    );
    return CupertinoApp(
      theme: CupertinoThemeData(
        brightness: isDarkMode ? Brightness.dark : Brightness.light,
        primaryColor: CupertinoColors.activeBlue,
      ),
      home: const MainView(),
    );
  }
}

final class AppObserver extends ProviderObserver {
  Logger logger = Logger();
  @override
  void didUpdateProvider(
    ProviderObserverContext context,
    Object? previousValue,
    Object? newValue,
  ) {
    logger.i('''
{
  "provider": "${context.provider}",
  "newValue": "$newValue",
  "mutation": "${context.mutation}"
}''');
  }
}
