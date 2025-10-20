import 'package:flutter/material.dart';

class ECircularContainer extends StatelessWidget {
  const ECircularContainer({
    super.key,
    this.width = 400,
    this.height = 400,
    this.child,
    this.radius = 400,
    this.padding = 0,
    this.backgroundColor,
    this.margin,
  });

  final double? width, height;
  final double padding, radius;
  final EdgeInsets? margin;
  final Widget? child;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: margin,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        // TO make it full circular, need to give at least as the width and height
        color: backgroundColor,
      ),
      child: child,
    );
  }
}
