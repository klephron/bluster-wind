
import 'package:bluster_mobile/common/post_card/presentation/ui/post_card_model.dart';
import 'package:bluster_mobile/common/post_card/presentation/ui/post_card_widget.dart';
import 'package:bluster_mobile/common/post_card/presentation/view_model/post_card_view_model.dart';
import 'package:bluster_mobile/core/navigation/NavRoute.dart';
import 'package:bluster_mobile/core/navigation/arguments/profile_args.dart';
import 'package:bluster_mobile/core/ui/bottom_navigation_app_bar.dart';
import 'package:bluster_mobile/core/ui/scroll_pagination/scoll_pagination_widget.dart';
import 'package:bluster_mobile/features/feed/presentation/view_model/feed_view_model.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/account_type.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({Key? key}) : super(key: key);

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<FeedViewModel>(context);
    return Scaffold(
      appBar: AppBar(
        elevation: 1.0,
        backgroundColor: AppColors.white,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, NavRoute.search.name);
            },
            icon: SvgPicture.asset(
              "assets/search.svg",
            ),
          ),
          IconButton(
            onPressed: () {
              //TODO NAV TO NOTIFICATIONS
            },
            icon: SvgPicture.asset("assets/notifications.svg"),
          ),
        ],
        leading: InkWell(
          onTap: () {
            Navigator.pushNamed(context, NavRoute.profile.name,arguments: ProfileArgs(accountType: AccountType.mine, userId: null));
          },
          child: CircleAvatar(
            radius: Dimen.splashRadius15,
            backgroundColor: Colors.transparent,
            child: ClipOval(
              child: Image.asset(
                "assets/avatar_placeholder.jpg",
                width: Dimen.width29,
                height: Dimen.height29,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: viewModel.refresh,
        child: ScrollPaginationWidget<PostCardModel>(
          scrollController: ScrollController(),
          onLastPage: () {},
          fetchData: viewModel.getFeed,
          increasePage: () {
            viewModel.page++;
          },
          totalElements: viewModel.feedEntity.totalElements ?? 0,
          content: viewModel.postsCardModel,
          isMainScroll: true,
          itemBuilder: (data) {
            return Container(
              padding: const EdgeInsets.only(
                  left: Dimen.paddingHorizontal12,
                  right: Dimen.paddingHorizontal13,
                  top: Dimen.paddingVertical6),
              child: ChangeNotifierProvider(
            create: (_) => PostCardViewModel(),
            child: PostCardWidget(
                data: data,
              onCommentsPressed: (discussionId){
                  Navigator.pushNamed(context, NavRoute.comments.name, arguments: {'discussionId': discussionId});
              },
              ),
            ));
          },
        ),
      ),
      bottomNavigationBar: BottomNavigationAppBar(feedType: viewModel.feedType,)
    );
  }
}
