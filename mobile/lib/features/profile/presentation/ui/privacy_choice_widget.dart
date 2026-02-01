import 'package:bluster_mobile/core/ui/account_privacy_enum.dart';
import 'package:bluster_mobile/core/ui/checkbox_button.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/strings.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';

class PrivacyChoiceWidget extends StatefulWidget {
  final Function onPrivacySelectedCallback;
  final AccountPrivacyEnum? alreadySelectedPrivacy;

  const PrivacyChoiceWidget(
      {Key? key, required this.onPrivacySelectedCallback, this.alreadySelectedPrivacy})
      : super(key: key);

  @override
  State<PrivacyChoiceWidget> createState() => _PrivacyChoiceWidgetState();
}

class _PrivacyChoiceWidgetState extends State<PrivacyChoiceWidget> {
  int selectedElement = -1;

  @override
  void initState() {
    selectedElement = widget.alreadySelectedPrivacy == null ? -1 : widget.alreadySelectedPrivacy == AccountPrivacyEnum.PRIVATE ? 0 : 1;
    super.initState();
  }

  void selectElement(int index) {
    setState(() {
      selectedElement = index;
      widget.onPrivacySelectedCallback(
          index == 0 ? AccountPrivacyEnum.PRIVATE : AccountPrivacyEnum.PUBLIC);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
          top: Dimen.paddingVertical5, left: Dimen.paddingHorizontal28),
      child: Row(
        children: [
          CheckboxButton(
              text: ProfileStrings.private,
              index: 0,
              isSelected: selectedElement == 0,
              onSelect: selectElement),
          const Padding(
              padding: EdgeInsets.only(right: Dimen.paddingHorizontal28)),
          CheckboxButton(
              text: ProfileStrings.public,
              index: 1,
              isSelected: selectedElement == 1,
              onSelect: selectElement)
        ],
      ),
    );
  }
}

