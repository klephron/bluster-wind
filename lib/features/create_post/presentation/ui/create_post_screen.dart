import 'package:bluster_mobile/core/ui/snackbar_message.dart';
import 'package:bluster_mobile/features/create_post/presentation/ui/date_picker_widget.dart';
import 'package:bluster_mobile/features/create_post/presentation/view_model/create_post_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/features/create_post/presentation/resources/strings.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:logger/logger.dart';
import 'poll_style_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'create_poll_widget.dart';
import 'package:provider/provider.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<StatefulWidget> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final theme = getTheme();
  late CreatePostViewModel viewModel;

  @override
  void initState() {
    viewModel = Provider.of<CreatePostViewModel>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      viewModel.getAllTags();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CreatePostViewModel>(builder: (context, viewModel, child) {
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          title: Text(
            CreatePostStrings.createPoll,
            style: theme.textTheme.bodyMedium,
          ),
          titleSpacing: 0,
          elevation: 0,
          backgroundColor: Colors.transparent,
          leading: IconButton(
            icon: SvgPicture.asset("assets/close_icon.svg"),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          actions: <Widget>[
            IconButton(
              icon: SvgPicture.asset("assets/clock_icon.svg",
                  colorFilter: viewModel.timePickerOpened
                      ? const ColorFilter.mode(AppColors.red, BlendMode.srcIn)
                      : const ColorFilter.mode(
                          AppColors.black, BlendMode.srcIn)),
              splashRadius: Dimen.splashRadius15,
              onPressed: () {
                viewModel.timePickerOpened = !viewModel.timePickerOpened;
                viewModel.updateObservers();
              },
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: viewModel.createPostModel.isButtonEnabled
                      ? AppColors.red
                      : AppColors.stroke,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(Dimen.radius5),
                  ),
                  foregroundColor: AppColors.grey,
                ),
                onPressed: viewModel.createPostModel.isButtonEnabled
                    ? () async {
                        FocusScope.of(context).unfocus(); //закрытие клавиатуры
                        await viewModel.createPost();
                        if (context.mounted) {
                          if (viewModel.isError) {
                            showMessage(viewModel.errorMessage, context);
                            viewModel.isError = false;
                          } else if (context.mounted && viewModel.isSuccess) {
                            Navigator.pop(context);
                          }
                        }
                      }
                    : null,
                child: Text(
                  CreatePostStrings.next,
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: AppColors.textHint),
                ),
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
            child: Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: Dimen.paddingHorizontal13),
          child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                if (viewModel.timePickerOpened) const DateTimePickerWidget(),
                if (viewModel.timePickerOpened) const SizedBox(height: 14),
                TextField(
                    style: theme.textTheme.titleMedium?.copyWith(
                        color: viewModel.selectedPollStyle == -1
                            ? AppColors.black
                            : viewModel.screenColor),
                    maxLines: null,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                        hintText: CreatePostStrings.header,
                        hintStyle: theme.textTheme.titleMedium
                            ?.copyWith(color: AppColors.textHint),
                        border: InputBorder.none,
                        isDense: true),
                    onChanged: (value) {
                      if ((viewModel.createPostModel.discussionTitle.isEmpty &&
                              value.isNotEmpty) ||
                          (viewModel
                                  .createPostModel.discussionTitle.isNotEmpty &&
                              value.isEmpty)) {
                        viewModel.createPostModel.discussionTitle = value;
                        viewModel.checkFields();
                      } else {
                        viewModel.createPostModel.discussionTitle = value;
                      }
                    }),
                Padding(
                  padding: const EdgeInsets.only(top: 0),
                  child: TextField(
                      style: theme.textTheme.bodyMedium,
                      maxLines: null,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                          hintText: CreatePostStrings.mainText,
                          hintStyle: theme.textTheme.bodyMedium
                              ?.copyWith(color: AppColors.textHint),
                          border: InputBorder.none,
                          isDense: true),
                      onChanged: (value) {
                        if ((viewModel.createPostModel.discussionText.isEmpty &&
                                value.isNotEmpty) ||
                            (viewModel.createPostModel.discussionText
                                    .isNotEmpty &&
                                value.isEmpty)) {
                          viewModel.createPostModel.discussionText = value;
                          viewModel.checkFields();
                        } else {
                          viewModel.createPostModel.discussionText = value;
                        }
                      }),
                ),
                const CreatePollWidget(),
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Text(
                    CreatePostStrings.discussionDesign,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.black,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                const PollStyleWidget(),
                const SizedBox(height: Dimen.height16),
                Text(
                  CreatePostStrings.enterTags,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.black,
                  ),
                ),
                const SizedBox(height: 9),
                Container(
                  padding: const EdgeInsets.only(left: 9),
                  decoration: BoxDecoration(
                    border: Border.all(
                        width: Dimen.borderWidth, color: viewModel.screenColor),
                    borderRadius: BorderRadius.circular(Dimen.radius10),
                  ),
                  child: DropdownSearch<String>.multiSelection(
                    selectedItems: viewModel.selectedTags,
                    items: viewModel.allTags,
                    onChanged: (value) => {
                      //viewModel.updateTags(value)
                      viewModel.selectedTags = value,
                      Logger().d(viewModel.selectedTags)
                    },
                    dropdownDecoratorProps: DropDownDecoratorProps(
                      dropdownSearchDecoration: InputDecoration(
                        hintText: CreatePostStrings.yourTags,
                        border: InputBorder.none,
                      ),
                    ),
                    popupProps: PopupPropsMultiSelection.menu(
                        isFilterOnline: true,
                        searchDelay: const Duration(milliseconds: 10),
                        disabledItemFn: (String tag) {
                          if (viewModel.selectedTags.length >= 3 &&
                              !viewModel.allTags.contains(tag)) {
                            return true;
                          }
                          return false;
                        },
                        showSelectedItems: true,
                        showSearchBox: true),
                  ),
                ),
                const SizedBox(height: Dimen.height13),
              ]),
        )),
      );
    });
  }
}
