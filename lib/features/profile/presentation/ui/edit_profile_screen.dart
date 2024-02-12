import 'package:bluster_mobile/core/ui/form_field.dart';
import 'package:bluster_mobile/features/profile/domain/entity/edit_profile_entity.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/strings.dart';
import 'package:bluster_mobile/features/profile/presentation/view_model/profile_view_model.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class EditProfileScreen extends StatefulWidget {
  final EditProfileEntity profileEntity;

  const EditProfileScreen({super.key, required this.profileEntity});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<ProfileViewModel>(context);

    return Scaffold(
        appBar: AppBar(
          title: Text(
            ProfileStrings.editProfile,
            style: getTheme().textTheme.bodyMedium,
          ),
          titleSpacing: 0,
          elevation: 0,
          backgroundColor: Colors.transparent,
          leading: IconButton(
            icon: SvgPicture.asset("assets/close_icon.svg"),
            splashRadius: Dimen.splashRadius20,
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: Column(
          children: [
            DataFormField(hint: "ghafa", ),
            DataFormField(hint: "gfad", ),
            DataFormField(hint: "gfds", ),
            DataFormField(hint: "gtrwtwhafa", ),
          ],
        )
    );
  }
}
