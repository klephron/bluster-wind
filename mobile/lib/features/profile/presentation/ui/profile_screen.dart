import 'package:bluster_mobile/common/post_card/presentation/ui/post_card_model.dart';
import 'package:bluster_mobile/common/post_card/presentation/ui/post_card_widget.dart';
import 'package:bluster_mobile/common/post_card/presentation/view_model/post_card_view_model.dart';
import 'package:bluster_mobile/core/navigation/NavRoute.dart';
import 'package:bluster_mobile/core/navigation/arguments/edit_profile_args.dart';
import 'package:bluster_mobile/core/navigation/arguments/profile_args.dart';
import 'package:bluster_mobile/core/ui/scroll_pagination/scroll_pagination_widget.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/account_type.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/strings.dart';
import 'package:bluster_mobile/core/ui/bottom_post_settings.dart';
import 'package:bluster_mobile/features/profile/presentation/ui/subscribers_card_widget.dart';
import 'package:bluster_mobile/features/profile/presentation/view_model/profile_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:dropdown_search/dropdown_search.dart';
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
  final ScrollController scrollController = ScrollController();
  late ProfileViewModel viewModel;

  // ключ для вставки любимых тегов полученных с бека, без него ui не обновляется
  final _openDropDownProgKey = GlobalKey<DropdownSearchState<String>>();

  @override
  Widget build(BuildContext context) {
    viewModel = Provider.of<ProfileViewModel>(context);
    _openDropDownProgKey.currentState?.changeSelectedItems(viewModel.oldFavoriteTags);

    return Scaffold(
        backgroundColor: AppColors.white,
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
            actions: <Widget>[
              if (widget.arguments.accountType == AccountType.mine)
                Row(
                  children: [
                    IconButton(
                      icon: SvgPicture.asset("assets/settings_icon.svg"),
                      splashRadius: Dimen.splashRadius15,
                      iconSize: Dimen.iconSize20,
                      onPressed: () {
                        Navigator.pushNamed(context, NavRoute.settings.name);
                      },
                    ),
                    IconButton(
                      icon: SvgPicture.asset("assets/edit_icon.svg"),
                      splashRadius: Dimen.splashRadius15,
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                            context, NavRoute.editProfile.name,
                            arguments: EditProfileArgs(
                                firstname: viewModel.profileModel.firstname,
                                lastname: viewModel.profileModel.lastname,
                                aboutMe: viewModel.profileModel.aboutMe,
                                email: viewModel.profileModel.email,
                                birthDate: viewModel.profileModel.birthDate,
                                sex: viewModel.profileModel.sex,
                                location: viewModel.profileModel.location,
                                accountPrivacy:
                                    viewModel.profileModel.accountType));
                      },
                    ),
                  ],
                )
            ]),
        body: Stack(
          children: [
            RefreshIndicator(
              onRefresh: () => viewModel.refresh(widget.arguments.accountType,
                  widget.arguments.userId ?? 0, true),
              child: SingleChildScrollView(
                controller: scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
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
                          if (!(viewModel.profileModel.aboutMe?.isEmpty ??
                              true))
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 15.0),
                                Text(
                                  ProfileStrings.aboutMe,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: AppColors.black,
                                  ),
                                ),
                                const SizedBox(height: 5.0),
                                Text(
                                  viewModel.profileModel.aboutMe ??
                                      ProfileStrings.fieldNotFilled,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: AppColors.blackMainText,
                                  ),
                                ),
                              ],
                            ),
                          const SizedBox(height: 15),
                          SubscribersCardWidget(
                              accountType: widget.arguments.accountType),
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
                              borderRadius:
                                  BorderRadius.circular(Dimen.radius5),
                            ),
                            child: DropdownSearch<String>.multiSelection(
                              key: _openDropDownProgKey,
                              selectedItems: viewModel.oldFavoriteTags,
                              items: viewModel.allTags,
                              enabled: widget.arguments.accountType == AccountType.mine,
                              onChanged: (value) => {
                                viewModel.updateTags(value)
                              },
                              dropdownDecoratorProps: DropDownDecoratorProps(
                                dropdownSearchDecoration: InputDecoration(
                                  hintText: ProfileStrings.favouriteTagsHint,
                                  border: InputBorder.none,
                                ),
                              ),
                              popupProps: PopupPropsMultiSelection.menu(
                                  isFilterOnline: true,
                                  searchDelay: const Duration(milliseconds: 10),
                                  disabledItemFn: (String tag) {
                                    if(viewModel.oldFavoriteTags.length >= 3 && !viewModel.oldFavoriteTags.contains(tag)){
                                      return true;
                                    }
                                    return false;
                                  },
                                  showSelectedItems: true,
                                  showSearchBox: true
                              ),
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
                        ],
                      ),
                    ),
                    ScrollPaginationWidget<PostCardModel>(
                        scrollController: scrollController,
                        onLastPage: () {},
                        fetchData: () => viewModel.refresh(
                            widget.arguments.accountType,
                            widget.arguments.userId ?? 0,
                            false),
                        increasePage: () {
                          viewModel.page++;
                        },
                        totalElements:
                            viewModel.discussionsListEntity.totalElements ?? 0,
                        content: viewModel.postsCardModel,
                        isMainScroll: false,
                        itemBuilder: (data, index) {
                          return Container(
                              padding: const EdgeInsets.only(
                                  left: 13.0, right: 12.0, top: 6.0),
                              child: ChangeNotifierProvider(
                                create: (_) => PostCardViewModel(),
                                child: PostCardWidget(
                                  data: data,
                                  onCommentsPressed: (discussionId) {
                                    Navigator.pushNamed(
                                        context, NavRoute.comments.name,
                                        arguments: {
                                          'discussionId': discussionId
                                        });
                                  },
                                ),
                              ));
                        }),
                    const SizedBox(height: 10.0)
                  ],
                ),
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
