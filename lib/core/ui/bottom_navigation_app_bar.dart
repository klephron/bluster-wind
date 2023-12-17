import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BottomNavigationAppBar extends StatelessWidget {
  String feedType;
  BottomNavigationAppBar({Key? key, required this.feedType}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Padding(
              padding: EdgeInsets.only(left: Dimen.paddingHorizontal97)),
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset(
              "assets/home.svg",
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
            onPressed: () {},
            icon: SvgPicture.asset(
              "assets/subs_feed.svg",
            ),
          ),
          const Padding(
              padding: EdgeInsets.only(left: Dimen.paddingHorizontal97)),
        ],
      ),
    );
  }
}
