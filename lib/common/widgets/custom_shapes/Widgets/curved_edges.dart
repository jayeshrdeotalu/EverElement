import 'package:flutter/material.dart';

class ECustomCurvedEdges extends CustomClipper<Path>{
  @override
  getClip(Size size) {
    // Will be creating a custom shape.
    var path = Path();
    path.lineTo(0, size.height);

    final firstCurve = Offset(0, size.height - 20);    // 20 will make the point go little higher.
    final lastCurve = Offset(30, size.height - 20);

    path.quadraticBezierTo(firstCurve.dx, firstCurve.dy, lastCurve.dx, lastCurve.dy);
    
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