import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';

class DataFormField extends StatefulWidget {
  final String hint;
  final String? text;
  final ValueChanged<String>? onChanged;
  final TextInputType? inputType;
  final bool isMultiline;

  const DataFormField({
    Key? key,
    required this.hint,
    this.text,
    this.onChanged,
    this.inputType,
    this.isMultiline = false
  }) : super(key: key);

  @override
  State<DataFormField> createState() => _DataFormFieldState();
}

class _DataFormFieldState extends State<DataFormField> {
  final TextEditingController _textController = TextEditingController();

  @override
  void initState() {
    _textController.value = TextEditingValue(
      text: widget.text ?? "",
      selection: TextSelection.fromPosition(
        TextPosition(offset: widget.text?.length ?? 0),
      ),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      margin: const EdgeInsets.only(
          top: Dimen.paddingVertical13,
          left: Dimen.paddingHorizontal28,
          right: Dimen.paddingHorizontal28),
      decoration: BoxDecoration(
        border: Border.all(width: Dimen.borderWidth, color: AppColors.stroke),
        borderRadius: BorderRadius.circular(Dimen.radius5),
      ),
      child: Row(
        children: [
          const Padding(
            padding: EdgeInsets.only(left: Dimen.paddingHorizontal12),
          ),
          Expanded(
            child: TextField(
              controller: _textController,
              keyboardType: widget.inputType,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                hintText: widget.hint,
                hintStyle: const TextStyle(color: AppColors.textHint),
                border: InputBorder.none,
              ),
              onChanged: (text) {
                widget.onChanged?.call(text);
              },
              maxLines: widget.isMultiline ? null : 1,
            ),
          ),
        ],
      ),
    );
  }
}
