import 'dart:developer';

import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BottomNavigationAppBar extends StatefulWidget {
  String feedType;

  BottomNavigationAppBar({Key? key, required this.feedType}) : super(key: key);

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
              if (widget.feedType != "home") {
                widget.feedType = "home";
                Navigator.pushReplacementNamed(context, '/feed', arguments: {'feedType': "home"});
              }
            },
            icon: SvgPicture.asset(
              widget.feedType == "home" ? "assets/home_filled.svg" : "assets/home.svg",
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
            onPressed: () {
              if (widget.feedType != "subs_feed") {
                widget.feedType = "subs_feed";
                Navigator.pushReplacementNamed(context, '/feed', arguments: {'feedType': "subs_feed"});
              }
            },
            icon: SvgPicture.asset(
              widget.feedType == "subs_feed"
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
