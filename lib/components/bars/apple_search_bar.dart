import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_application_1/viewmodel/home_viewmodel.dart';

class AppleSearchBar extends ConsumerWidget {
  final TextEditingController controller;
  final String placeholder;

  const AppleSearchBar({
    super.key,
    required this.controller,
    this.placeholder = "Search",
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: CupertinoColors.transparent,
      child: CupertinoSearchTextField(
        controller: controller,
        placeholder: placeholder,
        backgroundColor: CupertinoColors.tertiarySystemFill,
        borderRadius: BorderRadius.circular(12),
        style: const TextStyle(
          color: CupertinoColors.secondaryLabel,
          fontSize: 17,
        ),
        onChanged: (value) =>
            ref.read(homeViewModelViewModel.notifier).setQuery(value),
        onSuffixTap: () {
          controller.clear();
          ref.read(homeViewModelViewModel.notifier).clearQuery();
        },
      ),
    );
  }
}
