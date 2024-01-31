
import 'package:bluster_mobile/common/post_card/presentation/ui/post_card_model.dart';
import 'package:bluster_mobile/common/post_card/presentation/ui/post_card_widget.dart';
import 'package:bluster_mobile/common/post_card/presentation/view_model/post_card_view_model.dart';
import 'package:bluster_mobile/core/navigation/NavRoute.dart';
import 'package:bluster_mobile/core/navigation/arguments/profile_args.dart';
import 'package:bluster_mobile/core/ui/scroll_pagination/scoll_pagination_widget.dart';
import 'package:bluster_mobile/common/post_card/presentation/ui/poll_design_color_enum.dart';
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
              //TODO NAV TO SEARCH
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
            Navigator.pushNamed(context, "/profile",arguments: ProfileArgs(accountType: AccountType.mine, userId: null));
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
        child: ScrollPaginationWidget(
          onLastPage: () {},
          fetchData: viewModel.getFeed,
          increasePage: () {
            viewModel.page++;
          },
          totalElements: viewModel.feedModel.totalElements ?? 0,
          content: viewModel.feedModel.content,
          itemBuilder: (data) {
            return Container(
              padding: const EdgeInsets.only(
                  left: Dimen.paddingHorizontal12,
                  right: Dimen.paddingHorizontal13,
                  top: Dimen.paddingVertical6),
              child: ChangeNotifierProvider(
            create: (_) => PostCardViewModel(),
            child: PostCardWidget(
                data: PostCardModel(
                    discussionId: data["discussionId"] ?? 1,
                    name: data["name"] ?? "name",
                    title: data["title"] ?? "title",
                    text: data["text"] ?? "text",
                    createdDate: DateTime.now(), // TODO исправить
                    commentsAmount: data["id"] ?? 1, // Временно для тестов
                    viewsAmount: data["watchAmount"] ?? 0,
                    votesAmount: data["countLikes"] ?? 0,
                    image: "image",
                    color: getEnumColorFromString(data["discussionDesign"])
                ), onCommentsPressed: (discussionId){
                  Navigator.pushNamed(context, NavRoute.comments.name, arguments: {'discussionId': discussionId});
              }, isMinePost: true, // TODO исправить (или убрать?)
              ),
            ));
          },
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Padding(
                padding: EdgeInsets.only(left: Dimen.paddingHorizontal97)),
            IconButton(
              onPressed: (viewModel.feedType == "home")
                  ? () {
                      // refresh?
                    }
                  : () {
                      setState(() {
                        viewModel.feedType = "home";
                        viewModel.refresh();
                      });
                    },
              icon: SvgPicture.asset(
                viewModel.feedType == "home"
                    ? "assets/home_filled.svg"
                    : "assets/home.svg",
              ),
            ),
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, "/create_post");
              },
              child: SizedBox(
                width: Dimen.width42,
                height: Dimen.height42,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SvgPicture.asset("assets/rect1.svg"),
                    SvgPicture.asset("assets/plus.svg"),
                  ],
                ),
              ),
            ),
            IconButton(
              onPressed: (viewModel.feedType == "subs_feed")
                  ? () {
                      // refresh?
                    }
                  : () {
                      setState(() {
                        viewModel.feedType = "subs_feed";
                        viewModel.refresh();
                      });
                    },
              icon: SvgPicture.asset(
                viewModel.feedType == "subs_feed"
                    ? "assets/subs_feed_filled.svg"
                    : "assets/subs_feed.svg",
              ),
            ),
            const Padding(
                padding: EdgeInsets.only(left: Dimen.paddingHorizontal97)),
          ],
        ),
      ),
    );
  }
}
