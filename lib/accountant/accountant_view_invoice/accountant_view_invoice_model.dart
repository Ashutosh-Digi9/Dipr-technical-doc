import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'accountant_view_invoice_widget.dart' show AccountantViewInvoiceWidget;
import 'package:flutter/material.dart';

class AccountantViewInvoiceModel
    extends FlutterFlowModel<AccountantViewInvoiceWidget> {
  ///  Local state fields for this page.

  bool isAdded = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for Column widget.
  ScrollController? columnController2;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    columnController2 = ScrollController();
  }

  @override
  void dispose() {
    columnController1?.dispose();
    columnController2?.dispose();
  }
}
