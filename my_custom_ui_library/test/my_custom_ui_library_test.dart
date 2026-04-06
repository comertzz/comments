import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:my_custom_ui_library/my_custom_ui_library.dart';

void main() {
  testWidgets('MyCustomUiLibrary 10 tane öğe göstermeli', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      CupertinoApp(
        home: CupertinoPageScaffold(
          child: MyCustomUiLibrary(
            title: "Car List",
            items: ["Toyota", "Audi", "Mercedes", "BMW"],
            onTap: (item) {
              print(item);
            },
          ),
        ),
      ),
    );

    expect(find.text("CAR LIST"), findsOneWidget);

    expect(find.text("Toyota"), findsOneWidget);

    expect(find.byIcon(CupertinoIcons.car_fill), findsWidgets);
  });
}
