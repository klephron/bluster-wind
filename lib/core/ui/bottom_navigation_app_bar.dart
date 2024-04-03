
import 'package:bluster_mobile/core/navigation/NavRoute.dart';
import 'package:bluster_mobile/features/feed/presentation/resources/feed_type_enum.dart';
import 'package:bluster_mobile/features/feed/presentation/resources/search_modes_enum.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:developer';

class BottomNavigationAppBar extends StatefulWidget {
  FeedTypeEnum feedType;
  Function? onChangeType;
  BottomNavigationAppBar({Key? key, required this.feedType, this.onChangeType}) : super(key: key);

  @override
  State<BottomNavigationAppBar> createState() => _BottomNavigationAppBarState();
}

class _BottomNavigationAppBarState extends State<BottomNavigationAppBar> {
  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Padding(
              padding: EdgeInsets.only(left: Dimen.paddingHorizontal97)),
          IconButton(
            onPressed: () {
              if (widget.feedType != FeedTypeEnum.HOME) {
                if (ModalRoute.of(context)?.settings.name == NavRoute.feed.name) {
                  widget.onChangeType?.call(FeedTypeEnum.HOME);
                }
                else {
                  Navigator.pushReplacementNamed(context, NavRoute.feed.name, arguments: {'feedType': FeedTypeEnum.HOME});
                }
                widget.feedType = FeedTypeEnum.HOME;
              }
            },
            icon: SvgPicture.asset(
              widget.feedType == FeedTypeEnum.HOME ? "assets/home_filled.svg" : "assets/home.svg",
            ),
          ),
          InkWell(
            onTap: () {
              Navigator.pushNamed(context, NavRoute.createPost.name);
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
            onPressed: () {
              if (widget.feedType != FeedTypeEnum.SUBS_FEED) {
                if (ModalRoute.of(context)?.settings.name == NavRoute.feed.name) {
                  widget.onChangeType?.call(FeedTypeEnum.SUBS_FEED);
                }
                else{
                  Navigator.pushReplacementNamed(context, NavRoute.feed.name, arguments: {'feedType': FeedTypeEnum.SUBS_FEED});
                }
                widget.feedType = FeedTypeEnum.SUBS_FEED;
              }
            },
            icon: SvgPicture.asset(
              widget.feedType == FeedTypeEnum.SUBS_FEED
                  ? "assets/subs_feed_filled.svg"
                  : "assets/subs_feed.svg",
            ),
          ),
          const Padding(
              padding: EdgeInsets.only(left: Dimen.paddingHorizontal97)),
        ],
      ),
    );
  }
}
