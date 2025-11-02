import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'updatesign_widget.dart' show UpdatesignWidget;
import 'package:flutter/material.dart';

class UpdatesignModel extends FlutterFlowModel<UpdatesignWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - generateSignforwarded] action in Button widget.
  String? url;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
      FlutterFlowDataTableController<InvoiceRequestRecord>();
  // State field(s) for Column widget.
  ScrollController? columnController;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
  }

  @override
  void dispose() {
    paginatedDataTableController.dispose();
    columnController?.dispose();
  }
}
