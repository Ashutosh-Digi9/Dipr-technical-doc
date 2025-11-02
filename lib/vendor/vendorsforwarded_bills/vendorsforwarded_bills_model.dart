import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'vendorsforwarded_bills_widget.dart' show VendorsforwardedBillsWidget;
import 'package:flutter/material.dart';

class VendorsforwardedBillsModel
    extends FlutterFlowModel<VendorsforwardedBillsWidget> {
  ///  Local state fields for this page.

  bool isColor = true;

  DateTime? filterdate;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
      FlutterFlowDataTableController<InvoiceRequestRecord>();

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    columnController2 = ScrollController();
  }

  @override
  void dispose() {
    columnController1?.dispose();
    columnController2?.dispose();
    paginatedDataTableController.dispose();
  }
}
