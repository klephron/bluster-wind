import 'package:bluster_mobile/core/ui/gender_enum.dart';
import 'package:bluster_mobile/core/utils/date_converter.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/account_type.dart';
import 'package:bluster_mobile/features/profile/presentation/view_model/profile_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class AvatarCardWidget extends StatefulWidget {
  final int? userId;
  final AccountType accountType;

  const AvatarCardWidget({super.key, required this.accountType, this.userId});

  @override
  State<AvatarCardWidget> createState() => _AvatarCardWidgetState();
}

class _AvatarCardWidgetState extends State<AvatarCardWidget> {
  String? buildName(String? firstname, String? lastname) {
    return ("$firstname $lastname");
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<ProfileViewModel>(context);

    return Stack(
      children: [
        Container(
          height: 120,
          margin: const EdgeInsets.only(left: 60),
          padding: const EdgeInsets.only(left: 60, top: 7, right: 9),
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(Dimen.radius5),
              bottomRight: Radius.circular(Dimen.radius5),
            ),
            border: Border.all(
              width: Dimen.borderWidth,
              color: AppColors.stroke,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(width: 16.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(viewModel.profileModel.username ?? "",
                        style: getTheme().textTheme.titleMedium),
                    const SizedBox(height: 5.0),
                    Text(
                      buildName(viewModel.profileModel.firstname,
                              viewModel.profileModel.lastname) ??
                          "",
                      style: getTheme().textTheme.bodyMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 5.0),
                    Text(viewModel.profileModel.sex?.transcription ?? "",
                        style: getTheme().textTheme.bodyMedium),
                    const SizedBox(height: 5.0),
                    Row(
                      children: [
                        Text(viewModel.profileModel.location ?? "",
                            style: getTheme().textTheme.bodyMedium),
                        const SizedBox(width: 5.0),
                        Text(
                            DateConverter.getAge(
                                    viewModel.profileModel.birthDate) ??
                                "",
                            style: getTheme().textTheme.bodyMedium),
                      ],
                    ),
                    const SizedBox(height: 5.0),
                  ],
                ),
              ),
              if (widget.accountType == AccountType.other)
                Align(
                  alignment: Alignment.topRight,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        if (viewModel.profileModel.isFollowed == true) {
                          viewModel.unfollowUser(widget.userId ?? 0);
                          viewModel.profileModel.isFollowed = false;
                        } else {
                          viewModel.followUser(widget.userId ?? 0);
                          viewModel.profileModel.isFollowed = true;
                        }
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.all(2),
                      width: 26.0,
                      height: 26.0,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(Dimen.radius5),
                        color: viewModel.profileModel.isFollowed == false
                            ? AppColors.red
                            : AppColors.stroke,
                      ),
                      child: Icon(
                        viewModel.profileModel.isFollowed == false
                            ? Icons.add
                            : Icons.check,
                        color: viewModel.profileModel.isFollowed == false
                            ? AppColors.white
                            : AppColors.grey,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(60),
          ),
          alignment: Alignment.center,
          child: SvgPicture.asset(
            "assets/avatar_placeholder.svg",
            width: 120,
            height: 120,
            colorFilter:
                const ColorFilter.mode(AppColors.grey, BlendMode.srcIn),
          ),
        )
      ],
    );
  }
}
