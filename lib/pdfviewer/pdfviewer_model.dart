import '/components/viewpdf_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'pdfviewer_widget.dart' show PdfviewerWidget;
import 'package:flutter/material.dart';

class PdfviewerModel extends FlutterFlowModel<PdfviewerWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController;
  // Model for viewpdf component.
  late ViewpdfModel viewpdfModel;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
    viewpdfModel = createModel(context, () => ViewpdfModel());
  }

  @override
  void dispose() {
    columnController?.dispose();
    viewpdfModel.dispose();
  }
}
