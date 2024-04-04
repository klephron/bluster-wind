import 'package:bluster_mobile/features/feed/presentation/resources/search_modes_enum.dart';
import 'package:bluster_mobile/features/feed/presentation/resources/strings.dart';
import 'package:bluster_mobile/features/feed/presentation/view_model/feed_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

Widget searchAppBar(FeedViewModel viewModel, BuildContext context, VoidCallback onExitPressed){
  return SliverAppBar(
    automaticallyImplyLeading: false,
    floating: true,
    backgroundColor: AppColors.white,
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
                          //controller: textEditingController,
                          decoration: const InputDecoration(
                            hintText: FeedStrings.searchHint,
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
                    FeedStrings.cancel,
                    style: getTheme()
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: AppColors.red),
                  ),
                ),
                onTap: () {
                  onExitPressed();
                  //textEditingController.clear();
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
            searchModeWidget(viewModel, SearchModeEnum.all),
            const Padding(
                padding:
                EdgeInsets.only(left: Dimen.paddingHorizontal13)),
            searchModeWidget(viewModel, SearchModeEnum.nick),
            const Padding(
                padding:
                EdgeInsets.only(left: Dimen.paddingHorizontal13)),
            searchModeWidget(viewModel, SearchModeEnum.post),
            const Padding(
                padding:
                EdgeInsets.only(left: Dimen.paddingHorizontal13)),
            searchModeWidget(viewModel, SearchModeEnum.tags),
          ],
        ),
        Container(
          height: Dimen.borderWidth,
          width: double.infinity,
          color: AppColors.stroke,
        ),
      ],
    ),
  );
}

Widget searchModeWidget(FeedViewModel viewModel, SearchModeEnum mode) {

  return GestureDetector(
    onTap: () {
      viewModel.onChangeMode(mode);
    },
    child: Text(
      FeedStrings.modes[mode] ?? "",
      style: viewModel.styles[mode],
    ),
  );
}