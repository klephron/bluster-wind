import 'package:bluster_mobile/core/navigation/NavRoute.dart';
import 'package:bluster_mobile/core/navigation/arguments/profile_args.dart';
import 'package:bluster_mobile/features/feed/presentation/view_model/feed_view_model.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/account_type.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

Widget feedAppBar(FeedViewModel viewModel, BuildContext context,
    VoidCallback onSearchPressed) {
  return SliverAppBar(
    automaticallyImplyLeading: false,
    floating: true,
    backgroundColor: AppColors.white,
    actions: [
      IconButton(
        onPressed: () {
          onSearchPressed();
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
        Navigator.pushNamed(context, NavRoute.profile.name,
            arguments:
                ProfileArgs(accountType: AccountType.mine, userId: null));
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
    flexibleSpace: Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            height: Dimen.borderWidth,
            width: double.infinity,
            color: AppColors.stroke,
          )),

  );
}
