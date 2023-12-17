import 'dart:developer';

import 'package:bluster_mobile/core/ui/bottom_navigation_app_bar.dart';
import 'package:bluster_mobile/core/ui/post_card/post_card_model.dart';
import 'package:bluster_mobile/core/ui/post_card/post_card_widget.dart';
import 'package:bluster_mobile/core/ui/scroll_pagination/scoll_pagination_widget.dart';
import 'package:bluster_mobile/features/feed/presentation/view_model/feed_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({
    Key? key,
  }) : super(key: key);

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
              Navigator.pushNamed(context, '/search');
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
            Navigator.pushNamed(context, "/profile");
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
              child: PostCardWidget(
                data: PostCardModel(
                    id: data["id"] ?? 1,
                    name: data["name"] ?? "name",
                    title: data["title"] ?? "title",
                    text: data["text"] ?? "text",
                    createdDate: data["createdDate"].toString(),
                    commentsAmount: data["id"] ?? 1,
                    // Временно для тестов
                    viewsAmount: data["watchAmount"] ?? 0,
                    votesAmount: data["countLikes"] ?? 0,
                    image: "image"),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: BottomNavigationAppBar(feedType: viewModel.feedType),
    );
  }
}
