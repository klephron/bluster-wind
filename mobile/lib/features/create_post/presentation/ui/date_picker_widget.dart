import 'package:bluster_mobile/features/create_post/presentation/view_model/create_post_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class DateTimePickerWidget extends StatelessWidget {
  const DateTimePickerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<CreatePostViewModel>(context);

    void selectDate(BuildContext context) async {
      final DateTime? picked = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime.now(),
          lastDate: DateTime(2101));
      if (picked != null && picked != viewModel.selectedDate) {
        viewModel.selectedDate = picked;
        viewModel.checkFields();
      }
    }

    return Row(
      children: <Widget>[
        Container(
          width: 140,
          height: 43,
          padding: const EdgeInsets.only(left: 9),
          decoration: BoxDecoration(
            border:
                Border.all(width: Dimen.borderWidth, color: AppColors.stroke),
            borderRadius: BorderRadius.circular(Dimen.radius5),
          ),
          child: TextField(
            style: const TextStyle(color: AppColors.black),
            decoration: InputDecoration(
              hintText:
                  '${viewModel.selectedDate.day}-${viewModel.selectedDate.month.toString()}-${viewModel.selectedDate.year.toString()}',
              hintStyle: const TextStyle(color: AppColors.black),
              border: InputBorder.none,
              suffixIcon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: SvgPicture.asset(
                  "assets/calendar_icon.svg",
                ),
              ),
            ),
            readOnly: true,
            onTap: () => selectDate(context),
          ),
        ),
        const SizedBox(width: 13),
        Container(
          width: 43,
          height: 43,
          padding: const EdgeInsets.only(left: 9),
          decoration: BoxDecoration(
            border:
                Border.all(width: Dimen.borderWidth, color: AppColors.stroke),
            borderRadius: BorderRadius.circular(Dimen.radius5),
          ),
          child: TextField(
            keyboardType: TextInputType.datetime,
            maxLength: 2,
            style: const TextStyle(color: AppColors.black),
            decoration: InputDecoration(
                hintText: viewModel.selectedHours,
                hintStyle: const TextStyle(color: AppColors.black),
                border: InputBorder.none,
                counterText: ''),
            onChanged: (value) {
              if (value.isEmpty) {
                viewModel.selectedHours = "00";
              } else {
                viewModel.selectedHours = value;
              }
              viewModel.checkFields();
            },
          ),
        ),
        const SizedBox(width: 17),
        Container(
          width: 43,
          height: 43,
          padding: const EdgeInsets.only(left: 9),
          decoration: BoxDecoration(
            border:
                Border.all(width: Dimen.borderWidth, color: AppColors.stroke),
            borderRadius: BorderRadius.circular(Dimen.radius5),
          ),
          child: TextField(
            keyboardType: TextInputType.datetime,
            maxLength: 2,
            style: const TextStyle(color: AppColors.black),
            decoration: InputDecoration(
                hintText: viewModel.selectedMinutes,
                hintStyle: const TextStyle(color: AppColors.black),
                border: InputBorder.none,
                counterText: ''),
            onChanged: (value) {
              if (value.isEmpty) {
                viewModel.selectedMinutes = "00";
              } else {
                viewModel.selectedMinutes = value;
              }
              viewModel.checkFields();
            },
          ),
        ),
      ],
    );
  }
}
