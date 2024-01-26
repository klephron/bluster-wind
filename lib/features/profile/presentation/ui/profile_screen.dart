import 'package:bluster_mobile/core/navigation/arguments/profile_args.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/account_type.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/strings.dart';
import 'package:bluster_mobile/core/ui/bottom_post_settings.dart';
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

class ProfileScreen extends StatefulWidget {
  final ProfileArgs arguments;

  const ProfileScreen({super.key, required this.arguments});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final theme = getTheme();

  @override
  void initState() {
    super.initState();
    switch (widget.arguments.accountType) {
      case AccountType.mine:
        Provider.of<ProfileViewModel>(context, listen: false).getProfile();
        break;
      case AccountType.other:
        Provider.of<ProfileViewModel>(context, listen: false)
            .getProfileById(widget.arguments.userId ?? 0);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<ProfileViewModel>(context);

    return Scaffold(
        appBar: AppBar(
          title: Text(
            widget.arguments.accountType == AccountType.mine
                ? ProfileStrings.yourAccount
                : viewModel.profileModel.username ?? "",
            style: theme.textTheme.bodyMedium,
          ),
          titleSpacing: 0,
          elevation: 0,
          backgroundColor: Colors.transparent,
          leading: IconButton(
            icon: SvgPicture.asset("assets/close_icon.svg"),
            splashRadius: Dimen.splashRadius20,
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: Dimen.paddingHorizontal13),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        AvatarCardWidget(
                          accountType: widget.arguments.accountType,
                          userId: widget.arguments.userId,
                        ),
                        const SizedBox(height: Dimen.height40),
                        SubscribersCardWidget(accountType: widget.arguments.accountType),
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
                                width: Dimen.borderWidth,
                                color: AppColors.grey),
                            borderRadius: BorderRadius.circular(Dimen.radius5),
                          ),
                          child: const TextField(
                            decoration: InputDecoration(
                              hintText: "#Одежда #Свидание #ВзаимоПомощь",
                              //Todo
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
                                //TODO фильтр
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
                                //TODO фильтр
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
                        // TODO лента своих/чужих постов
                        /*PostCardWidget(
                            data: PostCardModel(
                          id: 100500,
                          name: "ПОПОПО",
                          title: 'Выберите что мне надеть',
                          text:
                              'У меня завтра свидание, так что этот опрос может решить мое будущее, помогите ╥﹏╥',
                          createdDate: '1 день',
                          commentsAmount: 3258,
                          viewsAmount: 3258,
                          votesAmount: 3258,
                          image: 'poll_style_icon_1.png',
                          color: DiscussionDesignColorEnum.BLACK
                        )),*/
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
        ));
  }
}
