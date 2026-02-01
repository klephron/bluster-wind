import 'package:bluster_mobile/core/navigation/NavRoute.dart';
import 'package:bluster_mobile/core/navigation/arguments/followers_args.dart';
import 'package:bluster_mobile/core/ui/gender_enum.dart';
import 'package:bluster_mobile/features/followers/presentation/resources/followers_type_enum.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/account_type.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/strings.dart';
import 'package:bluster_mobile/features/profile/presentation/view_model/profile_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class SubscribersCardWidget extends StatefulWidget {
  final AccountType accountType;

  const SubscribersCardWidget({super.key, required this.accountType});

  @override
  State<SubscribersCardWidget> createState() => _SubscribersCardWidgetState();
}

class _SubscribersCardWidgetState extends State<SubscribersCardWidget> {
  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<ProfileViewModel>(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        InkWell(
          onTap: () {
            Navigator.pushNamed(context, NavRoute.followers.name,
                arguments: FollowersArgs(
                    followersType: FollowersTypeEnum.FOLLOWINGS,
                    userId: viewModel.profileModel.id ?? 0,
                    support: widget.accountType == AccountType.mine ? ProfileStrings.youSupport : ProfileStrings.userSupports
                ));
          },
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: viewModel.profileModel.sex == GenderEnum.MALE
                    ? SvgPicture.asset("assets/boy_icon.svg")
                    : SvgPicture.asset("assets/girl_icon.svg"),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                      widget.accountType == AccountType.mine
                          ? ProfileStrings.youSupport
                          : ProfileStrings.userSupports,
                      style: getTheme().textTheme.bodySmall),
                  const SizedBox(width: 8.0),
                  Text(viewModel.profileModel.followings.toString(),
                      style: getTheme().textTheme.bodyMedium),
                ],
              ),
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.only(top: 14),
          height: 27.0,
          width: Dimen.borderWidth,
          color: AppColors.stroke,
        ),
        InkWell(
          onTap: () {
            Navigator.pushNamed(context, NavRoute.followers.name,
                arguments: FollowersArgs(
                    followersType: FollowersTypeEnum.FOLLOWERS,
                    userId: viewModel.profileModel.id ?? 0,
                    support: widget.accountType == AccountType.mine ? ProfileStrings.youSupported : ProfileStrings.userSupported
                ));
          },
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8, top: 8),
                child: SvgPicture.asset("assets/hands_icon.svg"),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                      widget.accountType == AccountType.mine
                          ? ProfileStrings.youSupported
                          : ProfileStrings.userSupported,
                      style: getTheme().textTheme.bodySmall),
                  const SizedBox(width: 8.0),
                  Text(viewModel.profileModel.followers.toString(),
                      style: getTheme().textTheme.bodyMedium),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
