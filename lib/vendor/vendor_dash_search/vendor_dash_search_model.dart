import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'vendor_dash_search_widget.dart' show VendorDashSearchWidget;
import 'package:flutter/material.dart';

class VendorDashSearchModel extends FlutterFlowModel<VendorDashSearchWidget> {
  ///  Local state fields for this page.

  bool isColor = true;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  List<NewspaperJobAllocationRecord> simpleSearchResults = [];
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController1 =
      FlutterFlowDataTableController<NewspaperJobAllocationRecord>();
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  AdvertisementRecord? advtdoc;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  JoblogicRecord? latestronumberjobdocument;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  UsersRecord? newlyallotednewspaper;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController2 =
      FlutterFlowDataTableController<NewspaperJobAllocationRecord>();
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController3 =
      FlutterFlowDataTableController<NewspaperJobAllocationRecord>();

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
  }

  @override
  void dispose() {
    columnController?.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();

    paginatedDataTableController1.dispose();
    paginatedDataTableController2.dispose();
    paginatedDataTableController3.dispose();
  }
}
