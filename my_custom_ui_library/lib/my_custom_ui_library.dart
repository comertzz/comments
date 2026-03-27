library my_custom_ui_library;

import 'package:flutter/cupertino.dart';

class MyCustomUiLibrary extends StatelessWidget {
  final String title;

  static const List<String> dummyData = ['Toyota', 'Audi', 'Mercedes', 'BMW'];

  const MyCustomUiLibrary({super.key, this.title = "Car List"});

  @override
  Widget build(BuildContext context) {
    return CupertinoListSection.insetGrouped(
      header: Text(title.toUpperCase()),
      children: dummyData
          .map(
            (item) => CupertinoListTile(
              title: Text(item),
              leading: Icon(CupertinoIcons.car_fill),
              trailing: Icon(CupertinoIcons.chevron_right),
              onTap: () {},
            ),
          )
          .toList(),
    );
  }
}
