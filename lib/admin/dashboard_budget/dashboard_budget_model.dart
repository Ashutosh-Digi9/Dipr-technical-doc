import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dashboard_budget_widget.dart' show DashboardBudgetWidget;
import 'package:flutter/material.dart';

class DashboardBudgetModel extends FlutterFlowModel<DashboardBudgetWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController;
  // Stores action output result for [Custom Action - addAmountList] action in Container widget.
  double? remaingAmount;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
      FlutterFlowDataTableController<ApprovedAddRecord>();

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
  }

  @override
  void dispose() {
    columnController?.dispose();
    paginatedDataTableController.dispose();
  }
}
