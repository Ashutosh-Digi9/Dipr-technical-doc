import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'caseworker_request_type_widget.dart' show CaseworkerRequestTypeWidget;
import 'package:flutter/material.dart';

class CaseworkerRequestTypeModel
    extends FlutterFlowModel<CaseworkerRequestTypeWidget> {
  ///  State fields for stateful widgets in this page.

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
