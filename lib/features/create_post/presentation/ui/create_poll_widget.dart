import 'package:bluster_mobile/features/create_post/presentation/view_model/create_post_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CreatePollWidget extends StatefulWidget {
  final CreatePostViewModel viewModel;
  const CreatePollWidget({super.key, required this.viewModel});

  @override
  State<CreatePollWidget> createState() => _CreatePollWidgetState();
}

class _CreatePollWidgetState extends State<CreatePollWidget> {

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(
          left: Dimen.paddingHorizontal16,
          right: Dimen.paddingHorizontal16,
          top: Dimen.paddingVertical8
      ),
      margin: const EdgeInsets.only(top: Dimen.paddingVertical8),
      decoration: BoxDecoration(
        border: Border.all(width: Dimen.borderWidth, color: widget.viewModel.screenColor),
        borderRadius: BorderRadius.circular(Dimen.radius10),
      ),
      child: ListView(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        children: [
          for (int i = 0; i < widget.viewModel.pollOptions.length; i++)
            Container(
              margin: const EdgeInsets.only(top: Dimen.paddingVertical8),
              decoration: BoxDecoration(
                border: Border.all(width: Dimen.borderWidth, color: widget.viewModel.screenColor),
                borderRadius: BorderRadius.circular(Dimen.radius5),
              ),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: Dimen.paddingHorizontal13, right: 8),
                    child:
                        SvgPicture.asset('assets/circle_gray.svg'),
                  ),
                  Expanded(
                    child: TextField(
                      decoration: const InputDecoration(
                        hintText: "Вариант ответа",
                        hintStyle: TextStyle(color: AppColors.textHint),
                        border: InputBorder.none,
                      ),
                      maxLines: null,
                      onChanged: (value) {
                        setState(() {
                          widget.viewModel.pollOptions[i].title = value;
                          widget.viewModel.checkFields();
                        });
                      },
                    ),
                  ),
                  if (i == widget.viewModel.pollOptions.length - 1 && widget.viewModel.pollOptions.length > 2)
                    IconButton(
                      icon:
                          SvgPicture.asset("assets/close_icon.svg"),
                      onPressed: () {
                        setState(() {
                          widget.viewModel.removeAnswerField();
                        });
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
                    setState(() {
                      widget.viewModel.addAnswerField();
                    });
                  },//addAnswerField,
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
