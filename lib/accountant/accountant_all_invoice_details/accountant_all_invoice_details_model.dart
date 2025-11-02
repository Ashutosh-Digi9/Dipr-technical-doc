import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'accountant_all_invoice_details_widget.dart'
    show AccountantAllInvoiceDetailsWidget;
import 'package:flutter/material.dart';

class AccountantAllInvoiceDetailsModel
    extends FlutterFlowModel<AccountantAllInvoiceDetailsWidget> {
  ///  Local state fields for this page.

  int? selectedno = 10;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
      FlutterFlowDataTableController<ListofapprovedStruct>();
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
    paginatedDataTableController.dispose();
    columnController2?.dispose();
  }
}
