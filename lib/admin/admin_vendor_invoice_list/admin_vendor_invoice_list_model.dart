import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'admin_vendor_invoice_list_widget.dart'
    show AdminVendorInvoiceListWidget;
import 'package:flutter/material.dart';

class AdminVendorInvoiceListModel
    extends FlutterFlowModel<AdminVendorInvoiceListWidget> {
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
