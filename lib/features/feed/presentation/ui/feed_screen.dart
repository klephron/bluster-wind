import 'package:bluster_mobile/common/post_card/presentation/ui/post_card_model.dart';
import 'package:bluster_mobile/common/post_card/presentation/ui/post_card_widget.dart';
import 'package:bluster_mobile/common/post_card/presentation/view_model/post_card_view_model.dart';
import 'package:bluster_mobile/core/navigation/NavRoute.dart';
import 'package:bluster_mobile/core/ui/bottom_navigation_app_bar.dart';
import 'package:bluster_mobile/core/ui/scroll_pagination/scroll_pagination_widget.dart';
import 'package:bluster_mobile/features/feed/presentation/ui/feed_app_bar.dart';
import 'package:bluster_mobile/features/feed/presentation/ui/search_app_bar.dart';
import 'package:bluster_mobile/features/feed/presentation/view_model/feed_view_model.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({Key? key}) : super(key: key);

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<FeedViewModel>(context);
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
        onRefresh: viewModel.isSearchOpened ? viewModel.getSearchResult : viewModel.refresh,
        child: CustomScrollView(
          controller: scrollController,
          slivers: [
            viewModel.isSearchOpened
                ? searchAppBar(viewModel, context, () {
                    setState(() {
                      viewModel.currentSearch = "";
                      viewModel.isSearchOpened = false;
                      viewModel.refresh();
                    });
                  })
                : feedAppBar(viewModel, context, () {
                    setState(() {
                      viewModel.isSearchOpened = true;
                    });
                  }),
            SliverList(delegate: SliverChildListDelegate ([
              SingleChildScrollView(
                  child: Column(
                    children: [
                      ScrollPaginationWidget<PostCardModel>(
                        scrollController: scrollController,
                        onLastPage: () {},
                        fetchData: viewModel.isSearchOpened ? viewModel.getSearchResult : viewModel.getFeed,
                        increasePage: () {
                          viewModel.page++;
                        },
                        totalElements: viewModel.feedEntity.totalElements ?? 0,
                        content: viewModel.postsCardModel,
                        isMainScroll: false,
                        itemBuilder: (data, index) {
                          return Container(
                              padding: const EdgeInsets.only(
                                  left: Dimen.paddingHorizontal12,
                                  right: Dimen.paddingHorizontal13,
                                  top: Dimen.paddingVertical6),
                              child: ChangeNotifierProvider(
                                create: (_) => PostCardViewModel(),
                                child: PostCardWidget(
                                  data: data,
                                  onCommentsPressed: (discussionId) {
                                    Navigator.pushNamed(context, NavRoute.comments.name,
                                        arguments: {'discussionId': discussionId});
                                  },
                                ),
                              ));
                        },
                      )
                    ],
                  ),
                )
            ]))
          ],
        ),
        )
      ),
      bottomNavigationBar: BottomNavigationAppBar(feedType: viewModel.feedType, onChangeType: viewModel.changeScreen,),
    );
  }
}
