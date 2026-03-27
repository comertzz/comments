import 'package:flutter/cupertino.dart';
import 'package:flutter_application_1/view/profile_view.dart';
import 'package:flutter_application_1/view/settings_view.dart';
import 'home_view.dart';

class MainView extends StatelessWidget {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        activeColor: CupertinoColors.activeBlue,
        inactiveColor: CupertinoColors.inactiveGray,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.profile_circled),
            label: "Profile",
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.settings),
            label: "Settings",
          ),
        ],
      ),
      tabBuilder: (context, index) {
        switch (index) {
          case 0:
            return CupertinoTabView(builder: (context) => const HomeView());
          case 1:
            return CupertinoTabView(builder: (context) => const ProfileView());
          case 2:
            return CupertinoTabView(builder: (context) => const SettingsView());
          default:
            return CupertinoTabView(builder: (context) => const HomeView());
        }
      },
    );
  }
}
