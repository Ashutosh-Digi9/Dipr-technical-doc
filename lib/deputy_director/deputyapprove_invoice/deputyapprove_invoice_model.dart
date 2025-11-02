import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'deputyapprove_invoice_widget.dart' show DeputyapproveInvoiceWidget;
import 'package:flutter/material.dart';

class DeputyapproveInvoiceModel
    extends FlutterFlowModel<DeputyapproveInvoiceWidget> {
  ///  Local state fields for this page.

  bool isAdded = false;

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
