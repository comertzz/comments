import 'package:flutter/cupertino.dart';
import 'package:logger/logger.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> _profileItems = [
      {
        'title': 'Name',
        'info': 'Muhammet Cömert',
        'icon': CupertinoIcons.person,
      },
      {
        'title': 'Email',
        'info': 'comert2332@gmail.com',
        'icon': CupertinoIcons.mail,
      },
      {
        'title': 'Phone',
        'info': '+90 537 296 08 81',
        'icon': CupertinoIcons.phone,
      },
      {
        'title': 'Address',
        'info': 'Elazığ, Turkey',
        'icon': CupertinoIcons.home,
      },
      {
        'title': 'City',
        'info': 'Elazığ',
        'icon': CupertinoIcons.building_2_fill,
      },
      {'title': 'State', 'info': 'Turkey', 'icon': CupertinoIcons.globe},
      {'title': 'Zip', 'info': '23000', 'icon': CupertinoIcons.number},
      {'title': 'Country', 'info': 'Turkey', 'icon': CupertinoIcons.location},
    ];

    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      child: CustomScrollView(
        slivers: [
          CupertinoSliverNavigationBar(
            largeTitle: const Text('Profile'),
            trailing: CupertinoButton(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              onPressed: () {},
              child: const Icon(CupertinoIcons.pencil, size: 22),
            ),
          ),

          SliverList(
            delegate: SliverChildListDelegate([
              CupertinoListSection.insetGrouped(
                header: const Text('Personal Information'),
                children: _profileItems.map((item) {
                  return CupertinoListTile(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: Icon(item['icon'] as IconData, size: 22),
                    title: Text(item['title'] as String),
                    additionalInfo: Text(
                      item['info'] as String,
                      style: const TextStyle(
                        color: CupertinoColors.secondaryLabel,
                      ),
                    ),
                    trailing: const Icon(
                      CupertinoIcons.chevron_right,
                      size: 18,
                      color: CupertinoColors.systemGrey3,
                    ),
                    onTap: () {
                      Logger().i("${item['title']} tıklandı");
                    },
                  );
                }).toList(),
              ),
            ]),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 160, vertical: 8),
              child: CupertinoButton.filled(
                color: CupertinoColors.systemRed,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                borderRadius: BorderRadius.circular(16),
                onPressed: () {
                  Logger().i("Logout tıklandı");
                },
                child: const Text(
                  'Logout',
                  style: TextStyle(color: CupertinoColors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
