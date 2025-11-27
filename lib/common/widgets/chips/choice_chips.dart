import 'package:flutter/material.dart';
import 'package:mobile_app/common/widgets/custom_shapes/containers/circular_container.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';

class EChoiceChip extends StatelessWidget {
  const EChoiceChip({
    super.key,
    required this.text,
    required this.selected,
    this.onSelected,
  });

  final String text;
  final bool selected;
  final ValueChanged<bool>? onSelected;

  @override
  Widget build(BuildContext context) {

    final bool isColor = EHelperFunctions.getColor(text) != null;
    final Color? color= EHelperFunctions.getColor(text);

    return Theme(
      data: Theme.of(context).copyWith(canvasColor: EColors.transparent),
      child: ChoiceChip(
        label: isColor? SizedBox() : Text(text),
        selected: selected,
        onSelected: onSelected,
        labelStyle: TextStyle(color: selected? EColors.white : null),
        avatar: isColor? ECircularContainer(width: 50, height: 50, backgroundColor: color,) : null,
        shape: isColor? CircleBorder() : null,
        backgroundColor: isColor? color : null,
        labelPadding: isColor? EdgeInsets.all(0) : null,
        padding: isColor? EdgeInsets.all(0): null,
      ),
    );
  }
}
