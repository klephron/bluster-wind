import 'dart:developer';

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

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<SearchViewModel>(context);
    TextEditingController _textEditingController = TextEditingController();
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(
                      top: Dimen.paddingVertical13,
                      left: Dimen.paddingHorizontal13,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                          width: Dimen.borderWidth, color: AppColors.stroke),
                      borderRadius: BorderRadius.circular(Dimen.radius5),
                    ),
                    child: Row(
                      children: [
                        const Padding(
                          padding:
                              EdgeInsets.only(left: Dimen.paddingHorizontal12),
                        ),
                        SvgPicture.asset("assets/search_gray.svg"),
                        const Padding(
                          padding:
                              EdgeInsets.only(right: Dimen.paddingHorizontal8),
                        ),
                        Expanded(
                          child: TextField(
                            controller: _textEditingController,
                            decoration: const InputDecoration(
                              hintText: SearchStrings.searchHint,
                              hintStyle: TextStyle(color: AppColors.textHint),
                              border: InputBorder.none,
                            ),
                            onChanged: (text) {
                              viewModel.currentSearch = text;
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
                      _textEditingController.clear();
                    });
                  },
                )
              ],
            ),
            const Padding(
                padding: EdgeInsets.only(top: Dimen.paddingVertical12)),
            Row(
              children: [
                const Padding(
                    padding: EdgeInsets.only(left: Dimen.paddingHorizontal13)),
                GestureDetector(
                  onTap: () {
                    viewModel.onChangeMode("all");
                  },
                  child: Text(
                    SearchStrings.all,
                    style: viewModel.styles["all"],
                  ),
                ),
                const Padding(
                    padding: EdgeInsets.only(left: Dimen.paddingHorizontal13)),
                GestureDetector(
                  onTap: () {
                    viewModel.onChangeMode("nick");
                  },
                  child: Text(
                    SearchStrings.nick,
                    style: viewModel.styles["nick"],
                  ),
                ),
                const Padding(
                    padding: EdgeInsets.only(left: Dimen.paddingHorizontal13)),
                GestureDetector(
                  onTap: () {
                    viewModel.onChangeMode("post");
                  },
                  child: Text(
                    SearchStrings.post,
                    style: viewModel.styles["post"],
                  ),
                ),
                const Padding(
                    padding: EdgeInsets.only(left: Dimen.paddingHorizontal13)),
                GestureDetector(
                  onTap: () {
                    viewModel.onChangeMode("tags");
                  },
                  child: Text(
                    SearchStrings.tags,
                    style: viewModel.styles["tags"],
                  ),
                ),
              ],
            )
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationAppBar(feedType: "none"),
    );
  }
}
