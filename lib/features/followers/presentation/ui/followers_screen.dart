import 'package:bluster_mobile/core/navigation/NavRoute.dart';
import 'package:bluster_mobile/core/navigation/arguments/followers_args.dart';
import 'package:bluster_mobile/core/navigation/arguments/profile_args.dart';
import 'package:bluster_mobile/core/ui/scroll_pagination/scroll_pagination_widget.dart';
import 'package:bluster_mobile/core/ui/user_card/user_card_model.dart';
import 'package:bluster_mobile/core/ui/user_card/user_card_widget.dart';
import 'package:bluster_mobile/features/followers/presentation/resources/followers_type_enum.dart';
import 'package:bluster_mobile/features/followers/presentation/resources/strings.dart';
import 'package:bluster_mobile/features/followers/presentation/view_model/followers_view_model.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/account_type.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

/// Этот же экран как для подписок пользователя, так и для подписчиков
class FollowersScreen extends StatefulWidget {
  final FollowersArgs arguments;

  const FollowersScreen({super.key, required this.arguments});

  @override
  State<FollowersScreen> createState() => _FollowersScreenState();
}

class _FollowersScreenState extends State<FollowersScreen> {
  final ScrollController scrollController = ScrollController();
  late FollowersViewModel viewModel;

  // если нет подписок или подписчиков
  Widget buildNoFollowersText(
      FollowersTypeEnum followersType, int followersAmount) {
    if (widget.arguments.followersType == FollowersTypeEnum.FOLLOWERS &&
        widget.arguments.followersAmount == 0) {
      return Text(FollowersStrings.noFollowers,
          style:
              getTheme().textTheme.bodySmall?.copyWith(color: AppColors.grey));
    } else if (widget.arguments.followersType == FollowersTypeEnum.FOLLOWINGS &&
        widget.arguments.followersAmount == 0) {
      return Text(FollowersStrings.noFollowings,
          style:
              getTheme().textTheme.bodyMedium?.copyWith(color: AppColors.grey));
    } else {
      return const SizedBox();
    }
  }

  @override
  Widget build(BuildContext context) {
    viewModel = Provider.of<FollowersViewModel>(context);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async => viewModel.refresh(
              widget.arguments.userId, widget.arguments.followersType, true),
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            controller: scrollController,
            slivers: [
              SliverAppBar(
                automaticallyImplyLeading: false,
                floating: true,
                backgroundColor: AppColors.white,
                leading: IconButton(
                  icon: SvgPicture.asset("assets/close_icon.svg"),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
              SliverPadding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: Dimen.paddingHorizontal13,
                      vertical: Dimen.paddingVertical6),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                widget.arguments.followersType ==
                                        FollowersTypeEnum.FOLLOWINGS
                                    ? Text(FollowersStrings.youFollow,
                                        style: getTheme().textTheme.titleMedium)
                                    : Text(FollowersStrings.followsYou,
                                        style:
                                            getTheme().textTheme.titleMedium),
                                const SizedBox(width: 5),
                                Text(
                                    widget.arguments.followersAmount.toString(),
                                    style: getTheme()
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: AppColors.textHint,
                                        ))
                              ],
                            ),
                            buildNoFollowersText(widget.arguments.followersType,
                                widget.arguments.followersAmount),
                          ]),
                    ),
                  ),
              // TODO фильтры
              SliverList(
                  delegate: SliverChildListDelegate([
                Column(
                  children: [
                    ScrollPaginationWidget<UserCardModel>(
                      scrollController: scrollController,
                      onLastPage: () {},
                      fetchData: () => viewModel.refresh(
                          widget.arguments.userId,
                          widget.arguments.followersType,
                          false),
                      increasePage: () {
                        viewModel.page++;
                      },
                      totalElements:
                          viewModel.followersEntity.totalElements ?? 0,
                      content: viewModel.usersCardList,
                      isMainScroll: false,
                      itemBuilder: (data, index) {
                        return InkWell(
                            onTap: () {
                              Navigator.pushNamed(
                                  context, NavRoute.profile.name,
                                  arguments: ProfileArgs(
                                      accountType: data.isMine
                                          ? AccountType.mine
                                          : AccountType.other,
                                      userId: data.userId));
                            },
                            child: Container(
                                padding: const EdgeInsets.only(
                                    left: Dimen.paddingHorizontal12,
                                    right: Dimen.paddingHorizontal13,
                                    top: Dimen.paddingVertical6),
                                child: UserCardWidget(
                                  data: data,
                                )));
                      },
                    )
                  ],
                ),
              ]))
            ],
          ),
        ),
      ),
    );
  }
}
