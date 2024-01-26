import 'package:bluster_mobile/core/ui/strings/strings.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class BottomPostSettings extends StatelessWidget {
  final VoidCallback? onReport;
  final VoidCallback? onBlockUser;
  final VoidCallback? onHidePost;
  final VoidCallback? onSubscribe;

  const BottomPostSettings(
      {Key? key,
      this.onReport,
      this.onBlockUser,
      this.onHidePost,
      this.onSubscribe})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
        ),
        child: Container(
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(5.0),
              topRight: Radius.circular(5.0),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 10),
                height: 5,
                width: 48,
                decoration: BoxDecoration(
                  color: AppColors.grayLine,
                  borderRadius: BorderRadius.circular(5.0),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 14.0),
                    child: IconButton(
                      icon: SvgPicture.asset("assets/close_icon.svg"),
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.zero,
                      splashRadius: Dimen.splashRadius20,
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  )
                ],
              ),
              buildMenuItem(
                  icon: "assets/report_icon.svg",
                  text: CoreStrings.report,
                  onTap: onReport),
              buildMenuItem(
                  icon: "assets/block_icon.svg",
                  text: CoreStrings.blockUser,
                  onTap: onBlockUser),
              buildMenuItem(
                  icon: "assets/eye_icon.svg",
                  text: CoreStrings.hidePost,
                  onTap: onHidePost),
              buildMenuItem(
                  icon: "assets/subscribe_icon.svg",
                  text: CoreStrings.subscribe,
                  onTap: onSubscribe),
              const SizedBox(height: 18.0)
            ],
          ),
        ));
  }

  Widget buildMenuItem(
      {required String icon, required String text, VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(left: 14.0, right: 14.0, bottom: 10.0),
        child: Row(
          children: [
            SvgPicture.asset(icon,
                colorFilter:
                    const ColorFilter.mode(AppColors.black, BlendMode.srcIn)),
            const SizedBox(width: 10.0),
            Text(
              text,
              style: getTheme()
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.blackDiscussionText),
            ),
          ],
        ),
      ),
    );
  }
}
