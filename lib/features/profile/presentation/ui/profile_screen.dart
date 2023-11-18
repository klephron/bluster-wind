import 'package:bluster_mobile/features/profile/presentation/model/post_card_model.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/strings.dart';
import 'package:bluster_mobile/features/profile/presentation/ui/bottom_post_settings.dart';
import 'package:bluster_mobile/features/profile/presentation/ui/post_card_widget.dart';
import 'package:bluster_mobile/features/profile/presentation/ui/subscribers_card_widget.dart';
import 'package:bluster_mobile/features/profile/presentation/view_model/profile_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';

import 'avatar_card_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ProfileViewModel(),
      child: _ProfileScreen(),
    );
  }
}

class _ProfileScreen extends StatelessWidget {
  final theme = getTheme();

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<ProfileViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          ProfileStrings.yourAccount,
          style: theme.textTheme.bodyMedium,
        ),
        titleSpacing: 0,
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: SvgPicture.asset("assets/close_icon.svg"),
          splashRadius: Dimen.splashRadius20,
          onPressed: () {
            //Todo
          },
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Padding(
                  padding:
                  EdgeInsets.symmetric(horizontal: Dimen.paddingHorizontal13),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      AvatarCardWidget(),
                      SizedBox(height: Dimen.height40),
                      SubscribersCardWidget(),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 6),
                  height: Dimen.borderWidth,
                  width: double.infinity,
                  color: AppColors.stroke,
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    top: Dimen.paddingVertical16,
                    left: Dimen.paddingHorizontal13,
                    right: Dimen.paddingHorizontal13,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        ProfileStrings.favouriteTags,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColors.black,
                        ),
                      ),
                      const SizedBox(height: 9),
                      Container(
                        padding: const EdgeInsets.only(left: 9),
                        decoration: BoxDecoration(
                          border: Border.all(
                              width: Dimen.borderWidth, color: AppColors.grey),
                          borderRadius: BorderRadius.circular(Dimen.radius5),
                        ),
                        child: const TextField(
                          decoration: InputDecoration(
                            hintText: "#Одежда #Свидание #ВзаимоПомощь",
                            hintStyle: TextStyle(color: AppColors.black),
                            border: InputBorder.none,
                          ),
                          readOnly: true,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        ProfileStrings.posts,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColors.black,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: <Widget>[
                          InkWell(
                            onTap: () {
                              //TODO
                            },
                            child: Row(
                              children: <Widget>[
                                Text(ProfileStrings.byDate,
                                    style: getTheme().textTheme.bodySmall),
                                const SizedBox(width: 4),
                                SvgPicture.asset("assets/arrow_down.svg")
                              ],
                            ),
                          ),
                          const SizedBox(width: 42),
                          InkWell(
                            onTap: () {
                              //todo
                            },
                            child: Row(
                              children: <Widget>[
                                Text(ProfileStrings.byPopularity,
                                    style: getTheme().textTheme.bodySmall),
                                const SizedBox(width: 4),
                                SvgPicture.asset("assets/arrow_up.svg")
                              ],
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 14),
                      PostCardWidget(
                          data: PostCardModel(
                            name: "ПОПОПО",
                            title: 'Выберите что мне надеть',
                            text:
                            'У меня завтра свидание, так что этот опрос может решить мое будущее, помогите ╥﹏╥',
                            createdDate: '1 день',
                            commentsAmount: 3258,
                            viewsAmount: 3258,
                            votesAmount: 3258,
                            image: 'poll_style_icon_1.png',
                          )),
                    ],
                  ),
                )
              ],
            ),
          ),
          SlidingUpPanel(
            minHeight: 0,
            maxHeight: MediaQuery.of(context).size.height * 0.7,
            panel: const BottomPostSettings(),
            collapsed: Container(),
          ),
        ],
      )


    );
  }
}
