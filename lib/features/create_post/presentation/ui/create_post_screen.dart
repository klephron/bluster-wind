import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/features/create_post/presentation/resources/strings/strings.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'poll_style_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'create_poll_widget.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final theme = getTheme();
  /*bool isButtonEnabled = false;

  void checkConditions() {
    bool allFieldsFilled = answerFields.every((field) => field.isNotEmpty);
    bool styleSelected = selectedElement != -1;
    bool lastTextFieldFilled = answerFields.last.isNotEmpty;

    setState(() {
      isButtonEnabled = allFieldsFilled && styleSelected && lastTextFieldFilled;
    });
  }*/

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: SvgPicture.asset("assets/close_icon.svg"),
          onPressed: () {
            //TODO
          },
        ),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: /*isButtonEnabled ? AppColors.red :*/ AppColors.stroke,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(Dimen.radius5),
                ),
                foregroundColor: AppColors.grey,
              ),
              onPressed: /*isButtonEnabled ?*/ () {
                //TODO
              } /*: null*/,
              child: Text(
                  Strings.next,
                style: theme.textTheme.bodySmall,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Dimen.paddingHorizontal13),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    "Помогите выбрать наряд",
                    style: theme.textTheme.titleMedium?.copyWith(
                        color: AppColors.grey,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      "Основной текст",
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.grey,
                      ),
                    ),
                  ),
                  const CreatePollWidget(),
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Text(
                      Strings.pollDesign,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.grey,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  const PollStyleWidget(),
                  const SizedBox(height: Dimen.height16),
                  Text(
                    Strings.enterTags,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.grey,
                    ),
                  ),
                  const SizedBox(height: 9),
                  Container(
                    padding: const EdgeInsets.only(left: 9),
                    decoration: BoxDecoration(
                      border: Border.all(width: Dimen.borderWidth, color: AppColors.stroke),
                      borderRadius: BorderRadius.circular(Dimen.radius10),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: Strings.yourTags,
                        hintStyle: const TextStyle(color: AppColors.textHint),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: Dimen.height13),
                ]),
          )),
    );
  }
}