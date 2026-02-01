import 'package:bluster_mobile/core/ui/checkbox_button.dart';
import 'package:bluster_mobile/core/ui/gender_enum.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/strings.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';

class GenderChoice extends StatefulWidget {
  final Function onGenderSelectedCallback;
  final GenderEnum? alreadySelectedGender;

  const GenderChoice(
      {Key? key, required this.onGenderSelectedCallback, this.alreadySelectedGender})
      : super(key: key);

  @override
  State<GenderChoice> createState() => _GenderChoiceState();
}

class _GenderChoiceState extends State<GenderChoice> {
  int selectedElement = -1;

  @override
  void initState() {
    selectedElement = widget.alreadySelectedGender == null ? -1 : widget.alreadySelectedGender == GenderEnum.FEMALE ? 0 : 1;
    super.initState();
  }

  void selectElement(int index) {
    setState(() {
      selectedElement = index;
      widget.onGenderSelectedCallback(
          index == 0 ? GenderEnum.FEMALE : GenderEnum.MALE);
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
              text: ProfileStrings.female,
              index: 0,
              isSelected: selectedElement == 0,
              onSelect: selectElement),
          const Padding(
              padding: EdgeInsets.only(right: Dimen.paddingHorizontal28)),
          CheckboxButton(
              text: ProfileStrings.male,
              index: 1,
              isSelected: selectedElement == 1,
              onSelect: selectElement)
        ],
      ),
    );
  }
}
