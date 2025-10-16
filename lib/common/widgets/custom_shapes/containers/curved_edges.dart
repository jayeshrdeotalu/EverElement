import 'package:flutter/material.dart';

class ECustomCurvedEdges extends CustomClipper<Path>{
  @override
  getClip(Size size) {
    // Will be creating a custom shape.
    var path = Path();
    path.lineTo(0, size.height);  // Line to the bottom left


    // two offset coordinate points to get curve
    final firstCurveFirstPoint = Offset(0, size.height - 20);    // 20 will make the point go little higher.
    final firstCurveSecondPoint = Offset(30, size.height - 20);
    // Crafting curve using point
    path.quadraticBezierTo(firstCurveFirstPoint.dx, firstCurveFirstPoint.dy, firstCurveSecondPoint.dx, firstCurveSecondPoint.dy);

    // horizontal line near to bottom right
    path.lineTo(size.width-30, size.height-20);

    // two offset point to get second curve
    final secondCurveFirstPoint = Offset(size.width, size.height - 20);    // 20 will make the point go little higher.
    final secondCurveSecondPoint = Offset(size.width, size.height);
    // Crafting curve using point
    path.quadraticBezierTo(secondCurveFirstPoint.dx, secondCurveFirstPoint.dy, secondCurveSecondPoint.dx, secondCurveSecondPoint.dy);

    // line to top right
    path.lineTo(size.width, 0);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper oldClipper) {
    // // TODO: implement shouldReclip
    // throw UnimplementedError();
    // Since we are going to use this method, just return true.
    return true;
  }
  
}