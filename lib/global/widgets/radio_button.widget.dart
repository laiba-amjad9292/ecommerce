import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/utils/constants/app_colors.util.dart';

class RadioBox extends StatefulWidget {
  const RadioBox(
      {super.key,
      required this.value,
      this.hasError = false,
      required this.onChanged,
      required this.isDisabled});

  final bool value;
  final bool hasError;
  final bool isDisabled;
  final ValueChanged<bool?> onChanged;

  @override
  State<RadioBox> createState() => _RadioBoxState();
}

class _RadioBoxState extends State<RadioBox> {
  Color getColor(Color color, {isBorderColor = false}) {
    return widget.isDisabled ? AppColors.white : color;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.onChanged(!widget.value);
      },
      child: Container(
        padding: const EdgeInsets.all(4.5),
        height: 24,
        width: 24,
        decoration: BoxDecoration(
          color: widget.value == true ? AppColors.white : AppColors.color98A2B3,
          borderRadius: BorderRadius.circular(
            50,
          ),
          border: Border.all(
            color: widget.hasError
                ? AppColors.colorF97970
                : getColor(AppColors.color98A2B3),
            width: 1.5,
          ),
        ),
        child: widget.value == true
            ? Container(
                decoration: BoxDecoration(
                  color:
                      widget.value == true ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(
                    50,
                  ),
                ),
              )
            : null,
      ),
    );
  }
}
