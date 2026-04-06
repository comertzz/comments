import 'package:flutter/cupertino.dart';
import 'package:flutter_application_1/components/bars/apple_search_bar.dart';
import 'package:flutter_application_1/components/cards/apple_comment_card.dart';
import 'package:flutter_application_1/view/add_car_view.dart';
import 'package:flutter_application_1/view/comment_detail_view.dart';
import 'package:flutter_application_1/viewmodel/home_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeView extends ConsumerStatefulWidget {
  const HomeView({super.key});

  @override
  ConsumerState<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<HomeView> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final homeState = ref.watch(homeViewModelViewModel);
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      child: SafeArea(
        bottom: true,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            CupertinoSliverNavigationBar(
              largeTitle: Text('Home'),
              trailing: CupertinoButton(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    CupertinoPageRoute(builder: (context) => AddCarView()),
                  );
                },
                child: const Icon(CupertinoIcons.add, size: 22),
              ),
            ),
            CupertinoSliverRefreshControl(
              onRefresh: () async =>
                  await ref.read(homeViewModelViewModel.notifier).silentRefresh(),
            ),
            SliverToBoxAdapter(
              child: AppleSearchBar(
                controller: _searchController,
                placeholder: 'Search Comments',
              ),
            ),
            homeState.when(
              skipLoadingOnRefresh: true,
              error: (Object error, StackTrace stackTrace) {
                Logger().e("error");
                return const SliverFillRemaining(
                  child: Center(child: Text('Exception Error.')),
                );
              },
              loading: () => SliverSkeletonizer(
                enabled: true,
                effect: const ShimmerEffect(
                  baseColor: CupertinoColors.systemGrey5,
                  highlightColor: CupertinoColors.systemGrey6,
                  duration: Duration(seconds: 1),
                ),
                child: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => AppleCommentCard(
                      commentId: 0,
                      name: 'Muhammet Cömert',
                      email: 'comert@example.com',
                      body:
                          'Bu bir skeleton loading test mesajıdır. İçerik yükleniyor...',
                      onTap: () {},
                    ),
                    childCount: 6,
                  ),
                ),
              ),
              data: (HomeUiState data) {
                return SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final comment = data.filteredComments[index];
                    return AppleCommentCard(
                      commentId: comment.id,
                      name: comment.name,
                      email: comment.email,
                      body: comment.body,
                      onTap: () {
                        Navigator.push(
                          context,
                          CupertinoPageRoute(
                            builder: (context) =>
                                CommentDetailView(comment: comment),
                          ),
                        );
                      },
                    );
                  }, childCount: data.filteredComments.length),
                  /*delegate: SliverChildListDelegate([
                    MyCustomUiLibrary(
                      title: "Cars List",
                      items: ref.watch(carNamesProvider),
                      onTap: (item) {
                        final selectedCar = ref.read(carByNameProvider(item));
                        if (selectedCar == null) {
                          return;
                        }

                        Navigator.push(
                          context,
                          CupertinoPageRoute(
                            builder: (context) =>
                                CarDetailView(car: selectedCar),
                          ),
                        );
                      },
                    ),
                  ]),*/
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
