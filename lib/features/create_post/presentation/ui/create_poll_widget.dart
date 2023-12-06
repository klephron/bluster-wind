import 'package:bluster_mobile/features/create_post/presentation/resources/strings.dart';
import 'package:bluster_mobile/features/create_post/presentation/view_model/create_post_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class CreatePollWidget extends StatelessWidget {
  const CreatePollWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<CreatePostViewModel>(context);

    return Container(
      padding: const EdgeInsets.only(
          left: Dimen.paddingHorizontal16,
          right: Dimen.paddingHorizontal16,
          top: Dimen.paddingVertical8),
      margin: const EdgeInsets.only(top: Dimen.paddingVertical8),
      decoration: BoxDecoration(
        border: Border.all(
            width: Dimen.borderWidth, color: viewModel.screenColor),
        borderRadius: BorderRadius.circular(Dimen.radius10),
      ),
      child: ListView(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        children: [
          for (int i = 0; i < viewModel.createPostModel.pollOptions.length; i++)
            Container(
              margin: const EdgeInsets.only(top: Dimen.paddingVertical8),
              decoration: BoxDecoration(
                border: Border.all(
                    width: Dimen.borderWidth,
                    color: viewModel.screenColor),
                borderRadius: BorderRadius.circular(Dimen.radius5),
              ),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                        left: Dimen.paddingHorizontal13, right: 8),
                    child: SvgPicture.asset('assets/circle_gray.svg'),
                  ),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: CreatePostStrings.answerChoice,
                        hintStyle: const TextStyle(color: AppColors.textHint),
                        border: InputBorder.none,
                      ),
                      maxLines: null,
                      onChanged: (value) {
                        viewModel.createPostModel.pollOptions[i].title = value;
                        viewModel.checkFields();
                      },
                    ),
                  ),
                  if (i == viewModel.createPostModel.pollOptions.length - 1 &&
                      viewModel.createPostModel.pollOptions.length > 2)
                    IconButton(
                      icon: SvgPicture.asset("assets/close_icon.svg"),
                      onPressed: () {
                        viewModel.removeAnswerField();
                      },
                    ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15.0),
            child: Align(
              alignment: Alignment.center,
              child: SizedBox(
                width: 29.0,
                height: 26.0,
                child: ElevatedButton(
                  onPressed: () {
                    viewModel.addAnswerField();
                  }, //addAnswerField,
                  style: ButtonStyle(
                      elevation: MaterialStateProperty.all(0),
                      backgroundColor:
                          MaterialStateProperty.all(AppColors.stroke),
                      padding: MaterialStateProperty.all(EdgeInsets.zero)),
                  child: const Icon(
                    Icons.add,
                    color: AppColors.grey,
                    size: 21.0,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
