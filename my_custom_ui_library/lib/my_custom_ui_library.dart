library my_custom_ui_library;

import 'package:flutter/cupertino.dart';

class MyCustomUiLibrary extends StatelessWidget {
  final String title;
  final List<String> items;
  final Function(String) onTap;
  const MyCustomUiLibrary({
    super.key,
    required this.title,
    required this.items,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoListSection.insetGrouped(
      header: Text(title.toUpperCase()),
      children: items
          .toList()
          .map(
            (item) => CupertinoListTile(
              title: Text(item),
              leading: Icon(CupertinoIcons.car_fill),
              trailing: Icon(CupertinoIcons.chevron_right),
              onTap: () {
                onTap(item);
              },
            ),
          )
          .toList(),
    );
  }
}
