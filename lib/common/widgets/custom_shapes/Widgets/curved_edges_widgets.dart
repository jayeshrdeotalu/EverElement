import 'package:flutter/material.dart';
import 'curved_edges.dart';


// This widget can create a edge curve on any widget,
// So we are giving a widget_to_clip as a argument.

class ECurvedEdgeWidget extends StatelessWidget {
  const ECurvedEdgeWidget({
    super.key, required this.widgetToClip,
  });

  final Widget? widgetToClip;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: ECustomCurvedEdges(),
      child: widgetToClip,
    );
  }
}