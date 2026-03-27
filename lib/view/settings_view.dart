import 'package:flutter/cupertino.dart';
import 'package:flutter_application_1/viewmodel/theme_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SettingsView extends ConsumerWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      child: CustomScrollView(
        slivers: [
          CupertinoSliverNavigationBar(
            largeTitle: const Text('Settings'),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              CupertinoListSection.insetGrouped(
                header: const Text('Account'),
                children: [
                  CupertinoListTile(
                    title: const Text('Muhammet Cömert'),
                    subtitle: const Text('Software Engineer'),
                    leading: const Icon(
                      CupertinoIcons.person_circle_fill,
                      color: CupertinoColors.systemBlue,
                    ),
                    trailing: const CupertinoListTileChevron(),
                    onTap: () {},
                  ),
                  CupertinoListTile(
                    title: const Text('Subscription'),
                    additionalInfo: const Text('Premium'),
                    leading: const Icon(
                      CupertinoIcons.star_fill,
                      color: CupertinoColors.systemOrange,
                    ),
                    onTap: () {},
                  ),
                ],
              ),

              CupertinoListSection.insetGrouped(
                header: const Text('App'),
                children: [
                  CupertinoListTile(
                    title: const Text('Dark Mode'),
                    leading: const Icon(
                      CupertinoIcons.moon_fill,
                      color: CupertinoColors.systemPurple,
                    ),
                    trailing: CupertinoSwitch(
                      value: ref.watch(themeViewModelViewModel),
                      onChanged: (bool value) {
                        ref
                            .read(themeViewModelViewModel.notifier)
                            .setDarkMode(value);
                      },
                    ),
                  ),
                  CupertinoListTile(
                    title: const Text('Notifications'),
                    leading: const Icon(
                      CupertinoIcons.bell_fill,
                      color: CupertinoColors.systemRed,
                    ),
                    onTap: () {},
                  ),
                ],
              ),

              CupertinoListSection.insetGrouped(
                children: [
                  CupertinoListTile(
                    title: const Text('Support'),
                    leading: const Icon(
                      CupertinoIcons.question_circle_fill,
                      color: CupertinoColors.systemGreen,
                    ),
                    trailing: const CupertinoListTileChevron(),
                    onTap: () {},
                  ),
                ],
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
