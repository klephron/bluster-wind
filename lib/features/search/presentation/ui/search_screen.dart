import 'dart:developer';

import 'package:bluster_mobile/common/post_card/presentation/ui/post_card_model.dart';
import 'package:bluster_mobile/common/post_card/presentation/ui/post_card_widget.dart';
import 'package:bluster_mobile/common/post_card/presentation/view_model/post_card_view_model.dart';
import 'package:bluster_mobile/core/navigation/NavRoute.dart';
import 'package:bluster_mobile/core/ui/bottom_navigation_app_bar.dart';
import 'package:bluster_mobile/core/ui/form_field.dart';
import 'package:bluster_mobile/core/ui/scroll_pagination/scoll_pagination_widget.dart';
import 'package:bluster_mobile/features/search/presentation/resources/strings.dart';
import 'package:bluster_mobile/features/search/presentation/view_model/search_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

Widget SearchMode(SearchViewModel viewModel, String mode) {
  return GestureDetector(
    onTap: () {
      viewModel.onChangeMode(mode);
    },
    child: Text(
      SearchStrings.modes[mode] ?? "",
      style: viewModel.styles[mode],
    ),
  );
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late TextEditingController textEditingController;

  @override
  void initState() {
    super.initState();
    textEditingController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<SearchViewModel>(context);
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              automaticallyImplyLeading: false,
              backgroundColor: Colors.transparent,
              expandedHeight: 112,
              flexibleSpace: Column(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.only(
                              top: Dimen.paddingVertical13,
                              left: Dimen.paddingHorizontal13,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(
                                  width: Dimen.borderWidth,
                                  color: AppColors.stroke),
                              borderRadius:
                                  BorderRadius.circular(Dimen.radius5),
                            ),
                            child: Row(
                              children: [
                                const Padding(
                                  padding: EdgeInsets.only(
                                      left: Dimen.paddingHorizontal12),
                                ),
                                SvgPicture.asset("assets/search_gray.svg"),
                                const Padding(
                                  padding: EdgeInsets.only(
                                      right: Dimen.paddingHorizontal8),
                                ),
                                Expanded(
                                  child: TextField(
                                    controller: textEditingController,
                                    decoration: const InputDecoration(
                                      hintText: SearchStrings.searchHint,
                                      hintStyle:
                                          TextStyle(color: AppColors.textHint),
                                      border: InputBorder.none,
                                    ),
                                    onChanged: (text) async {
                                      viewModel.currentSearch = text;
                                      await viewModel.onSearchChanged();
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        GestureDetector(
                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: Dimen.paddingHorizontal16,
                              right: Dimen.paddingHorizontal11,
                            ),
                            child: Text(
                              SearchStrings.cancel,
                              style: getTheme()
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(color: AppColors.red),
                            ),
                          ),
                          onTap: () {
                            setState(() {
                              viewModel.currentSearch = "";
                              textEditingController.clear();
                            });
                          },
                        )
                      ],
                    ),
                  ),
                  const Padding(
                      padding: EdgeInsets.only(top: Dimen.paddingVertical12)),
                  Row(
                    children: [
                      const Padding(
                          padding:
                              EdgeInsets.only(left: Dimen.paddingHorizontal13)),
                      SearchMode(viewModel, "all"),
                      const Padding(
                          padding:
                              EdgeInsets.only(left: Dimen.paddingHorizontal13)),
                      SearchMode(viewModel, "nick"),
                      const Padding(
                          padding:
                              EdgeInsets.only(left: Dimen.paddingHorizontal13)),
                      SearchMode(viewModel, "post"),
                      const Padding(
                          padding:
                              EdgeInsets.only(left: Dimen.paddingHorizontal13)),
                      SearchMode(viewModel, "tags"),
                    ],
                  ),
                ],
              ),
            ),
            ScrollPaginationWidget<PostCardModel>(
              scrollController: ScrollController(),
              onLastPage: () {},
              fetchData: viewModel.getSearchResult,
              increasePage: () {
                viewModel.page++;
              },
              totalElements: viewModel.searchModel.totalElements ?? 0,
              content: viewModel.postsCardModel,
              isMainScroll: false,
              itemBuilder: (data) {
                return Container(
                    padding: const EdgeInsets.only(
                        left: Dimen.paddingHorizontal12,
                        right: Dimen.paddingHorizontal13,
                        top: Dimen.paddingVertical6),
                    child: ChangeNotifierProvider(
                      create: (_) => PostCardViewModel(),
                      child: PostCardWidget(
                        data: data,
                        onCommentsPressed: (discussionId) {
                          Navigator.pushNamed(context, NavRoute.comments.name,
                              arguments: {'discussionId': discussionId});
                        },
                      ),
                    ));
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationAppBar(
        feedType: "none",
      ),
    );
  }
}
