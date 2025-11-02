import '/flutter_flow/flutter_flow_util.dart';
import 'viewpdf_widget.dart' show ViewpdfWidget;
import 'package:flutter/material.dart';

class ViewpdfModel extends FlutterFlowModel<ViewpdfWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for Column widget.
  ScrollController? columnController;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
  }

  @override
  void dispose() {
    columnController?.dispose();
  }
}
